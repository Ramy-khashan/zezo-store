import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Product } from './product.entity.js';

@Injectable()
export class ProductService extends BaseCrudService<Product> {
  protected override searchFields = ["nameEn", "nameAr", "sku"];
  protected override relations = { category: true };

  constructor(@InjectRepository(Product) repo: Repository<Product>) {
    super(repo);
  }
}
