<html>
<!-- -------------------- w4posemv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' /> 

<style>
<m:if expr='$$^W4TABLET=2'>
 input { 
   font-size:<m:out expr='$$^W3FSZ(11)' />
 }      
</m:if> 
</style>

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
 var i,pos,emvid,emvnum,emvadr,emvarm
 var tb=GetId("TbPosEmv")
 var prm="w4posemv.Submit;"
 for ( i=1;i<tb.rows.length;i++)
 {
   pos=ClrNmb(tb.rows[i].cells[0].innerHTML)
   emvid="emvnum"+pos
   emvnum=GetId(emvid).value
   emvid="emvadr"+pos
   emvadr=GetId(emvid).value
   emvid="emvarm"+pos
   emvarm=GetVl(emvid)
   emvid="emvterm"+pos
   emvterm=GetVl(emvid)
   prm=prm+pos+"~"+emvnum+"~"+emvadr+"~"+emvarm+"~"+emvterm+";"
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4POSEMV(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 Back()
}

function Back()
{
 BackHref("HRFTB")
}

function OnLoad()
{
 InputClickListener("","","parent.hd.AddChn()" )
}
</script>
</head>

<body style="background-color:white" onLoad="OnLoad()">

<m:exec expr='D ^W4POSEMV' />

</body>
</m:session>
</html>


















































































































































































