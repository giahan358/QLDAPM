(() => {
    'use strict';
    if(!document.getElementById('purchase-history-body'))return;
    let timer=null,stopped=false,lastRefresh=0;
    function refresh(){
        if(stopped || document.hidden || navigator.onLine===false)return;
        // Focus and visibility events often arrive together; send one refresh only.
        if(Date.now()-lastRefresh<1000)return;
        lastRefresh=Date.now();window.dispatchEvent(new Event('unibook:orders-changed'));
    }
    function schedule(immediate=false){
        clearInterval(timer);timer=null;
        if(stopped || document.hidden || navigator.onLine===false)return;
        if(immediate)refresh();
        timer=setInterval(refresh,5000);
    }
    document.addEventListener('visibilitychange',()=>schedule(true));
    window.addEventListener('focus',()=>schedule(true));
    window.addEventListener('online',()=>schedule(true));
    window.addEventListener('offline',()=>schedule());
    window.addEventListener('pagehide',()=>{clearInterval(timer);timer=null;});
    window.addEventListener('pageshow',()=>schedule(true));
    window.addEventListener('unibook:order-sync-stop',()=>{stopped=true;clearInterval(timer);timer=null;});
    schedule();
})();
