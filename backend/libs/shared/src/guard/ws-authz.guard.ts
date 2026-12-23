import { CanActivate, ExecutionContext, Injectable, Inject, Logger } from "@nestjs/common";
import { Reflector } from '@nestjs/core';
import { WsException } from '@nestjs/websockets';
import { Socket } from 'socket.io';
import { Policy } from '../decorator/policy.decorator';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { CognitoUserPayload } from '../model/dto/custom-request';

/**
 * WebSocket Authorization Guard (WSAuthzGuard)
 * 
 * This guard checks user permissions for WebSocket connections using the @Policy decorator.
 * It should be used in combination with WSAuthnGuard to ensure both authentication and authorization.
 * 
 * Usage example in a WebSocket Gateway:
 * 
 * ```typescript
 * @WebSocketGateway({ namespace: 'tasks' })
 * @UseGuards(WSAuthnGuard) // Apply authentication at gateway level
 * export class TasksGateway {
 * 
 *   @SubscribeMessage('createTask')
 *   @Policy(Policies.tasksCreateTask) // Define required policy
 *   @UseGuards(WSAuthzGuard) // Apply authorization at method level
 *   async create(@MessageBody() createTaskDto: CreateTaskDto, @ConnectedSocket() socket: Socket) {
 *     // Method implementation
 *     const user = socket.data.user as CognitoUserPayload;
 *     return await this.tasksService.create(createTaskDto, user.username);
 *   }
 * }
 * ```
 * 
 * Prerequisites:
 * - WSAuthnGuard must be applied to set socket.data.user
 * - Method must be decorated with @Policy(policyString)
 * - EmployeePermissionService must be available in the module
 */
@Injectable()
export class WSAuthzGuard implements CanActivate {

    constructor(
        @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
        private reflector: Reflector,
    ) { }

    async canActivate(context: ExecutionContext): Promise<boolean> {
        // Only apply to WebSocket connections
        if (context.getType() !== 'ws') {
            return true;
        }

        const socket: Socket = context.switchToWs().getClient();
        
        // Check if user is authenticated (should be set by WSAuthnGuard)
        const user: CognitoUserPayload = socket.data.user;
        if (!user) {
            throw new WsException('User not authenticated');
        }

        // Get the policy from the method decorator
        const policy = this.reflector.get(Policy, context.getHandler());
        
        if (!policy) {
            // No policy defined, deny access
            throw new WsException('Access denied: No policy defined');
        }

        try {
            // Check user permission for the policy
            Logger.log(`WSAuthzGuard: Checking permission for user ${user.username} with policy ${policy}`, 'WSAuthzGuard');
            const hasPermission = await this.employeePermissionService.getPermission(user.username, policy);
            
            if (!hasPermission) {
                throw new WsException('Access denied: Insufficient permissions');
            }

            return true;
        } catch (error) {

            if (error instanceof WsException) {
                throw error;
            }

            // Log error and deny access
            Logger.error('WSAuthzGuard: Permission check failed', error);
            throw new WsException('Access denied: Permission check failed');
        }
    }

}