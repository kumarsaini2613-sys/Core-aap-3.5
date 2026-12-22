@echo off
REM Deploy ONLY Firestore rules. This does not delete or overwrite Firestore documents.
npx firebase-tools@latest deploy --only firestore:rules --project energy-acount
pause
