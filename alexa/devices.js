// Lists the Alexa devices on your account (use a name with ALEXA_DEVICE).
const connect = require('./_init');
connect((alexa) => {
  const devs = Object.values(alexa.serialNumbers || {});
  if (!devs.length) { console.log('No devices found.'); process.exit(0); }
  console.log('\nYour Alexa devices:');
  devs.forEach(d => console.log('  - ' + (d.accountName || '(unnamed)') + '   [' + (d.deviceFamily || '?') + ']'));
  console.log('\nSet a default with:  setx ALEXA_DEVICE "Echo Dot"   (then open a new terminal)');
  process.exit(0);
});
