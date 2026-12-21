import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Patch, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import type { JwtPayload } from '../../auth/jwt-payload.js';
import { CurrentUser } from '../../common/decorators/current-user.decorator.js';
import { Roles } from '../../common/decorators/roles.decorator.js';
import { PaginationDto } from '../../common/dto/pagination.dto.js';
import { Role } from '../../users/role.enum.js';
import { CreateOrderDto, UpdateOrderDto } from './order.dto.js';
import { OrderService } from './order.service.js';

@ApiTags('orders')
@ApiBearerAuth()
@Controller('orders')
export class OrderController {
  constructor(private readonly orderService: OrderService) {}

  /** Admins see everything; everyone else only sees their own records. */
  private scope(user: JwtPayload) {
    return user.role === Role.ADMIN ? {} : { customerId: user.sub };
  }

  @Get()
  findAll(@Query() query: PaginationDto, @CurrentUser() user: JwtPayload) {
    return this.orderService.findAll(query, this.scope(user));
  }

  @Get(':id')
  findOne(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.orderService.findOne(id, this.scope(user));
  }

  @Post()
  create(@Body() dto: CreateOrderDto, @CurrentUser() user: JwtPayload) {
    if (user.role !== Role.ADMIN || !dto.customerId) dto.customerId = user.sub;
    return this.orderService.create(dto);
  }

  @Roles(Role.ADMIN)
  @Patch(':id')
  update(@Param('id', ParseUUIDPipe) id: string, @Body() dto: UpdateOrderDto, @CurrentUser() user: JwtPayload) {
    return this.orderService.update(id, dto, this.scope(user));
  }

  @Roles(Role.ADMIN)
  @Delete(':id')
  remove(@Param('id', ParseUUIDPipe) id: string, @CurrentUser() user: JwtPayload) {
    return this.orderService.remove(id, this.scope(user));
  }
}
