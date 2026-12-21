import { Column, Entity } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';

@Entity('categories')
export class Category extends BaseEntity {
  @Column()
  nameEn: string;

  @Column()
  nameAr: string;

  @Column({ nullable: true })
  imageUrl?: string;

  @Column({ type: 'int', default: 0 })
  sortOrder?: number;

  @Column({ default: true })
  isActive?: boolean;
}
