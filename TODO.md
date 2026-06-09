# Troubleshooting Total Expense Display

## Issue
Home screen total shows 0, expense_list shows 1050.

## Quick Debug Steps
1. Hot restart app (R in VSCode terminal).
2. Pull-to-refresh on home screen.
3. Check Firebase Firestore 'expenses' collection - confirm logged-in user's UID matches 'userId' field.
4. Verify login - console.log(AuthService().currentUser.uid) matches.

## Code Verification
- Both screens use identical `FirestoreService().getUserTotal(userId)` stream.
- Home has `userId = AuthService().currentUser?.uid` null-safe.
- If 0 persists, likely auth userId mismatch with data.

Copy terminal logs or Firestore screenshot if needed.

