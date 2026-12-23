import { ArgumentsHost, BadRequestException, Catch, ExceptionFilter } from '@nestjs/common';

@Catch(BadRequestException)
export class WsBadRequestExceptionFilter implements ExceptionFilter {
  catch(exception: BadRequestException, host: ArgumentsHost) {
    const ctx = host.switchToWs();
    const client = ctx.getClient();
    const payload = exception.getResponse() as { message: string | any };

    // You can customize the error message here
    const errorResponse = {
      error: 'Bad Request',
      message: payload.message,
    };

    client.emit('exception', errorResponse);
  }
}