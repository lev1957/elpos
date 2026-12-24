<html>
<!-- --------------------- W3FDBBD.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function ShowOrd(jb,Nom)
{
 //alert("ShowOrd")
 var hrf=self.location.href
 hrf=hrf.replace(/\&/g,"^")
 var a=<m:serverExec expr='D PUT^%W1PRM("HREF",HREF) W 1' varName='HREF' varValue='hrf' />
 var to=PayPage()+"?JB="+jb+"&W3ORDLS="+Nom+"&RCV=1"
 //alert("to="+to+" hrf="+hrf)
 SaveScrollY(self)
 self.location.replace(to)
} 


function OnLoad()
{
 //alert("OnLoad")
 SetScrollY()
}

</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W3FDBBD' />
</m:session>
</body>
</html>
























































































