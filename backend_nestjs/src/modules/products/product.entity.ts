import { Column, Entity, JoinColumn, ManyToOne } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';
import { decimalTransformer } from '../../common/entities/decimal.transformer.js';
import type { Relation } from 'typeorm';
import { Category } from '../categories/category.entity.js';

@Entity('products')
export class Product extends BaseEntity {
  @Column()
  nameEn: string;

  @Column()
  nameAr: string;

  @Column({ type: 'text', nullable: true })
  descriptionEn?: string;

  @Column({ type: 'text', nullable: true })
  descriptionAr?: string;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer })
  price: number;

  @Column({ type: 'numeric', precision: 12, scale: 2, transformer: decimalTransformer, nullable: true })
  salePrice?: number;

  @Column({ type: 'int', default: 0 })
  stock?: number;

  @Column({ unique: true, nullable: true })
  sku?: string;

  @Column({ type: 'jsonb', nullable: true })
  images?: unknown[];

  @ManyToOne(() => Category, { nullable: true, onDelete: 'SET NULL' })
  @JoinColumn({ name: 'categoryId' })
  category?: Relation<Category>;

  @Column({ type: 'uuid', nullable: true })
  categoryId?: string;

  @Column({ default: false })
  isFeatured?: boolean;

  @Column({ default: true })
  isActive?: boolean;
}
