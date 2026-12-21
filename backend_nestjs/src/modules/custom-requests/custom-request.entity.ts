import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';
import type { Relation } from 'typeorm';
import { User } from '../../users/user.entity.js';

export enum CustomRequestStatus {
  NEW = 'new',
  QUOTED = 'quoted',
  ACCEPTED = 'accepted',
  REJECTED = 'rejected',
  DONE = 'done',
}

@Entity('custom_requests')
export class CustomRequest extends BaseEntity {
  @ManyToOne(() => User, { nullable: false, onDelete: 'CASCADE' })
  @JoinColumn({ name: 'customerId' })
  customer: Relation<User>;

  @Column({ type: 'uuid', nullable: false })
  customerId: string;

  @Column({ type: 'text' })
  description: string;

  @Column({ type: 'jsonb', nullable: true })
  referenceImages?: unknown[];

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, nullable: true })
  budget?: number;

  @Column({ type: 'enum', enum: CustomRequestStatus, default: CustomRequestStatus.NEW })
  status?: CustomRequestStatus;

  @Column({ type: 'text', nullable: true })
  adminReply?: string;
}
