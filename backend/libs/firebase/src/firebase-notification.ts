import { Message } from 'firebase-admin/lib/messaging';

export class FirebaseNotification {
  title?: string;
  body?: string;
  data?: Record<string, any>;
  channelId?: string;
  clickAction?: string;
  image?: string;

  toMessage(token: string): Message {
    const android: Message['android'] = this.channelId
      ? {
          notification: {
            channelId: this.channelId,
          },
        }
      : undefined;

    return {
      token,
      notification: {
        title: this.title,
        body: this.body,
      },
      data: this.data as any,
      android,
      webpush: this.clickAction
        ? {
            notification: {
              click_action: this.clickAction,
            } as any,
          }
        : undefined,
    };
  }
}

