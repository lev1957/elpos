<html>
<!-- -------------------- w4mhspk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MHSPK")' />
</m:if>

<m:exec expr='S EEFROM="W4SPKMH" D ^%W1ARG,^W3CSS' /> 

<style>
 table { font-size:<m:out expr='$S($$1024^W4WDSCR:9,1:11)' />pt }
</style>

<script>

<%@ include file="w1procg.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function ShowPriceList(spk,dat,par)
{
 <m:if expr='+$G(%ARG("FULL"))=0'>
  parent.ShowPriceList(spk,dat,par)
  return
 </m:if>

 var to="w4spkmharh.jsp?JB="+GetJB()+"&SPK="+spk+"&DAT="+dat+"&PRT="+par+"&FIRST=1"

 CallIfr(to,"ifr",self,10,"90%","90%","5%")
}

function SetMhSpA(spk)
{
 var mh=GetVl("mhsp"+spk)
 var disc=GetVl("disc"+spk)
 GetId("mhspa"+spk).innerHTML=Format(mh*(100-disc)*0.01,2)
}

function ChangeSupplPrice(spk,prt)
{
 SetMhSpA(spk)
 var mh=GetVl("mhsp"+spk)
 var prm="w4mhspk.ChangeSupplPrice;"+spk+";"+prt+";"+mh
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETSPPRC^W4MHSPKU(PRM) W 1' varName='PRM' varValue='prm' />
}

function ChangeSupplDiscount(spk,prt)
{
 SetMhSpA(spk)
 var disc=GetVl("disc"+spk)
 var prm="w4mhspk.ChangeSupplDiscount;"+spk+";"+prt+";"+disc
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETSPDISC^W4MHSPKU(PRM) W 1' varName='PRM' varValue='prm' />
}

function Print()
{
 GetId("print").style.visibility="hidden"
 GetId("back").style.visibility="hidden"
 ;
 self.print()
}

function OnLoad()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  style="background-color:white"
 </m:if>
}

function Back()
{
 parent.ifrHide('MUST')
}

</script>
</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4MHSPK' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































