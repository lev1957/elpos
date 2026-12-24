<html>
<!-- ----------- w4mzvm.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=1.0, maximum-scale=1.0">

<m:exec expr='D ^W3CSS,^W4CSS'  />

<style>
 td {
      font-size:<m:out expr='$$^W3FSZ(14)' />
    }
</style>

<script>
<%@ include file="w1proc.jsp" %>

function ReView(Id,Prm)
{
  var vl=GetVl(Id)
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&"+Prm)
  hrf=hrf+"&"+Prm+"="+vl
  //alert("Id="+Id+"  hrf="+hrf)

  if ( hrf.indexOf("&PRMSL=0") > -1 && hrf.indexOf("&PRMSD=0")>-1 )
  {
   hrf=HrefWithoutPrmS(hrf,"&PRMSL")
   hrf=HrefWithoutPrmS(hrf,"&PRMSD")
   if ( Id == "prmsl" ) { hrf=hrf+"&PRMSL=0&PRMSD=1" }
   else if ( Id == "prmsd" ) { hrf=hrf+"&PRMSL=1&PRMSD=0" }
   else { hrf=hrf+"&PRMSL=1&PRMSD=1" }
  }

  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ShowRestReports(addr)
{
  var to="w4telm.jsp?JB="+GetJB()+"&NET=<m:out expr='$G(%ARG("NET"))' />&BACK=2"
  to=addr+to 

  <m:if expr='$G(%ARG("NET"))=2'>
   //alert("to="+to)
   CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
   return
  </m:if>

  to=to+"&OPNWND=1"
  //alert("to="+to)
  OpenWindow(to)
}

function Back()
{
  BackHref("HRFBACK")
}

function OnLoad()
{
  window.addEventListener("message", function(event) {
    var rcvMsg = event.data;
    //alert("w4mzvm.rcvMsg="+rcvMsg)
    if ( rcvMsg == 'CloseTelMenu' )
    {
      ifrHide("MUST","ifr")
    }
  });

  var hrf=self.location.href
  if ( hrf.indexOf("&PRMSD=") == -1 && hrf.indexOf("&PRMSL") ==-1 )
  {
   hrf=hrf+"&PRMSD=1&PRMSL=1"
   self.location.replace(hrf)
  }
}
</script>

<body onLoad="OnLoad()" oncontextmenu="return false;" >
 <m:exec expr='D ^W4MZVM($G(%ARG("MSDR")),$G(%ARG("MSD")),$G(%ARG("DAT")))' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>

</m:session>
</html>







