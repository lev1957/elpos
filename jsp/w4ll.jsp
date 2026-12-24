
<html>
<!-- ----------- w4ll.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4LL' />
</m:if>

<m:exec expr='S EEFROM="W4LL" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4virtkb.jsp" %>

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function ClickMenu(vl,cdnm)
{
  var prm="w4ll.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  
  ShowPage()
}

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4ll.Sbm;"+ClrRkv(rkv)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4LL(PRM)' varName='PRM' varValue='prm' />
 //alert("Sbm.a="+a)
 a=Trim(a) 
 if ( a !=='1')
 {
  MsgI(a)
  return
 }

 <m:if expr='$$QUESMS^W4PRM&($$GETP^%W1PRM("NP")=2)' >
  var prm="w4ll.Sbm"
  var a=<m:serverExec expr='D PUT^%W1PRM("NP",3) W 1' varName='PRM' varValue='prm' />
  ShowPage()
  return
 </m:if>

 a=SaveOrder()
 if (a<1)
  {
   MsgI("ORDERSAVEERROR")
   Sleep(2)
   return
  }

 var vt=getCookie("vt"+GetJB())
 if ( vt !== null && vt !== undefined )
 {
   if ( vt !=="" ) PayInit(vt)
 } 

 MsgIfrClose(parent,"ifrmsg")

 var to=getCookie("to"+GetJB())
 //alert("to="+to)

 if ( to == undefined || to == null ) return
 if ( to == "" ) return

 if ( to.indexOf("w4ordvw.jsp") > -1 && to.indexOf("&ORD=")<0 )
 { to=to+"&ORD="+a }

 parent.parent.location.replace(to)
}

function WriteLL()
{
 var prm="w4ll.WriteLL"
 var a=<m:serverExec expr='W $$W^W4LL' varName='PRM' varValue='prm' />
}

function ShowPage()
{
  self.location.replace("w4ll.jsp?JB="+GetJB()+"&VP=LL&VZ=ASK")
}

function Cnc()
{
  var prm="w4ll.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage()
     return 
   }
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>

<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4SCASK' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>



