<html>
<!-- -------------------- wbbelong.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 .digit {
  font-size:14pt
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wbproc.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev,sh)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Submit(sh) ; return }
}

function Submit(n)
{
 var vl=GetVl("card")
 if ( vl == "" )
 {
   MsgFoc("card","CARDNUMBERMUSTBEFILLED")
   return
 }

 var prm="wbbelong.Submit;"+n+";"+vl
 //alert("wbbelong.Submit.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$BELONG^WBBELONG(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("wbbelong,Submit.a="+a)
 if ( a !== '1' )  
 {
   WbMsg(a,"card!")
   setCookie("ABCSEL"+GetJB(),1,1)
   return
 } 

 var to="wbshow.jsp?JB="+GetJB()+"&FIRST=1" 
 to=to+"&NOBACK=1&HD=INITCARD"
 //alert("wbbelong.Submit,to="+to)
 self.location.replace(to)

} 

function Back()
{
 BackHref("WBSHOWLS")
}

function OnLoad()
{
  GetId("card").focus()
  GetId("card").select()
  setCookie("ABCSEL"+GetJB(),1,1)
}
</script>

</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D ^WBBELONG($G(%ARG("INDEX")))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































