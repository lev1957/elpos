<html>
<!-- -------------------- w4sndoutrep.jsp ---------------- -->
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
  CompReport("W4SNDOUT")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
   var prm="w4sndoutrep.OnLoad"
   var err=<m:serverExec expr='S A=$$GETP^%W1PRM("SNDOUTERR") D KILL^%W1PRM("W4SNDOUT") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   err=Trim(err)
   //alert("err="+err)
   if ( err !== "" && err !== "<PUSTO>")
   { 
     MsgI(err)
   }
   else
   {
    <m:if expr='($G(%ARG("REP"))=1)=0'>
     MsgI("DONE")
    </m:if>
    //alert("MEDAT=<m:out expr='$G(%ARG("MEDAT"))' /> ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />")
   }
   parent.hd.location.replace("w4repback.jsp?JB="+GetJB())

   <m:if expr='($G(%ARG("REP"))=1)=0'>
   Sleep(2)
   parent.hd.Back()
   </m:if>

 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4SNDOUT",0) J ^W4SNDOUT(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("REP")))' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("REP"))&$G(%ARG("SHOW"))=1' >
   <m:exec expr='D ^%W1PC1' />
 </m:if>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































