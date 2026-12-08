/* Per-tab authenticated session heartbeat for FX WOLVER admin monitoring. */
(function(){
  'use strict';
  var C=window.FXW_CONFIG||{}, U=String(C.SUPABASE_URL||'').replace(/\/+$/,''), K=String(C.SUPABASE_ANON_KEY||'');
  if(!U||!K)return;
  var ref=U.replace(/^https?:\/\//,'').split('.')[0].split(':')[0], tokenKey='sb-'+ref+'-auth-token', idKey='fxw.session.id', sid='', initialized=false;
  function token(){try{var s=JSON.parse(localStorage.getItem(tokenKey)||'null');return s&&s.access_token||'';}catch(e){return '';}}
  function uuid(){try{return crypto.randomUUID();}catch(e){return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g,function(c){var r=Math.random()*16|0;return (c==='x'?r:(r&3|8)).toString(16);});}}
  function call(fn,body,keepalive){var t=token();if(!t)return Promise.resolve();return fetch(U+'/rest/v1/rpc/'+fn,{method:'POST',headers:{apikey:K,Authorization:'Bearer '+t,'Content-Type':'application/json'},body:JSON.stringify(body),keepalive:!!keepalive}).catch(function(){});}
  function start(){if(!token())return;try{sid=sessionStorage.getItem(idKey)||'';if(!sid){sid=uuid();sessionStorage.setItem(idKey,sid);}}catch(e){if(!sid)sid=uuid();}
    var ua=(navigator.userAgent||'').slice(0,500), device=(navigator.userAgentData&&navigator.userAgentData.platform)||navigator.platform||'';
    call('fxw_session_ping',{p_session_id:sid,p_user_agent:ua,p_device_label:String(device).slice(0,100)});
  }
  function end(){if(!sid){try{sid=sessionStorage.getItem(idKey)||'';}catch(e){}}if(sid){call('fxw_session_end',{p_session_id:sid},true);try{sessionStorage.removeItem(idKey);}catch(e){}sid='';}}
  function ready(){if(initialized)return;initialized=true;if(window.FXWGate&&window.FXWGate.mode==='user'){start();window.setInterval(start,60000);var old=window.FXWGate.signOut;if(typeof old==='function')window.FXWGate.signOut=function(){end();return old.apply(this,arguments);};}}
  document.addEventListener('fxw:gate',ready);if(document.readyState!=='loading')setTimeout(ready,0);
  window.addEventListener('pagehide',end);
})();
