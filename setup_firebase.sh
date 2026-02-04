#!/bin/bash

echo "🚀 Firebase Setup Helper Script"
echo "================================"
echo ""

# Check if Firebase CLI is installed
if ! command -v firebase &> /dev/null; then
    echo "❌ Firebase CLI not found!"
    echo "Installing Firebase CLI..."
    npm install -g firebase-tools
else
    echo "✅ Firebase CLI is installed"
fi

echo ""
echo "📝 Next steps:"
echo "1. Run: firebase login"
echo "2. Run: firebase init"
echo "3. Select: Firestore, Functions, Storage"
echo "4. Follow the prompts"
echo ""
echo "📖 For detailed instructions, see FIREBASE_SETUP.md"
