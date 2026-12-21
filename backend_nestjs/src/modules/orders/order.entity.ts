import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';
import type { Relation } from 'typeorm';
import { User } from '../../users/user.entity.js';

export enum OrderStatus {
  PENDING = 'pending',
  CONFIRMED = 'confirmed',
  SHIPPED = 'shipped',
  DELIVERED = 'delivered',
  CANCELLED = 'cancelled',
}

export enum OrderPaymentMethod {
  COD = 'cod',
  CARD = 'card',
}

@Entity('orders')
export class Order extends BaseEntity {
  @ManyToOne(() => User, { nullable: false, onDelete: 'CASCADE' })
  @JoinColumn({ name: 'customerId' })
  customer: Relation<User>;

  @Column({ type: 'uuid', nullable: false })
  customerId: string;

  @Column({ type: 'enum', enum: OrderStatus, default: OrderStatus.PENDING })
  status?: OrderStatus;

  @Column({ type: 'enum', enum: OrderPaymentMethod, default: OrderPaymentMethod.COD })
  paymentMethod?: OrderPaymentMethod;

  @Column({ type: 'jsonb' })
  items: unknown[];

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer })
  subtotal: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, default: 0 })
  shippingFee?: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, default: 0 })
  discount?: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer })
  total: number;

  @Column({ nullable: true })
  couponCode?: string;

  @Column({ type: 'jsonb' })
  shippingAddress: Record<string, unknown>;

  @Column({ type: 'text', nullable: true })
  notes?: string;
}
