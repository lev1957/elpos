<html>
<!-- -------------------- w4dhnhrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKPCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DHNH")' />
</m:if>
<m:exec expr='D INIT^W4DHNH' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

function ShowBits(aftp)
{
 var href=self.location.href
 href=HrefWithoutPrmS(href,"&AFTP")
 self.location.replace(href+"&AFTP="+aftp)
}

function ShowConc()
{
 var href=self.location.href
 href=HrefWithoutPrmS(href,"&SIK")
 self.location.replace(href+"&SIK=1")
}

function ShowDet()
{
 var href=self.location.href
 href=HrefWithoutPrmS(href,"&SIK")
 self.location.replace(href+"&SIK=0")
}

function Sort(sort)
{
 var href=HrefWithoutFirst(self,"&SORT=")
 var to=href+"&SORT="+sort
 self.location.replace(to)
}

function ShowOrd(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&COMPRADD=0&COMPRDEL=0&VIEW=1&FIRST=1"
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function PrintCSR()
{
 var prm="w4dhnh.PrintCSR"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINTCSR^W4DHNH W 1' varName='PRM' varValue='prm' />
 MsgA("REPORTSENDED2PRINTER")
}

function Back()
{
 parent.location.replace("w4dhnh.jsp?JB="+GetJB()+"&REP=<m:out expr='$G(%ARG("REP"))' />")
}

function OnLoad()
{
 GetId("mrq").style.visibility="hidden"
 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" >

 <div align="center">
  <marquee id="mrq" direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <span style="color:green;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITREPORTCREATING")' /></span> 
  </marquee>
<m:exec expr='D ^%W1HD($$REPNAME^W4DHNH($G(%ARG("REP"))))' />
 </div>

 <m:exec expr='D ^W4DHNH($G(%ARG("REP")))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































