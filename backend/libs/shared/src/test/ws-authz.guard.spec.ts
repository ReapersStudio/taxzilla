import { Test, TestingModule } from '@nestjs/testing';
import { Reflector } from '@nestjs/core';
import { ExecutionContext } from '@nestjs/common';
import { WsException } from '@nestjs/websockets';
import { WSAuthzGuard } from '@app/shared/guard/ws-authz.guard';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';

describe('WSAuthzGuard', () => {
  let guard: WSAuthzGuard;
  let reflector: Reflector;
  let employeePermissionService: EmployeePermissionService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        WSAuthzGuard,
        {
          provide: Reflector,
          useValue: {
            get: jest.fn(),
          },
        },
        {
          provide: EmployeePermissionService,
          useValue: {
            getPermission: jest.fn(),
          },
        },
      ],
    }).compile();

    guard = module.get<WSAuthzGuard>(WSAuthzGuard);
    reflector = module.get<Reflector>(Reflector);
    employeePermissionService = module.get<EmployeePermissionService>(EmployeePermissionService);
  });

  it('should be defined', () => {
    expect(guard).toBeDefined();
  });

  it('should return true for non-WebSocket contexts', async () => {
    const context = {
      getType: () => 'http',
    } as ExecutionContext;

    const result = await guard.canActivate(context);
    expect(result).toBe(true);
  });

  it('should throw WsException when user is not authenticated', async () => {
    const mockSocket = {
      data: {},
    };

    const context = {
      getType: () => 'ws',
      switchToWs: () => ({
        getClient: () => mockSocket,
      }),
      getHandler: () => {},
    } as ExecutionContext;

    await expect(guard.canActivate(context)).rejects.toThrow(WsException);
    await expect(guard.canActivate(context)).rejects.toThrow('User not authenticated');
  });

  it('should throw WsException when no policy is defined', async () => {
    const mockSocket = {
      data: {
        user: { username: 'testuser' },
      },
    };

    const context = {
      getType: () => 'ws',
      switchToWs: () => ({
        getClient: () => mockSocket,
      }),
      getHandler: () => {},
    } as ExecutionContext;

    (reflector.get as jest.Mock).mockReturnValue(null);

    await expect(guard.canActivate(context)).rejects.toThrow(WsException);
    await expect(guard.canActivate(context)).rejects.toThrow('Access denied: No policy defined');
  });

  it('should throw WsException when user has insufficient permissions', async () => {
    const mockSocket = {
      data: {
        user: { username: 'testuser' },
      },
    };

    const context = {
      getType: () => 'ws',
      switchToWs: () => ({
        getClient: () => mockSocket,
      }),
      getHandler: () => {},
    } as ExecutionContext;

    (reflector.get as jest.Mock).mockReturnValue('test.policy');
    (employeePermissionService.getPermission as jest.Mock).mockResolvedValue(false);

    await expect(guard.canActivate(context)).rejects.toThrow(WsException);
    await expect(guard.canActivate(context)).rejects.toThrow('Access denied: Insufficient permissions');
  });

  it('should return true when user has sufficient permissions', async () => {
    const mockSocket = {
      data: {
        user: { username: 'testuser' },
      },
    };

    const context = {
      getType: () => 'ws',
      switchToWs: () => ({
        getClient: () => mockSocket,
      }),
      getHandler: () => {},
    } as ExecutionContext;

    (reflector.get as jest.Mock).mockReturnValue('test.policy');
    (employeePermissionService.getPermission as jest.Mock).mockResolvedValue(true);

    const result = await guard.canActivate(context);
    expect(result).toBe(true);
  });

  it('should handle permission service errors gracefully', async () => {
    const mockSocket = {
      data: {
        user: { username: 'testuser' },
      },
    };

    const context = {
      getType: () => 'ws',
      switchToWs: () => ({
        getClient: () => mockSocket,
      }),
      getHandler: () => {},
    } as ExecutionContext;

    (reflector.get as jest.Mock).mockReturnValue('test.policy');
    (employeePermissionService.getPermission as jest.Mock).mockRejectedValue(new Error('Service error'));

    await expect(guard.canActivate(context)).rejects.toThrow(WsException);
    await expect(guard.canActivate(context)).rejects.toThrow('Access denied: Permission check failed');
  });
});
