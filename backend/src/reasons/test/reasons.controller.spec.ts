import { Test, TestingModule } from '@nestjs/testing';
import { ReasonsController } from '../controller/reasons.controller';
import { ReasonsService } from '../services/reasons.service';

describe('ReasonsController', () => {
  let controller: ReasonsController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [ReasonsController],
      providers: [ReasonsService],
    }).compile();

    controller = module.get<ReasonsController>(ReasonsController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
