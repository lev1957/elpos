<html>
<!-- --------------------- W3SNDORD.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>


function ShowOrd(jb,Nom,rcv)
{
 //alert("jb="+jb+"  Nom="+Nom+"  RCV="+rcv)
 self.location.replace("w3ordvw.jsp?JB="+jb+"&W3ORDLS="+Nom+"&RCV="+rcv)
} 


function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 


function Print()
{
 self.print()
}

function OnLoad()
{
  var href=self.location.href
  href=href.replace(/&/g,"^")
  //alert("href="+href)
  var a=<m:serverExec expr='D PUT^%W1PRM("HREF",HREF) W 1' varName='HREF' varValue='href' />
}
</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr="D ^W3SNDORD" />
</m:session>
</body>
</html>
























































































