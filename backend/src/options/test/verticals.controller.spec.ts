import { Test, TestingModule } from '@nestjs/testing';
import { VerticalsController } from '../controller/verticals.controller';

describe('VerticalscontrollerController', () => {
  let controller: VerticalsController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [VerticalsController],
    }).compile();

    controller = module.get<VerticalsController>(VerticalsController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
