<html>
<!-- ----------- wlmcard.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("LKMCARD")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^WLMCARD' />

<style>
 .digit {
  font-size:14pt;
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="wlmproc.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function Sbm()
{
 var vl=GetVl("card")
 var prm="wlmcard.Sbm;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$QCKID^WLMCARD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a !== '1' )
 { 
   LkmMsg(a,"card!")
   setCookie("ABCSEL"+GetJB(),1,1)
   return
 } 

 LKMFunc("STAT")

}

function ShowPage(club)
{
 var hrf=HrefWithoutFirst()
 hrf=HrefWithoutPrmS(hrf,"&CLUB")
 hrf=hrf+"&CLUB="+club
 self.location.replace(hrf)
}

function Create()
{
 var card=GetVl("card")
 if ( card == "" )
 {
   MsgA("FILLCUSTNUMBER")
   return
 }

 LKMCreate(card,1)
}

function Back()
{
 <m:if expr='$$^WLMPARAM("ORD")' >
  BackHref("HRFHZ",parent)
  return
 </m:if>

  BackHref("HRFLM",parent)
}

function OnLoad()
{
 <m:if expr='$$^WLMPARAM="CUSTNEW"' >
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
<m:exec expr='D ^WLMCARD' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






