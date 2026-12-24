<html>
<!-- -------------------- w6prm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Submit()
{
 var i,pos,emvid,emvnum,emvadr,emvarm
 var tb=GetId("TblKiosk")
 var mkbl=GetVl("mkbl")
 if ( +mkbl == 0 ) 
 {
   MsgA("MUSTCHOICERECEIVER")
   return
 }
 var soad=GetVl("soad")
 var prm="w6prm.Submit;"+mkbl+";"+soad+";"

 var ok=false
 for ( i=1;i<tb.rows.length;i++)
 {
   pos=ClrNmb(tb.rows[i].cells[0].innerHTML)
   tblid="tblnum"+pos
   tblnum=GetVl(tblid)
   drcid="drc"+pos
   drc=GetVl(drcid)
   if ( +tblnum > 0 ) ok=true
   prm=prm+pos+"~"+tblnum+"~"+drc+";"
 }

 if ( !ok ) 
 {
   MsgA("MUSTCHOICETABLE")
   return
 }

 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W6PRM(PRM) W 1' varName='PRM' varValue='prm' />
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

 <m:exec expr='D ^%W1HD("KIOSKPARAMETERS")' />

 <m:exec expr='D ^W6PRM' />

</body>
</m:session>
</html>

