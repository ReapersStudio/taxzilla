import { Test, TestingModule } from '@nestjs/testing';
import { BranchesController } from '../controller/branches.controller';
import { BranchesService } from '../service/branches.service';

describe('BranchController', () => {
  let controller: BranchesController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [BranchesController],
      providers: [BranchesService],
    }).compile();

    controller = module.get<BranchesController>(BranchesController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
