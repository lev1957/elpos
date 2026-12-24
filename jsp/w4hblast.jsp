
<html>
<!-- ----------- w4hblast.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4HBLAST' />
</m:if>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>


function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4hblast.Sbm;"+ClrRkv(rkv)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 //alert("a="+a)

 if ( a =='END')
 {
  var prm="w4hblast.Sbm;HBLAST;<m:out expr='$G(%ARG("VZ"))' />"
  //alert("prm="+prm)
  var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N RES S RES=$$PCHB^W4HBLAST(PRM) S:RES="" RES="<PUSTO>" W RES' varName='PRM' varValue='prm' />
  if ( res !=="1" )
  {
    MsgI(res)
    return
  }

  if ( res == '1' ) 
  { 
    MsgI("DONE")
    return
  }

  return
 }

 if ( a =='1')
 {
  ShowPage()
  return
 }

 if ( a == '0;FINDCUST' )
 {
  FindCust("rkvid","rkvid",1)
  return
 }

 if ( ParseTxt(a,";",1,1) == "0" )
 {  
   var ermsg=ParseTxt(a,";",2,2)
   MsgI(ermsg)
 }
}

function ShowPage()
{
  self.location.replace("w4hblast.jsp?JB="+GetJB()+"&VZ=ASK")
}

function Cnc()
{
  var prm="w4hblast.Cnc;"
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
     parent.ifrHide('MUST','ifr')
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

<body onLoad='OnLoad()' onUnload="OnUnload()" onMouseDown="MsgIfrClose(self,'ifr')" >
<m:exec expr='D ^W4HBLAST' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>





