<html>
<!-- ----------- wbcard.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("WBCARD")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^WBCARD' />

<style>
 .digit {
  font-size:14pt;
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="wbproc.jsp" %>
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
 var prm="wbcard.Sbm;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$QCKID^WBCARD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a !== '1' )
 { 
   WbMsg(a,"card!")
   setCookie("ABCSEL"+GetJB(),1,1)
   return
 } 

 WbShowRes()

}

function ShowPage(club)
{
 var hrf=HrefWithoutFirst()
 hrf=HrefWithoutPrmS(hrf,"&CLUB")
 hrf=hrf+"&CLUB="+club
 self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$$^WBPARAM("ORD")' >
  BackHref("HRFHZ",parent)
  return
 </m:if>

}

function OnLoad()
{
 <m:if expr='$$MULTY^WBCLUB&($G(%ARG("CLUB"))="")' >
 WbClub()
 return
 </m:if>
 
 <m:if expr='$$^WBPARAM("CUSTNEW")' >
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
<m:exec expr='D ^WBCARD' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






