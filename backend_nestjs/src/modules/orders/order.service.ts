import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Order } from './order.entity.js';

@Injectable()
export class OrderService extends BaseCrudService<Order> {

  constructor(@InjectRepository(Order) repo: Repository<Order>) {
    super(repo);
  }
}
