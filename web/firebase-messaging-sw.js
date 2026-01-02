importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "AIzaSyDkh3Qf-yaZmuKqE8gkOpimYIWfz3fRqlg",
  authDomain: "huetravelapp.firebaseapp.com",
  projectId: "huetravelapp",
  storageBucket: "huetravelapp.firebasestorage.app",
  messagingSenderId: "999765980466",
  appId: "1:999765980466:web:4e8b5c4f920bb7b29a932b",
  measurementId: "G-8H2J675290"
});

const messaging = firebase.messaging();

// Background message handler
messaging.onBackgroundMessage((message) => {
  console.log('[firebase-messaging-sw.js] Received background message:', message);
  
  const notificationTitle = message.notification?.title || 'New Notification';
  const notificationOptions = {
    body: message.notification?.body || '',
    icon: '/icons/Icon-192.png'
  };

  return self.registration.showNotification(notificationTitle, notificationOptions);
});
