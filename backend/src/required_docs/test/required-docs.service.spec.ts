import { Test, TestingModule } from '@nestjs/testing';
import { RequiredDocsService } from '../service/required-docs.service';

describe('RequiredDocsService', () => {
  let service: RequiredDocsService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [RequiredDocsService],
    }).compile();

    service = module.get<RequiredDocsService>(RequiredDocsService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
