import { initializeApp } from 'firebase/app';
import { getMessaging, getToken, onMessage } from 'firebase/messaging';

const firebaseConfig = {
  apiKey: "AIzaSyBHw_3xKZLZ_VKzPYxJdA4qZ7KJkjvFB5A",
  authDomain: "safebuddy-gaurdian.firebaseapp.com",
  projectId: "safebuddy-gaurdian",
  storageBucket: "safebuddy-gaurdian.appspot.com",
  messagingSenderId: "106082998919040703679",
  appId: "1:106082998919040703679:web:8d9c8c8d9c8d9c8d9c8d9c"
};

let messaging: any = null;

export const initFirebaseMessaging = async () => {
  try {
    if (!messaging) {
      const app = initializeApp(firebaseConfig);
      messaging = getMessaging(app);
      console.log('✅ Firebase Messaging initialized');
    }
    return messaging;
  } catch (error) {
    console.error('❌ Firebase initialization error:', error);
    return null;
  }
};

export const getFirebaseToken = async (): Promise<string | null> => {
  try {
    const msg = await initFirebaseMessaging();
    if (!msg) return null;

    const token = await getToken(msg, {
      vapidKey: "BCKz_1xYqB7Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6Vq5r6"
    });
    
    if (token) {
      console.log('✅ Firebase token obtained:', token.substring(0, 20) + '...');
      return token;
    }
    return null;
  } catch (error: any) {
    console.warn('⚠️ Firebase token error:', error.message);
    return null;
  }
};

export const setupPushNotifications = (callback: (message: any) => void) => {
  try {
    if (messaging) {
      onMessage(messaging, (payload) => {
        console.log('📬 Push notification received:', payload);
        callback(payload);
      });
    }
  } catch (error) {
    console.error('❌ Push notification setup error:', error);
  }
};
