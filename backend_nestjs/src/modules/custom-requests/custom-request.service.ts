import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { BaseCrudService } from '../../common/crud/base-crud.service.js';
import { CustomRequest } from './custom-request.entity.js';

@Injectable()
export class CustomRequestService extends BaseCrudService<CustomRequest> {

  constructor(@InjectRepository(CustomRequest) repo: Repository<CustomRequest>) {
    super(repo);
  }
}
