<html>
<!--  --------------------- w3submit.jsp ----------- -->
<head>
<title>Member Options</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<script>

<m:exec expr="D NEWORD^%W1JS" />

function Back2Main()
 {
  self.close()
 }

function KeyPress(jb,code,e)
 {
  if (e===null) return;
  if (e.keyCode===13) {NewOrd(jb,code);return;}
  if (e.which===13) {NewOrd(jb,code);return;}
 }

function ToProfile(CODE,jb)  //---- if was click on user profile
{
 window.location.replace("w3ordrg.jsp?JB="+jb+"&CODE="+CODE+"&FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />");
}

function ListOrd(jb,CODE) // ---  if was click on 
{ 
   self.location.replace("w3ordls.jsp?JB="+jb+"&CODE="+CODE+"&FULLWIN=1")
}

function ListOrdRep(jb,CODE) // ---  if was click on Order List 
{ 
  self.location.replace("w3rcv.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE="+CODE+"&FULLWIN=1")
}

</script>
</head>

<body onKeyPress="KeyPress('<m:out expr="$G(JB)" />','<m:out expr='$P($G(%ARG("PRM")),"~")' />',event)">
<m:exec expr="D ^W3SUBMIT" />
</body>
</m:session>
</html>




































