import { Test, TestingModule } from '@nestjs/testing';
import { RequiredDocsController } from '../controller/required-docs.controller';
import { RequiredDocsService } from '../service/required-docs.service';

describe('RequiredDocsController', () => {
  let controller: RequiredDocsController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [RequiredDocsController],
      providers: [RequiredDocsService],
    }).compile();

    controller = module.get<RequiredDocsController>(RequiredDocsController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
