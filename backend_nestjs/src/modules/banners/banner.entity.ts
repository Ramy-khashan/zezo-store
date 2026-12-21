import { Column, Entity } from 'typeorm';
import { BaseEntity } from '../../common/entities/base.entity.js';

@Entity('banners')
export class Banner extends BaseEntity {
  @Column({ nullable: true })
  titleEn?: string;

  @Column({ nullable: true })
  titleAr?: string;

  @Column()
  imageUrl: string;

  @Column({ nullable: true })
  link?: string;

  @Column({ type: 'int', default: 0 })
  sortOrder?: number;

  @Column({ default: true })
  isActive?: boolean;
}
