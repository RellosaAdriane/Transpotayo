import { Body, Controller, Get, Param, ParseIntPipe, Patch, Post, Query } from '@nestjs/common';
import { Roles } from '../auth/access';
import { Role } from '../database/entities';
import { CreateDriverDto, DriverQuery, UpdateDriverDto } from './profiles.dto';
import { ProfilesService } from './profiles.service';

@Controller('drivers')
@Roles(Role.Admin)
export class DriversController {
  constructor(private readonly profiles: ProfilesService) {}

  @Post()
  create(@Body() dto: CreateDriverDto) { return this.profiles.createDriver(dto); }

  @Get()
  list(@Query() query: DriverQuery) { return this.profiles.listDrivers(query); }

  @Get(':id')
  get(@Param('id', ParseIntPipe) id: number) { return this.profiles.getDriver(id); }

  @Patch(':id')
  update(@Param('id', ParseIntPipe) id: number, @Body() dto: UpdateDriverDto) {
    return this.profiles.updateDriver(id, dto);
  }
}
