
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<!-- --------------- W5MSD.JSP ----------- -->

<title>Restaurants list</title>

<m:exec expr='I $$GET^%W1PRM("SIMUL") S %ARG("SIMUL")=$$GET^%W1PRM("SIMUL")' />
<m:exec expr='I $$GET^%W1PRM("ONEMSD") S %ARG("ONEMSD")=$$GET^%W1PRM("ONEMSD")' />
<m:exec expr='I $$GET^%W1PRM("HRFOP")["http" S %ARG("HRFOP")=$$GET^%W1PRM("HRFOP")' />

<m:if expr='$G(%ARG("NEW"))!$G(%ARG("NEWPAGE"))'>
 <m:exec expr='K JB,%ARG("JB")' />
</m:if>

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W5MSD")' />
</m:if>

<head>
<m:exec expr='D INIT^W5MSD S W3CSS("NOBODY")="" D ^W3CSS S %ARG("OPEN")=""' />

<style>

 body {
   <m:if expr='$$^W4SMALL' >
    <m:if expr='+$$^W4SIMUL' >
       background-image:url("w3restbg1.jpg")
    </m:if>
    <m:if expr='+$$^W4SIMUL=0' >
       background-colorimage:<m:out expr='$$BGBDSMALL^W3CSM(1)' />
    </m:if>
   </m:if>

   <m:if expr='+$$^W4SMALL=0' >
    <m:exec expr='D ^W4BGBODY D KILL^%W1PRM("NMB"),KILL^%W1PRM("HZM")' />
    <m:out expr='$$BG^W4BGBODY' />
   </m:if>
 }

.tdmsd1 {
    <m:if expr='$$^%W1DIR="LTR"' >
     padding-left:<m:out expr='$$KF^W3CSM(21)' />px
    </m:if>

    <m:if expr='$$^%W1DIR="RTL"' >
     padding-right:<m:out expr='$$KF^W3CSM(21)' />px
    </m:if>
   }

   <m:exec expr='D ^W3CSM' />
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3dlvbut.jsp" %>

var winent=null ;

function CallCenter()
{
 <m:if expr='$G(%ARG("CALLCENTER"))!$$CALLCENTER^W4PRM' >
  return true
 </m:if> 
 
 return false
}

function ToSmallMenu(msd,color)
{ 
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&SRCH")
  hrf=HrefWithoutPrmS(hrf,"&OPEN")

  PutHrf("HRFBR",hrf)
  setCookie("LBMSD",msd,1)
  if (typeof(color)=='undefined') color="";

  if ( CallCenter() )
  {
   var prm="w5msd.ToSmallMenu;"+msd
   var addr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$ADDR^W5MSD(PRM) S:A?.P A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   addr=Trim(addr)
   <m:if expr='+$$^W4MM=0'> 
    if ( addr=="<PUSTO>" )
    { 
     MsgI("IPADDRESSISWRONG")
     return
    }

    if ( addr.indexOf("http") < 0 ) addr="http://"+addr
    if ( addr.indexOf("mumps-examples") < 0 ) addr=addr+"/mumps-examples/jsp/"
    if ( addr.substr(addr.length-1,1) !== '/' ) addr=addr+"/"
   //alert("addr="+addr)

    <m:if expr='$G(%ARG("BO1"))'>
     addr=addr+"w4bo.jsp?JB="+GetJB()+"BO1=1&MSD=1&FIRST=1"

     OpenWindow(addr)
     return
    </m:if>

   </m:if>

   <m:if expr='$$^W4MM'> 
    addr=""
   </m:if>

   //addr=addr+"w3orddet.jsp?"
   addr=addr+"w3ccord.jsp?"
   addr=addr+"MSDFROM="+msd+"&MSDTO=1&MKBL=<m:out expr='$G(%ARG("MKBL"))' />"
   addr=addr+"&W4LKH=1&FIRST=1" 
   //alert("addr="+addr)
   OpenWindow(addr)
   return
  }

  var to="http://"+MainPage()+"w5hztfr.jsp?JB="+GetJB()
  to=to+"&MSD="+msd+"&COLOR="+color

  self.location.replace(to)
}

function ShowSearchPage()
{
 PutHrf("HRFB5",HrefWithoutFirst(self))

 var to="w5msdsrc.jsp"
 to=to+"?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"

 self.location.replace(to)
}

function ShowAllRest()
{
 var to="w5msd.jsp"
 to=to+"?JB="+GetJB()+"&SRCH=0"

 self.location.replace(to)
}

function Back()
{
  Close()
}

function Close()
{
 BackHref("HRFOP")
}
</script>
</head>

<body onLoad="UpdateTime()" >

<m:if expr='$$ONEMSD^W5MSD'>
 <script>
  ToSmallMenu("<m:out expr='$$MSD^W5MSD' />","RW")
 </script>
</m:if>

<m:if expr='+$$ONEMSD^W5MSD=0' >
 <m:exec expr='D ^W3MSD(+$G(%ARG("MSDR")))' />
</m:if>

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</html>


































