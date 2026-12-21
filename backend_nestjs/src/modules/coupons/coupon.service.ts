import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Coupon } from './coupon.entity.js';

@Injectable()
export class CouponService extends BaseCrudService<Coupon> {
  protected override searchFields = ["code"];

  constructor(@InjectRepository(Coupon) repo: Repository<Coupon>) {
    super(repo);
  }
}
