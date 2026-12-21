import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { Banner } from './banner.entity.js';

@Injectable()
export class BannerService extends BaseCrudService<Banner> {

  constructor(@InjectRepository(Banner) repo: Repository<Banner>) {
    super(repo);
  }
}
