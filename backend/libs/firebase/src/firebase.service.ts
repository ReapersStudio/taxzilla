import { Injectable, Logger } from '@nestjs/common';
import * as admin from 'firebase-admin';
import { FirebaseNotification } from './firebase-notification';

let appInitialized = false;

function ensureFirebaseApp() {
  if (appInitialized) {
    return;
  }

  try {
    if (!admin.apps.length) {
      admin.initializeApp({
        credential: admin.credential.applicationDefault(),
      });
    }
    appInitialized = true;
  } catch (error) {
    Logger.error('Failed to initialize Firebase Admin SDK', error as any);
  }
}

@Injectable()
export class FirebaseMessagingService {
  async sendNotification(
    token: string,
    notification: FirebaseNotification,
  ): Promise<string> {
    ensureFirebaseApp();

    const message = notification.toMessage(token);
    return admin.messaging().send(message);
  }
}

