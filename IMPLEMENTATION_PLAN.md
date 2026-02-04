# Chat App Backend Implementation Plan

## 📋 Overview
Transform the chat app into a fully functional real-time messaging application using Firebase and Node.js backend.

## 🔥 Firebase Setup Steps

### 1. Create Firebase Project
```bash
# Login to Firebase
firebase login

# Initialize Firebase in your project
firebase init
```

Select these features:
- ✅ Firestore
- ✅ Functions
- ✅ Storage
- ✅ Authentication

### 2. Firebase Console Configuration
Go to [Firebase Console](https://console.firebase.google.com)

1. **Create a new project** or use existing
2. **Enable Authentication Methods:**
   - Email/Password
   - Google Sign-In
   - Facebook Login
   - Apple Sign-In

3. **Add Android App:**
   - Package name: `com.example.chatapp`
   - Download `google-services.json`
   - Place in `android/app/`

4. **Add iOS App:**
   - Bundle ID: `com.example.chatapp`
   - Download `GoogleService-Info.plist`
   - Place in `ios/Runner/`

### 3. Firestore Database Structure

```
users/
  {userId}/
    - username: string
    - email: string
    - profileImage: string
    - status: string (online/offline)
    - lastSeen: timestamp
    - createdAt: timestamp

chats/
  {chatId}/
    - participants: array[userId1, userId2]
    - lastMessage: string
    - lastMessageTime: timestamp
    - unreadCount: map {userId: count}
    - createdAt: timestamp

messages/
  {chatId}/
    {messageId}/
      - senderId: string
      - text: string
      - type: string (text/image/file)
      - fileUrl: string (optional)
      - timestamp: timestamp
      - read: boolean

calls/
  {callId}/
    - callerId: string
    - receiverId: string
    - type: string (voice/video)
    - status: string (ringing/ongoing/ended/missed)
    - startTime: timestamp
    - endTime: timestamp
    - duration: number

stories/
  {userId}/
    {storyId}/
      - imageUrl: string
      - timestamp: timestamp
      - views: array[userId]
      - expiresAt: timestamp
```

### 4. Storage Structure

```
profiles/
  {userId}/
    profile.jpg

messages/
  {chatId}/
    {messageId}/
      image.jpg
      file.pdf

stories/
  {userId}/
    {storyId}.jpg
```

## 🔧 Backend Functions (Node.js)

### Cloud Functions to Create:

1. **sendNotification** - Send FCM notifications for new messages
2. **createChat** - Initialize new chat between users
3. **updateUserStatus** - Update online/offline status
4. **cleanupOldStories** - Delete stories older than 24 hours
5. **updateCallStatus** - Handle call state changes

## 📱 Flutter Implementation Tasks

### Phase 1: Authentication (Priority: HIGH)
- [ ] Initialize Firebase in main.dart
- [ ] Create AuthService
- [ ] Implement Email/Password registration
- [ ] Implement Email/Password login
- [ ] Implement Google Sign-In
- [ ] Implement Facebook Login
- [ ] Implement Apple Sign-In
- [ ] Add password reset functionality
- [ ] Update Login/Register pages with Firebase

### Phase 2: User Profile (Priority: HIGH)
- [ ] Create UserModel
- [ ] Create UserService
- [ ] Implement profile creation
- [ ] Implement profile image upload
- [ ] Implement profile editing
- [ ] Add online/offline status
- [ ] Update Settings page

### Phase 3: Chat Functionality (Priority: HIGH)
- [ ] Create ChatModel and MessageModel
- [ ] Create ChatService
- [ ] Implement real-time message sending
- [ ] Implement real-time message receiving
- [ ] Add message read receipts
- [ ] Add typing indicators
- [ ] Implement image sending
- [ ] Implement file sending
- [ ] Add chat list with last message
- [ ] Update HomePage with real chats
- [ ] Update Chat page with real messages

### Phase 4: Stories/Status (Priority: MEDIUM)
- [ ] Create StoryModel
- [ ] Create StoryService
- [ ] Implement story upload
- [ ] Implement story viewing
- [ ] Add story expiration (24h)
- [ ] Update status bar on HomePage

### Phase 5: Calls (Priority: LOW)
- [ ] Integrate WebRTC or Agora
- [ ] Implement voice calls
- [ ] Implement video calls
- [ ] Add call history
- [ ] Update CallPage with real calls

### Phase 6: Push Notifications (Priority: MEDIUM)
- [ ] Set up FCM
- [ ] Handle foreground notifications
- [ ] Handle background notifications
- [ ] Add notification sounds

### Phase 7: Additional Features (Priority: LOW)
- [ ] Search users
- [ ] Block/Unblock users
- [ ] Delete messages
- [ ] Edit messages
- [ ] Message reactions
- [ ] Group chats
- [ ] Media gallery

## 🔐 Security Rules

### Firestore Rules:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own data
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Chat participants can read/write
    match /chats/{chatId} {
      allow read: if request.auth.uid in resource.data.participants;
      allow write: if request.auth.uid in resource.data.participants;
    }
    
    // Messages readable by chat participants
    match /messages/{chatId}/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
    }
  }
}
```

### Storage Rules:
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /profiles/{userId}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    match /messages/{chatId}/{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## 📝 Next Steps

1. **Set up Firebase project** in Firebase Console
2. **Download config files** (google-services.json, GoogleService-Info.plist)
3. **Initialize Firebase** in Flutter app
4. **Create backend functions** folder
5. **Start with Authentication** implementation
6. **Build incrementally** - Test each feature before moving to next

## 🚀 Estimated Timeline

- **Phase 1 (Auth):** 1-2 days
- **Phase 2 (Profile):** 1 day
- **Phase 3 (Chat):** 3-4 days
- **Phase 4 (Stories):** 1-2 days
- **Phase 5 (Calls):** 2-3 days (complex)
- **Phase 6 (Notifications):** 1 day
- **Phase 7 (Additional):** 2-3 days

**Total:** 11-16 days for full implementation

## 💡 Tips

- Test each feature thoroughly before moving to next
- Use Firebase Emulator Suite for local testing
- Implement error handling for all Firebase operations
- Add loading states for all async operations
- Cache data locally using shared_preferences
- Optimize Firestore queries to reduce costs
