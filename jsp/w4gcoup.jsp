
<html>
<!-- ----------- w4gcoup.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4GCOUP' />
</m:if>

<m:exec expr='S EEFROM="W4GCOUP" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
}

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4gcoup.Sbm;"+ClrRkv(rkv)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 //alert("a="+a)

 if ( a =='END')
 {
   var prm="w4gcoup.Sbm;<m:out expr='$$VP^W4GCOUP' />;<m:out expr='$G(%ARG("VZ"))' />"
  //alert("prm="+prm)
   
  <m:if expr='(+$$GCOUPIT^W4PRM=0)'>
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^W4CARDVW(PRM) W 1' varName='PRM' varValue='prm' />
  </m:if>

  <m:if expr='$$GCOUPIT^W4PRM'>
    var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
    <m:if expr='$$GETP^%W1PRM("TLDFLT")'>
     to="w4pay.jsp?JB="+GetJB()+"&FAST=1&VT=7&VZ=SUM&FIRST=1"
    </m:if>
    //setCookie("FASTCIB"+GetJB(),"1",1)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TLMTNPRT^W4OPT(PRM)' varName='PRM' varValue='prm' />
  </m:if>

   a=Trim(a)
   //alert("a="+a)
   if ( a !== '1' )
   {
     MsgI(a)
     return
   }

   parent.location.replace(to)
   return
 }

 if ( a == '0;FINDCUST' )
 {
  FindCust("rkvid","rkvid",1)
  return
 }

 if ( a =='1')
 {
  ShowPage()
  return
 }

 MsgI(a)
}

function WriteGCoup()
{
 var prm="w4gcoup.WriteGCoup"
 var a=<m:serverExec expr='W $$W^W4GCOUP' varName='PRM' varValue='prm' />
}

function ShowPage()
{
  self.location.replace("w4gcoup.jsp?JB="+GetJB()+"&VZ=PAY&W4OPT=<m:out expr='$$GETP^%W1PRM("W4OPT")'/>")
}

function Cnc()
{
  var prm="w4gcoup.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage()
     return 
   }

  if (a == 'BEG') 
   {
     var a=<m:serverExec expr='D KILL^%W1PRM("W4OPT"),KILL^%W1PRM("TLDFLT") W 1' varName='PRM' varValue='prm' />
     MsgIfrClose(parent,"ifrmsg")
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

<body onLoad='OnLoad()' onUnload="OnUnload()" onKeyPress="OnKeyPress(event)" >
<m:exec expr='D START^W4GCOUP' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>




