<html>
<!-- -------------------- w4tbpsl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Save()
{
 MsgI("WAIT") 
 setTimeout('Save1()',500)
}

function Save1()
{
 var psl,i,tel,prm
 var t=GetId("TblPsl")

 for ( i=1 ; i < t.rows.length ; i++ )
 { 
   psl=t.rows[i].cells[0].innerHTML
   tel=GetVl("tel"+psl)
   prm="w4tbpsl.Save;"+psl+";"+tel
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4TBPSL(PRM)' varName='PRM' varValue='prm' />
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

 <m:exec expr='D ^W4TBPSL' />
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































