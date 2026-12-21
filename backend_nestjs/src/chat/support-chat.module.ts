import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ChatMessage } from './chat-message.entity.js';
import { SupportChatController } from './support-chat.controller.js';
import { SupportChatGateway } from './support-chat.gateway.js';

@Module({
  imports: [TypeOrmModule.forFeature([ChatMessage])],
  controllers: [SupportChatController],
  providers: [SupportChatGateway],
})
export class SupportChatModule {}
