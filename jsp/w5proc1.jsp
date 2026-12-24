function ClickSmallChk(elid,lbid,lbnmid,nm,rad)
{ 
   if ( GetVl(elid) == '' ) return
   if ( GetVl(lbid) == '' ) return

   var el=GetId(elid)
   var lb=GetId(lbid)
   var lbnm=GetId(lbnmid)

   if (el == null || el == undefined ) return;
   if (lb == null || lb == undefined ) return;


   if (lbnm == null || lbnm == undefined ) { lbnm="" }

   if (nm == null || nm == undefined ) { nm="" }
   if (rad == null || rad == undefined ) { rad=false }

   if ( el !== null && el !== undefined && lb !== null && lb !== undefined )
   {
    //console.log('checked='+el.checked)
    if ( el.checked )
     { 
      //console.log("checked lb.id="+lb.id) 
      if ( !rad )
      {
       lb.innerHTML='<m:out expr='$$SHOWV^W3CSM' />'
      }
      if ( rad )
      {
       lb.innerHTML='<m:out expr='$$SHOWV^W3CSM(1)' />'
      }

      if ( lbnm !=="" )
      {
       lbnm.style.color="brown"
      }
     }
    else
     {
      lb.innerHTML='<m:out expr='$$SHOWO^W3CSM' />'
      if ( lbnm !=="" )
      {
       lbnm.style.color="black"
      }
     }

     if ( rad && nm !=="" )
     {
       var j,k,nom,aelid,ael,albid,alb,albnmid,albnm 
       var arrnm=document.getElementsByName(nm)
       for ( j=0 ; j<arrnm.length ; j++ )
       {
        if (arrnm[j].id !== elid )
         {
          aelid=arrnm[j].id
          ael=GetId(aelid)
          nom=GetNomId(aelid) 
          //alert("nom="+nom)
          albid="lb"+nom
          alb=GetId(albid)
          albnmid="lbnm"+nom 
          albnm=GetId(albnmid)
          if ( alb !== null && alb !== undefined )
          { 
           alb.innerHTML='<m:out expr='$$SHOWO^W3CSM' />'
          }
          if ( albnm !== null && albnm !== undefined )
          { 
           albnm.style.color='black'
          }
         } // --- arrnm !== elid
       } // --- end for 
      } // --- end rad
   } // el not null
}


