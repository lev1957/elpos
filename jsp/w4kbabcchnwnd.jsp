<m:if expr='$$KBVRT^W4PRM' >
 document.addEventListener('click', function(event) {
   var wintop=window.top
   var lastwnd=wintop["lastabcwin"]
   var elid=wintop["lastabcel"]
   //alert("elid="+elid+" lastwnd.href="+lastwnd.location.href)
   if ( lastwnd !==null && lastwnd !== undefined && elid !== null && elid !== undefined && elid !=="" )
   {
     var el=lastwnd.document.getElementById(elid)
     if ( el !== null && el !== undefined )
     { 
       var ev=new Event('change')
       el.dispatchEvent(ev)
     }
   }
 });
</m:if>
