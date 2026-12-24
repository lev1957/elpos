<html>
<!-- -------------------- w4zbig.jsp ---------------- -->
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

function Back()
{
 BackHref("HRFZ")
}

function Print()
{
 var divexc=GetId("excel")
 if ( divexc !== null && divexc !== undefined )
 {
   divexc.innerHTML=""
 }

 var divbut=GetId("divbut")
 if ( divbut !== null && divbut !== undefined )
 {
   divbut.innerHTML=""
 }

 ChangeFontSize(-1)

 self.print()

 <m:if expr='($G(%ARG("DOCH"))="Z")=0'>
 setTimeout(function(){Back()},PRINTDELAY)
 </m:if>
}

function Send2Shva()
{
 self.location.replace("w4crtrn.jsp?JB="+GetJB()+"&FIRST=1")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("DOCH"))="Z"'>
 Print()

  <m:if expr='$G(@$$^W4PRM@("CIBUS"))'>
   var prm="w4clsd.SgZ-CIBUS"
   var a=<m:serverExec expr='D ^WCIN D SETUP^WCSETUP W 1' varName='PRM' varValue='prm' />
  </m:if>

  <m:if expr='$G(@$$^W4PRM@("Z2SHVA"))'>
   MsgI("SENDING2SHVADOING")
   Sleep(2)
   var to=GoHome4()
   PutHrf("HRFS",to)
   Send2Shva()
   return
  </m:if>

 setTimeout(function(){Back()},PRINTDELAY)

 return
 </m:if>


}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
   <%@ include file="w4myhd.jsp" %>
  </m:if>

  <m:exec expr='D ^W4ZBIG' />

  <div id="divbut" dir="<m:out expr='$$^%W1DIR' />"> 
   <input type="button" value='<m:out expr='$$^%W1DICT("PRINT")' />' onClick='Print()'  />
   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
   <input type="button" value='<m:out expr='$$^%W1DICT("BACK")' />' onClick='Back()' style='color:red' />
  </div> 
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































