<html>
<!-- -------------------- w4bondop.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<%@ include file="w4boncss.jsp" %>
<%@ include file="w4cmbboxcss.jsp" %>

<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w4cmbboxjs.jsp" %>

function History()
{
  var hrf=self.location.href
  var hrf=HrefWithoutPrmS(hrf,"&HIST")
  hrf=hrf+"&HIST=1"
  self.location.replace(hrf) 
}

function Show4Waiter(ind)
{
 if ( typeof ind == 'undefined' ) ind=""
 var hrfbd=parent.location.href
 hrfbd=HrefWithoutPrmS(hrfbd,"&WAITER")
 var prm="Show4Waiter;waiter"
 var Waiter=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$CUR^W4BONDOP(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 Waiter=Trim(Waiter)

 if ( Waiter == "<PUSTO>" ) Waiter=""
 //alert("Waiter="+Waiter)
 if ( Waiter.substr(0,1) == "<" )
 {
   var er=Waiter.substr(1)
   MsgA( er )
   return
 }

 hrfbd=hrfbd+"&WAITER="+Waiter
 parent.location.replace(hrfbd)
 ClearCkDop()
}

function Show4Group(ind)
{
 if ( typeof ind == 'undefined' ) ind=""

 var prm="Show4Group;group"
 var Group=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$CUR^W4BONDOP(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 Group=Trim(Group)

 if ( Group == "<PUSTO>" ) Group=""

 if ( Group.substr(0,1) == "<" )
 {
   var er=Group.substr(1)
   MsgA( er )
   return
 }

 var hrfbd=parent.location.href
 hrfbd=HrefWithoutPrmS(hrfbd,"&GROUP")
 hrfbd=hrfbd+"&GROUP="+Group
 parent.location.replace(hrfbd)

ClearCkDop()
}

function CloseDop()
{
  ClearCkDop()
  parent.parent.vw.ifrHide('MUST','ifr')
  parent.document.getElementById("ifrdop").style.visibility="hidden"
}

function ClearCkDop()
{
 setCookie("IFRDOP"+GetJB(),"",0)
}

function ClickConc()
{
 parent.ItCnc()
 CloseDop()
}

function ClickReset()
{
 var prm="w4bondop.ClickReset"
 var a=<m:serverExec expr='D SETRESET^W4BONDOP W 1' varName='PRM' varValue='prm' />
 //self.location.reload()
 var hrfbd=parent.location.href
 hrfbd=HrefWithoutPrmS(hrfbd,"&WAITER")
 hrfbd=HrefWithoutPrmS(hrfbd,"&GROUP")

 var proc="parent.location.replace('"+hrfbd+"')"
 eval(proc)
 //alert("proc="+proc) 
 //setTimeout(proc,400)
}

function ShowBigOrd(ind,rd)
{
 setCookie("IFRDOP"+GetJB(),"2",1)
 var to="w4bonvw.jsp?JB="+GetJB()+"&IND="+ind+"&READY="+rd+"&BIG=1"
 CallIfr(to,"ifr",parent.parent.vw,10,"40%","90%","35%","5%")
}

</script>
</head>

<body
 onMouseUp="mouseDown=0"
>
 <m:exec expr='D ^W4BONDOP' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































