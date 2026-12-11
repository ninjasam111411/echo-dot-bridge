// One-time login. Starts a local page; you sign in to Amazon there.
// Saves a reusable token to alexa-token.json. Your password never leaves your PC.
const AlexaRemote = require('alexa-remote2');
const fs = require('fs');
const path = require('path');
const TOKEN = path.join(__dirname, 'alexa-token.json');

const alexa = new AlexaRemote();
console.log('\n==============================================================');
console.log(' Open this in your browser and sign in to Amazon:');
console.log('        http://127.0.0.1:3456/');
console.log(' (Use the same Amazon account your Echo Dot is on.)');
console.log('==============================================================\n');

alexa.init({
  proxyOnly: true,
  proxyOwnIp: '127.0.0.1',
  proxyPort: 3456,
  amazonPage: 'amazon.com',
  acceptLanguage: 'en-US',
  bluetooth: false,
  logger: console.log
}, (err) => {
  if (err) { console.error('\nLogin failed:', err.message || err); process.exit(1); }
  try {
    fs.writeFileSync(TOKEN, JSON.stringify(alexa.cookieData || {}, null, 2));
    console.log('\nSUCCESS - logged in and token saved to alexa-token.json');
    console.log('You can close this window now.');
  } catch (e) {
    console.error('Could not save token:', e.message);
  }
  process.exit(0);
});
