import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Patch, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import type { JwtPayload } from '../../auth/jwt-payload.js';
import { CurrentUser } from '../../common/decorators/current-user.decorator.js';
import { Roles } from '../../common/decorators/roles.decorator.js';
import { PaginationDto } from '../../common/dto/pagination.dto.js';
import { Role } from '../../users/role.enum.js';
import { CreateCustomRequestDto, UpdateCustomRequestDto } from './custom-request.dto.js';
import { CustomRequestService } from './custom-request.service.js';

@ApiTags('custom-requests')
@ApiBearerAuth()
@Controller('custom-requests')
export class CustomRequestController {
  constructor(private readonly customRequestService: CustomRequestService) {}

  /** Admins see everything; everyone else only sees their own records. */
  private scope(user: JwtPayload) {
    return user.role === Role.ADMIN ? {} : { customerId: user.sub };
  }

  @Get()
  findAll(@Query() query: PaginationDto, @CurrentUser() user: JwtPayload) {
    return this.customRequestService.findAll(query, this.scope(user));
  }

  @Get(':id')
  findOne(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.customRequestService.findOne(id, this.scope(user));
  }

  @Post()
  create(@Body() dto: CreateCustomRequestDto, @CurrentUser() user: JwtPayload) {
    if (user.role !== Role.ADMIN || !dto.customerId) dto.customerId = user.sub;
    return this.customRequestService.create(dto);
  }

  @Roles(Role.ADMIN)
  @Patch(':id')
  update(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateCustomRequestDto, @CurrentUser() user: JwtPayload) {
    return this.customRequestService.update(id, dto, this.scope(user));
  }

  @Roles(Role.ADMIN)
  @Delete(':id')
  remove(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.customRequestService.remove(id, this.scope(user));
  }
}
