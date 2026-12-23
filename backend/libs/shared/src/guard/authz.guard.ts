import { CanActivate, ExecutionContext, Inject, Injectable } from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { Policy } from '../decorator/policy.decorator';
import { CustomRequest } from '../model';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';

@Injectable()
export class AuthzGuard implements CanActivate {

  constructor(
    @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
    private reflector: Reflector,
  ) { }

  async canActivate(context: ExecutionContext): Promise<boolean> {
    const request = context.switchToHttp().getRequest<CustomRequest>();
    const userId = request.user!.username;

    const policy = this.reflector.get(Policy, context.getHandler());

    if (!policy) {
      return false;
    }

    return await this.employeePermissionService.getPermission(userId, policy) ?? false;
  }

};