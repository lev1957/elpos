<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<script>

var winent=null;
function winopen(msd,wd,hg,pr800)
{
  var to="w3menu.jsp?MSD="+msd+"&NEWPAGE=1&FULLWIN=1&PR800="+pr800
  winent=self.location.replace(to)
  //winent=window.open(to,"","toolbar=no,location=0,scrollbars=1,directories=0,width="+wd+",height="+hg);
 /*
  if (!winent) 
  {
    var msg=
    alert("Turn off pop-up blocker,please !");
    self.close()
    return;
  }
  self.close()
  */
  return;
}

function ToMenu(msd)
{
 //alert("ToEnter: winent="+winent)
 var wd=screen.availWidth;
 var pr800=0
 if (wd<801) {pr800=1;}
 var hg=screen.availHeight;

 if (wd>1024) {wd=wd*0.9}
 if (winent ===undefined) {winent=null}
 if (winent ===null) winopen(msd,wd,hg,pr800)
 
 if (winent.closed) winopen(msd,wd,hg,pr800)

 MsgA("ALREADYOPENED","")
}
</script>
</head>
<body onLoad="ToMenu('<m:out expr='$G(%ARG("MSD"))' />')" >
</body>
</m:session>
</html>
