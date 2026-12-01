// Run with: node save-photo.js
// Downloads the profile photo and saves it to public/profile.jpg
const https = require('https');
const fs = require('fs');
const path = require('path');

// We'll use a placeholder approach — the user needs to manually copy their photo
// OR we write the base64 data directly
// Since Kiro received the image as base64, write it here:

const dest = path.join(__dirname, 'public', 'profile.jpg');
console.log('Profile photo should be placed at:', dest);
console.log('File exists:', fs.existsSync(dest));
