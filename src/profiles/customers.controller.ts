import {
  Body, Controller, Delete, Get, HttpCode, Param, ParseIntPipe, Patch, Post, Query, UseGuards,
} from '@nestjs/common';
import { ThrottlerGuard } from '@nestjs/throttler';
import { Actor, CurrentActor, Public, Roles } from '../auth/access';
import { PageQuery } from '../common/dto';
import { Role } from '../database/entities';
import { RegisterCustomerDto, UpdateCustomerDto } from './profiles.dto';
import { ProfilesService } from './profiles.service';

@Controller('customers')
@Roles(Role.Admin)
export class CustomersController {
  constructor(private readonly profiles: ProfilesService) {}

  @Public() @UseGuards(ThrottlerGuard) @Post()
  create(@Body() dto: RegisterCustomerDto) { return this.profiles.registerCustomer(dto); }

  @Get()
  list(@Query() query: PageQuery) { return this.profiles.listCustomers(query); }

  @Roles(Role.Admin, Role.Customer) @Get(':id')
  get(@Param('id', ParseIntPipe) id: number, @CurrentActor() actor: Actor) {
    return this.profiles.getCustomer(id, actor);
  }

  @Roles(Role.Admin, Role.Customer) @Patch(':id')
  update(@Param('id', ParseIntPipe) id: number, @CurrentActor() actor: Actor, @Body() dto: UpdateCustomerDto) {
    return this.profiles.updateCustomer(id, actor, dto);
  }

  @Delete(':id') @HttpCode(204)
  deactivate(@Param('id', ParseIntPipe) id: number) { return this.profiles.deactivateCustomer(id); }
}
