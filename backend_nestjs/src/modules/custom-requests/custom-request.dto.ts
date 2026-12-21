import { ApiProperty, ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { IsArray, IsEnum, IsNumber, IsOptional, IsString, IsUUID, Min } from 'class-validator';
import { CustomRequestStatus } from './custom-request.entity.js';

export class CreateCustomRequestDto {
  @ApiPropertyOptional({ format: 'uuid', description: 'Admins only. Defaults to the current user.' })
  @IsOptional()
  @IsUUID()
  customerId?: string;

  @ApiProperty()
  @IsString()
  description: string;

  @ApiPropertyOptional()
  @IsOptional()
  @IsArray()
  referenceImages?: unknown[];

  @ApiPropertyOptional()
  @IsOptional()
  @Type(() => Number)
  @IsNumber()
  @Min(0)
  budget?: number;

  @ApiPropertyOptional({ enum: CustomRequestStatus })
  @IsOptional()
  @IsEnum(CustomRequestStatus)
  status?: CustomRequestStatus;

  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  adminReply?: string;
}

export class UpdateCustomRequestDto extends PartialType(CreateCustomRequestDto) {}
