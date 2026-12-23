import { Test, TestingModule } from '@nestjs/testing';
import { EnquiriesController } from '../controller/enquiries.controller';
import { EnquiriesService } from '../service/enquiries.service';

describe('EnquiriesController', () => {
  let controller: EnquiriesController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [EnquiriesController],
      providers: [EnquiriesService],
    }).compile();

    controller = module.get<EnquiriesController>(EnquiriesController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
