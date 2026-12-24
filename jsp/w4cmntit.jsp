<html>
<!-- ----------- w4cmntit.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CMNTIT" D ^%W1ARG,^W4CSS D INITUR^W4MENU("EDOPT")' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function HiddenMe()
{
  parent.document.getElementById("ifrcmnt").style.visibility='hidden'
  //parent.document.getElementById("ifrcmnt").src=""
}

function ClickCmnt(cdcmnt) // --- from W4CMNT ( Click on comment )
{
   //alert("w4cmntit.ClickCmnt: cdcmnt="+cdcmnt)
   var prm="w4cmntit.jsp;"+cdcmnt
   var a=<m:serverExec expr='N CDCMNT S CDCMNT=$$^W4PRMSRV(PRM) W $$SBM^W4CMNT(CDCMNT)' varName='PRM' varValue='prm' />
   //alert("w4cmnt: ClickCmnt:a="+a)
   var jb=JB()
   var pord=parent.ord 
   if ( pord !== null && pord !== undefined )
   {
    pord.ShowMenu()
   }
}

function NewTxt()
{
  parent.tfr.location.replace("w4abc.jsp?JB="+JB()+"&TXT=<m:out expr='$G(%ARG("TXT"))' />&SHID=<m:out expr='$G(%ARG("SHID"))' />&FIRST=1")
}

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()'>
<m:exec expr='D ^W4CMNT($G(%ARG("TXT")))' />

</m:session>
</body>
</html>


