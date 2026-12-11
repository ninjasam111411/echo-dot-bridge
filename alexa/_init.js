// shared: load saved token and init AlexaRemote
const AlexaRemote = require('alexa-remote2');
const fs = require('fs');
const path = require('path');
const TOKEN = path.join(__dirname, 'alexa-token.json');

module.exports = function connect(cb) {
  if (!fs.existsSync(TOKEN)) {
    console.error('Not logged in yet. Run  alexa-login  first.');
    process.exit(1);
  }
  const cookieData = JSON.parse(fs.readFileSync(TOKEN, 'utf8'));
  const alexa = new AlexaRemote();
  alexa.init({
    cookie: cookieData,
    amazonPage: 'amazon.com',
    acceptLanguage: 'en-US',
    bluetooth: false,
    logger: () => {}
  }, (err) => {
    if (err) {
      console.error('Auth error (token may have expired - run alexa-login again):', err.message || err);
      process.exit(1);
    }
    cb(alexa);
  });
};
