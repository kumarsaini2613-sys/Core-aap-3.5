BUDHANA ENERGY AUDIT PRO — CLOUD LOGIN BUILD v0.4

Included: November 2026 source reference, 29 station selector entries, existing local reading/monthly/noting modules, Firebase Email/Password LOGIN, and per-account Firestore backup/sync.

IMPORTANT STATUS
- The app is configured with the previously supplied Firebase Web App configuration for project: energy-acount.
- This build uses sign-in only. It does NOT create accounts in the app. Admin must create employee/login accounts in Firebase Authentication console.
- Cloud data is stored under users/{uid}/appData/main. Each login account can access only its own document with the rules below. This is same-account multi-device sync, NOT yet shared Admin/Employee station-wise access. Role-based employee permissions are a separate next phase.
- Existing localStorage values are preserved. When a device has no local app records, cloud records are restored. When both local and cloud records exist, existing local keys are preserved and missing keys are restored; take a JSON backup before first login.
- Offline edits stay in local browser storage; after reconnecting, a signed-in app attempts to upload them. Same-account concurrent editing is last-write-wins at the app snapshot level; avoid simultaneous edits from two devices.
- No claim of full browser/device testing. JavaScript syntax check only.

FIREBASE SETUP (ONE-TIME)
1. Firebase Console > project energy-acount.
2. Authentication > Sign-in method > enable Email/Password.
3. Authentication > Users > Add user. Create the first admin login and any employee logins here. The app has no public signup button.
4. Firestore Database > create database if it does not exist.
5. Firestore > Rules: paste the contents of firestore.rules and Publish.
6. Upload ALL files in this ZIP to the ROOT of the GitHub Pages repository (index.html at root). Do not delete the previous deployment before keeping a backup.
7. Open the new GitHub Pages URL. Login with the same email/password on each device.

SECURITY NOTE
Firebase web apiKey is not a password. Access is controlled by Firebase Authentication and Firestore Rules. Never publish service-account keys or private credentials. The rules in this build isolate data by Firebase UID; they do not implement shared employee station assignments.

CURRENT LIMITATIONS
- Admin/Employee roles and station assignment permissions are not implemented in this build.
- Firebase rules must be published and Email/Password provider enabled before cloud login works.
- PDF with embedded SLD is not implemented.
- Full end-to-end browser test against the live Firebase project has not been performed.


VERSION 0.5 UPDATE — INCOMING-WISE BUSBAR LOSS
- Added separate busbar-loss result for each 11 kV Incoming.
- Each outgoing feeder has an editable Incoming Mapping selector.
- Initial mapping suggestion follows the order of meter rows (outgoing feeders are assigned to the most recent preceding Incoming).
- IMPORTANT: verify/correct every feeder assignment against the November 2026 Flow Diagram / actual SLD before relying on calculated loss. The source diagram may show non-sequential or cross-group feeder connections.
- Mapping is saved with the station/month reading record and is included in the existing local/cloud payload mechanism.
- Overall station busbar loss remains available as the total summary.
