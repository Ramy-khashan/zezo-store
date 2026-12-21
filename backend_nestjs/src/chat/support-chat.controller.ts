import { Controller, ForbiddenException, Get, Param, ParseUUIDPipe } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import type { JwtPayload } from '../auth/jwt-payload.js';
import { CurrentUser } from '../common/decorators/current-user.decorator.js';
import { Role } from '../users/role.enum.js';
import { ChatMessage } from './chat-message.entity.js';

@ApiTags('support-chat')
@ApiBearerAuth()
@Controller('support-chat')
export class SupportChatController {
  constructor(@InjectRepository(ChatMessage) private readonly messages: Repository<ChatMessage>) {}

  /** Conversation history for one customer. */
  @Get(':customerId/messages')
  history(@Param('customerId', ParseUUIDPipe) customerId: string, @CurrentUser() user: JwtPayload) {
    if (user.role !== Role.ADMIN && user.sub !== customerId) throw new ForbiddenException();
    return this.messages.find({ where: { customerId }, order: { createdAt: 'ASC' }, take: 200 });
  }
}
