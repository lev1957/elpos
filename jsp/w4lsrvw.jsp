<html>
<!-- -------------------- w4lsrvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide=0;
var colst=10


function Back()
{
  //alert("Back")
  var prm='w4lsrvcr.Back';
  if ( BackHref("HRFSRV") ) return;

  self.location.replace("w4lhb.jsp?JB="+GetJB()+"&SRVC=1");
  return;
} 

function Nom()
{
 return "<m:out expr='$G(%ARG("NOM"))' />"
}

function Hb(txt)
{
 return ClWeb(U2L(txt))
}

function Print(Nom)
{
 var prm="w4lsrvw.Print"
 var a=<m:serverExec expr='D KILL^%W1PRM("MKRYD") W 1' varName='PRM' varValue='prm' />
 var to="w4lsrvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&PRINT=1"
 self.location.replace(to)
}

function Edit(Nom)
{
 var to="w4lsrvcr.jsp?JB="+GetJB()+"&NOM="+Nom
 self.location.replace(to)
}

function Delete(Nom)
{
 var sure=confirm(Txt4Msg("AREYOUSURE"))
 if (!sure) return;

 var prm="w4lsrvcr.Delete;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4LSRVCR(PRM)' varName='PRM' varValue='prm' />
 if ( isNaN(a) )
  {
   MsgA(a); return;
  }
  
  MsgA("DELETINGSERVICECARD",a)
  //alert(2)
  Back()
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()

  setTimeout(function(){Back()},PRINTDELAY)
  return 
 </m:if>

 FocSelID("custcd")
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <m:exec expr='D ^W4LSRVW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































