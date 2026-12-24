<html>
<!-- --------------------- W6KIOSK ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D ^%W1ARG D PUT^%W1PRM("W6KIOSK",1) S:+$G(%ARG("MSD"))=0 %ARG("MSD")=1 D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<head>
<script>
function OnLoad()
{
 var wd=screen.availWidth
 var hg=screen.availHeight
 var drc='<m:out expr='$$W6DRC^W4PRM' />'
 if ( drc == '1' && hg < wd )
 {
  var a 
  a=hg ; hg=wd ; wd=a ;
 }

 var to

 var prm="w6kiosk.OnLoad;"+wd+";"+hg
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",$P(PRM,";")) D PUT^%W1PRM("HGSCR",$P(PRM,";",2)) W 1' varName='PRM' varValue='prm' />
 
 if ( hg > wd )
 {
   to="w4hzgmlz.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&MSD=1"
   self.location.replace(to)
   return
 }
 else
 {
   to="w6kiosk1.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&MSD=1"
   self.location.replace(to)
   return
 } 
}
</script>
</head>

<body onLoad="OnLoad()">
</body>
</m:session>
</html>







































































