import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Customer, Driver } from '../database/entities';
import { CustomersController } from './customers.controller';
import { DriversController } from './drivers.controller';
import { ProfilesService } from './profiles.service';

@Module({
  imports: [TypeOrmModule.forFeature([Customer, Driver])],
  controllers: [CustomersController, DriversController],
  providers: [ProfilesService],
})
export class ProfilesModule {}
