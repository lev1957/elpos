<html>
<!-- -------------------- w4snou1rep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4SNOU1")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  var prm="w4snou1rep.OnLoad"
  var err=<m:serverExec expr='S A=$$GETP^%W1PRM("SNOU1ERR") D KILL^%W1PRM("W4SNOU1") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  err=Trim(err)
  //alert("err="+err)
  if ( err !== "" && err !== "<PUSTO>")
  { 
    MsgI(err)
  }
  else
  {
   MsgI("DONE")
  }
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
  Sleep(2)
  parent.hd.Back()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4SNOU1",0) J ^W4SNOU1(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>


 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































