import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { CustomRequestController } from './custom-request.controller.js';
import { CustomRequest } from './custom-request.entity.js';
import { CustomRequestService } from './custom-request.service.js';

@Module({
  imports: [TypeOrmModule.forFeature([CustomRequest])],
  controllers: [CustomRequestController],
  providers: [CustomRequestService],
  exports: [CustomRequestService],
})
export class CustomRequestModule {}
