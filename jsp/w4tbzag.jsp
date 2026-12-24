<html>
<!-- -------------------- w4tbzag.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Save()
{
 var zag,i,pos,prm,t
 var t=GetId("TblZag")
 //alert("Save.t="+t)
 prm="w4tbzag.Save"
 var a=<m:serverExec expr='K @$$^W4GL("W4ZAG") W 1' varName='PRM' varValue='prm' />
 for ( i=1 ; i < t.rows.length ; i++ )
 { 
   pos=GetNumHTML("pos"+i)
   zag=GetVl("zag"+i)
   prm="w4tbzag.Save;"+pos+";"+zag
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4TBZAG(PRM)' varName='PRM' varValue='prm' />
 } 
 
 MsgA("SAVED")
 Back()
}

function Back()
{
 BackHref("HRFB")
}

</script>

</head>

<body>

 <m:exec expr='D ^W4TBZAG' />

</body>
</m:session>
</html>


















































































































































































