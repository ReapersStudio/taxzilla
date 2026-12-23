// Please see this file for the latest firebase-js-sdk version:
// https://github.com/firebase/flutterfire/blob/master/packages/firebase_core/firebase_core_web/lib/src/firebase_sdk_version.dart
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: 'AIzaSyABpefHT9ksRK1KxOcI7FZwdlBt_VGR7cE',
  appId: '1:972108730405:web:3b06edd3d3ea7779bf2fcc',
  messagingSenderId: '972108730405',
  projectId: 'taxzilla7040',
  authDomain: 'taxzilla7040.firebaseapp.com',
  storageBucket: 'taxzilla7040.appspot.com',
  measurementId: 'G-CCKDDCDYP9',
});

const messaging = firebase.messaging();

// Optional:
messaging.onBackgroundMessage((message) => {
  console.log("onBackgroundMessage", message);
});