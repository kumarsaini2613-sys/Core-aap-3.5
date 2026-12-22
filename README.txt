BUDHANA ENERGY AUDIT PRO — CLOUD RESTORE

Extract this folder. Keep a backup of the current repository before replacing index.html.
Upload index.html to the repository root and keep existing PWA files (manifest, service worker, icons).
Deploy Firestore Rules separately with Firebase CLI after signing in:
  npx firebase-tools@latest login
  npx firebase-tools@latest deploy --only firestore:rules --project energy-acount

See FIREBASE_SETUP_HI.txt for migration behavior and data-safety limitations.
