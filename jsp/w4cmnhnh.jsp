<html>
<!-- ----------- w4cmnhnh.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CMNHNH" D ^%W1ARG,^W4CSS I $G(%ARG("START")) D TMPS^W4MENU K @TMPS D INITUR^W4MENU(1)' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function ClickCmnt(cdcmnt) // --- from W4CMNT ( Click on comment )
{
  //alert("w4cmnhnh: ClickCmnt: cdcmnt="+cdcmnt)
  var a=<m:serverExec expr='W $$SBM^W4CMNHNH(CDCMNT)' varName='CDCMNT' varValue='cdcmnt' />
  //alert("w4cmnhnh: ClickCmnt:a="+a)

 var a=parent.parent.location.href
 //alert("a="+a)
 if ( a.indexOf("&DISCNIS=1") > -1 )
 {
   var to="w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />&FIRST=1"
   parent.parent.location.replace(to)
   return
 }

 parent.location.replace("w4payvw.jsp?JB="+GetJB())
 parent.parent.fn.location.replace("w4payfn.jsp?JB="+GetJB())
}

function NewTxt()
{
  parent.location.replace("w4abchnh.jsp?JB="+GetJB())
  parent.parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=6&VZ=CMNTABC")
}

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()'>
<m:exec expr='D ^W4CMNHNH' />

</m:session>
</body>
</html>


