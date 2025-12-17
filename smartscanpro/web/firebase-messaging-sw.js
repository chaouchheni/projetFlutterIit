importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-messaging.js");

firebase.initializeApp({
  apiKey: 'AIzaSyDKnJttF6jbjkWVCOjBDP0dXrKYdNlTg9s',
  appId: '1:501830623512:web:10223a32265194051ffe6d',
  messagingSenderId: '501830623512',
  projectId: 'smartscanpro-69f5b',
  authDomain: 'smartscanpro-69f5b.firebaseapp.com',
  storageBucket: 'smartscanpro-69f5b.firebasestorage.app',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('[firebase-messaging-sw.js] Received background message ', payload);
  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: '/icons/icon-192.png'
  };

  self.registration.showNotification(notificationTitle,
    notificationOptions);
});
