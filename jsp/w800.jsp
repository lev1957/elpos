
<script>
 var wd=screen.availWidth;
 var pr800=0
 if (wd<801) {pr800=1;}
 pr800=pr800+""
 //alert("pr800="+pr800)
 var hrf=self.location.href
 hrf=hrf.replace(/\&NEWPAGE\=1/,"")
 var a=<m:serverExec expr='D PUT^%W1PRM("PR800",PR800) W 1' varName='PR800' varValue='pr800' />
 //alert(hrf)
 if (hrf.indexOf("PR800="+pr800) == -1 )
 {
  if (hrf.indexOf("PR800")> -1)
  { 
   var ind1=hrf.indexOf("PR800")
   var hrf2=hrf.substr(ind1)
   var ind2=hrf2.indexOf("&")
   if ( ind2 == -1 )
    {
     hrf=hrf.substr(0,ind1)+"PR800="+pr800
    }
   else
    {
     hrf=hrf.substr(0,ind1)+"PR800="+pr800+hrf2.substr(ind2)
    }

   //alert(hrf)
   self.location.replace(hrf)
  }

  else
   {
     if (hrf.indexOf("?")>-1) { hrf=hrf+"&PR800="+pr800; }
     else { hrf=hrf+"?PR800="+pr800 ;}

     self.location.replace(hrf)
   }
 }
</script>







