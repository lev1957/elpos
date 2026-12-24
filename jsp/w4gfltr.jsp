
function ShowGFltr()
{
 var prmmrkz="-"
 var mrkz=document.getElementsByName("mrkz")
 for ( i=0 ; i< mrkz.length ; i++ )
 { 
  if ( mrkz[i].checked )
  {
   prmmrkz=prmmrkz+(+i+1)+"-"
  }
 }
 //alert("prmmrkz="+prmmrkz)

 var days=document.getElementsByName("days")
 var prmday=""
 if ( days !== null && days !== undefined )
 {
  for ( i=0 ; i< days.length ; i++ )
  { 
   if ( days[i].checked )
   {
    prmday=prmday+(+i+1)
   }
  }
 }

 var prmsik='0'
  
 var sik=GetId("sik")
 if ( sik !== null && sik !== undefined )
 {
  if ( GetId("sik").checked ) prmsik='1'
 }

 var prmrkz='0'
 if ( GetId("rkz").checked ) prmrkz='1'
 
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MRKZ")
 hrf=HrefWithoutPrmS(hrf,"&DAYS")
 hrf=HrefWithoutPrmS(hrf,"&RKZ")
 hrf=HrefWithoutPrmS(hrf,"&SIK")

 hrf=hrf+"&MRKZ="+prmmrkz+"&DAYS="+prmday+"&RKZ="+prmrkz+"&SIK="+prmsik
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}


