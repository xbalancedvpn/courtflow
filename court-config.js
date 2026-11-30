// Court labels are presentation names; the matchmaking engine still uses 1..N slots.
export const sportName=s=>s==='badminton'?'Badminton':'Pickleball';
export function courtNames(session){
 const count=Math.max(1,Math.min(10,Number(session?.courts)||1));
 const names=Array.isArray(session?.court_labels)?session.court_labels:[];
 return Array.from({length:count},(_,i)=>String(names[i]||'Court '+(i+1)).trim());
}
export function courtName(session,number){
 const n=Number(number);
 return courtNames(session)[n-1]||'Court '+number;
}
export function validateCourtNames(value,count){
 const labels=Array.isArray(value)?value:String(value||'').split(/\r?\n|,/).map(s=>s.trim());
 if(!Number.isInteger(Number(count))||count<1||count>10)throw Error('Choose 1 to 10 courts');
 if(labels.length!==Number(count))throw Error('Enter one court name per used court ('+count+' names).');
 if(labels.some(s=>!s||s.length>48))throw Error('Each court name must contain 1–48 characters');
 if(new Set(labels.map(s=>s.toLocaleLowerCase())).size!==labels.length)throw Error('Court names must be unique for the event');
 return labels;
}
