import { Test, TestingModule } from '@nestjs/testing';
import { DesignationsController } from '../controller/designations.controller';
import { DesignationsService } from '../service/designations.service';

describe('DesignationsController', () => {
  let controller: DesignationsController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [DesignationsController],
      providers: [DesignationsService],
    }).compile();

    controller = module.get<DesignationsController>(DesignationsController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
