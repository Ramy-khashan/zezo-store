import { Logger } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { InjectRepository } from '@nestjs/typeorm';
import {
  ConnectedSocket,
  MessageBody,
  OnGatewayConnection,
  SubscribeMessage,
  WebSocketGateway,
  WebSocketServer,
} from '@nestjs/websockets';
import type { Server, Socket } from 'socket.io';
import { Repository } from 'typeorm';
import type { JwtPayload } from '../auth/jwt-payload.js';
import { Role } from '../users/role.enum.js';
import { ChatMessage } from './chat-message.entity.js';

/**
 * Real-time support chat between customers and the store admins.
 * Connect with: io(URL + '/support', { auth: { token } })
 */
@WebSocketGateway({ namespace: '/support', cors: { origin: true } })
export class SupportChatGateway implements OnGatewayConnection {
  @WebSocketServer() server: Server;
  private readonly logger = new Logger(SupportChatGateway.name);

  constructor(
    private readonly jwt: JwtService,
    @InjectRepository(ChatMessage) private readonly messages: Repository<ChatMessage>,
  ) {}

  async handleConnection(client: Socket) {
    try {
      const user = await this.jwt.verifyAsync<JwtPayload>(client.handshake.auth?.token);
      client.data.user = user;
      await client.join(user.role === Role.ADMIN ? 'admins' : `customer:${user.sub}`);
    } catch {
      this.logger.warn('Rejected socket without a valid token');
      client.disconnect(true);
    }
  }

  /** Customers send { text }. Admins send { customerId, text }. */
  @SubscribeMessage('message')
  async onMessage(@ConnectedSocket() client: Socket, @MessageBody() body: { text: string; customerId?: string }) {
    const user: JwtPayload = client.data.user;
    const customerId = user.role === Role.ADMIN ? body.customerId : user.sub;
    if (!customerId || !body.text?.trim()) return { ok: false };

    const saved = await this.messages.save(
      this.messages.create({ customerId, senderId: user.sub, senderRole: user.role, text: body.text.trim() }),
    );
    this.server.to(`customer:${customerId}`).to('admins').emit('message', saved);
    return { ok: true, id: saved.id };
  }
}
