// Send a spoken-style command (e.g. set a timer -> shows on the LED).
// Usage: node cmd.js set a timer for 5 minutes
const connect = require('./_init');
const text = process.argv.slice(2).join(' ');
if (!text) { console.error('Give a command, e.g.  alexa-cmd set a timer for 2 minutes'); process.exit(1); }
connect((alexa) => {
  const target = pickDevice(alexa);
  if (!target) { console.error('No Echo device found.'); process.exit(1); }
  alexa.sendSequenceCommand(target, 'textCommand', text, (e) => {
    if (e) { console.error('Send failed:', e.message || e); process.exit(1); }
    console.log('Command sent to "' + target + '": ' + JSON.stringify(text));
    process.exit(0);
  });
});
function pickDevice(alexa) {
  if (process.env.ALEXA_DEVICE) return process.env.ALEXA_DEVICE;
  const devs = Object.values(alexa.serialNumbers || {});
  const echo = devs.find(d => /echo|dot/i.test((d.accountName||'') + ' ' + (d.deviceFamily||'')));
  return echo ? echo.accountName : (devs[0] ? devs[0].accountName : null);
}
