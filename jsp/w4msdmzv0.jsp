<html>
<!-- ----------- w4msdmzv.jsp ------------- -->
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

  if ( hrf.indexOf("&CLOSE=0") > -1 && hrf.indexOf("&OPEN=0")>-1 )
  {
   hrf=HrefWithoutPrmS(hrf,"&CLOSE")
   hrf=HrefWithoutPrmS(hrf,"&OPEN")
   if ( Id == "closed" ) { hrf=hrf+"&CLOSE=0&OPEN=1" }
   else if ( Id == "open" ) { hrf=hrf+"&CLOSE=1&OPEN=0" }
   else { hrf=hrf+"&CLOSE=1&OPEN=1" }
  }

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
  var to=addr+"w4telm.jsp?JB="+GetJB()+"&OPNWND=1&BACK=2"
  OpenWindow(to)
}

function ShowMsd(msd,dat)
{
  setCookie("CURMSD"+GetJB(),msd,1) 
  var hrf=self.location.href
  PutHrf("HRFBACK",hrf)
  var to
  <m:if expr='+$G(%ARG("DRC"))=0'>
   to="w4mzvm.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+msd+"&DAT="+dat
  </m:if>
  <m:if expr='+$G(%ARG("DRC"))'>
   var prm="w4msdmzv.ShowMsd;"+msd
   var addr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S ADDR=$$SITE^W3R(PRM) D PUT^%W1PRM("DRCMZV",1) S:($E(ADDR,$L(ADDR))="/")=0 ADDR=ADDR_"/" W ADDR' varName='PRM' varValue='prm' />
   addr=Trim(addr)
   if ( addr.length > 5 )
   {
    ShowRestReports(addr)
   }
   return
  </m:if>
  self.location.replace(to)
}

function Back()
{
  BackHref("TELBACK")
}

function Reload()
{
  self.location.reload()
}

function Graph(dat)
{
  var to="w4msdgrp.jsp?JB="+GetJB()+"&DAT="+dat
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
}

function OnLoad()
{
  var hrf=self.location.href
  if ( hrf.indexOf("&CLOSE=") == -1 && hrf.indexOf("&OPEN") ==-1 && hrf.indexOf("&PRMSL") == -1 && hrf.indexOf("&PRMSD") == -1 )
  {
   hrf=hrf+"&JB="+GetJB()+"&CLOSE=1&OPEN=1&PRMSD=1&PRMSL=1"
   self.location.replace(hrf)
   return
  }

  var curmsd=getCookie("CURMSD"+GetJB())
  if ( curmsd !== null && curmsd !== undefined )
  {
    var el=GetId("tr"+curmsd)
    if ( el !== null && el !== undefined )
    {
      el.style.backgroundColor="yellow"
      el.style.color="black"
    }
  }

  setTimeout("Reload()",60000)
}
</script>

<body onLoad="OnLoad()" >
 <m:exec expr='D ^W4MSDMZV' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>



