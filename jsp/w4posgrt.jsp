<html>
<!-- -------------------- w4posgrt.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Save()
{
 Submit()
}

function Submit()
{
 var i,pos,ulam,ulid
 var tb=GetId("TbPosGrt")
 var prm="w4posgrt.Submit;"
 for ( i=1;i<tb.rows.length;i++)
 {
   pos=ClrNmb(tb.rows[i].cells[0].innerHTML)
   ulid="grt"+pos
   grt=GetId(ulid).value
   prm=prm+pos+";"+grt+"~"
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4POSGRT(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 Back()
}

function Back()
{
 BackHref("HRFTB")
}
</script>
</head>

<body style="background-color:white">

<m:exec expr='D ^W4POSGRT' />

</body>
</m:session>
</html>


















































































































































































