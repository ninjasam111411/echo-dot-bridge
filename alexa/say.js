// Make the Echo speak.  Usage: node say.js Hello there
const connect = require('./_init');
const text = process.argv.slice(2).join(' ') || 'Hello from your P C.';
connect((alexa) => {
  const target = pickDevice(alexa);
  if (!target) { console.error('No Echo device found. Run alexa-devices to see names.'); process.exit(1); }
  alexa.sendSequenceCommand(target, 'speak', text, (e) => {
    if (e) { console.error('Send failed:', e.message || e); process.exit(1); }
    console.log('Spoken on "' + target + '": ' + JSON.stringify(text));
    process.exit(0);
  });
});
function pickDevice(alexa) {
  if (process.env.ALEXA_DEVICE) return process.env.ALEXA_DEVICE;
  const devs = Object.values(alexa.serialNumbers || {});
  const echo = devs.find(d => /echo|dot/i.test((d.accountName||'') + ' ' + (d.deviceFamily||'')));
  return echo ? echo.accountName : (devs[0] ? devs[0].accountName : null);
}
