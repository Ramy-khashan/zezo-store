import { Column, Entity, Index } from 'typeorm';
import { BaseEntity } from '../common/entities/base.entity.js';

@Entity('chat_messages')
export class ChatMessage extends BaseEntity {
  /** The customer this conversation belongs to. */
  @Index()
  @Column({ type: 'uuid' })
  customerId: string;

  @Column({ type: 'uuid' })
  senderId: string;

  @Column()
  senderRole: string;

  @Column({ type: 'text' })
  text: string;

  @Column({ default: false })
  isRead: boolean;
}
