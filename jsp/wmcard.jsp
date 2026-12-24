<html>
<!-- ----------- wmcard.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("WMCARD")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^WMCARD' />

<style>
 .digit {
  font-size:14pt;
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="wmproc.jsp" %>
<%@ include file="w4digit.jsp" %>

var FirstPress=true
var date=new Date()

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }

 if ( FirstPress )
 {
   FirstPress=false
   var Sec=date.getSeconds()
   setCookie("WMSTART"+GetJB(),Sec,1)
 }
}

function Sbm()
{
 var vl=GetVl("card")
 var Start=getCookie("WMSTART"+GetJB())
 if ( Start == null || Start == undefined ) Start=""
 var pincd=GetVl("pincd")
 if ( pincd == "" ) pincd="0"
 var prm="wmcard.Sbm;"+vl+";"+pincd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^WMCARD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a !== '0' )
 { 
   WmMsg(a,"card!")
   return
 } 

 WmShowRes()

}

function ShowPage()
{
 var hrf=HrefWithoutFirst()
 self.location.replace(hrf)
}

function Back()
{
 //alert("BACK")
 <m:if expr='$$^WMPARAM("ORD")' >
  BackHref("HRFHZ",parent)
  return
 </m:if>
 
}

function OnLoad()
{
 <m:if expr='$$^WMPARAM("CUSTNEW")' >
  GetId("card").value=""
 </m:if>

 GetId("card").focus()
 GetId("card").select()
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^WMCARD' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






