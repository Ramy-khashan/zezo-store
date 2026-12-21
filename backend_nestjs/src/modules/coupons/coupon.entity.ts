import { Column, Entity } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';

export enum CouponDiscountType {
  PERCENT = 'percent',
  FIXED = 'fixed',
}

@Entity('coupons')
export class Coupon extends BaseEntity {
  @Column({ unique: true })
  code: string;

  @Column({ type: 'enum', enum: CouponDiscountType, default: CouponDiscountType.PERCENT })
  discountType?: CouponDiscountType;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer })
  value: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, nullable: true })
  minOrderTotal?: number;

  @Column({ type: 'timestamptz', nullable: true })
  expiresAt?: Date;

  @Column({ type: 'int', nullable: true })
  usageLimit?: number;

  @Column({ type: 'int', default: 0 })
  usedCount?: number;

  @Column({ default: true })
  isActive?: boolean;
}
