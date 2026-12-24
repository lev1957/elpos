<html>
<!-- ----------- w4delpaym.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DELPAYM" D ^W4CSS' />

<m:if expr='$G(%ARG("FIRST"))' >
  <m:exec expr='D CLEAR^W4SCASK D PUT^%W1PRM("VP","DELPAYM")' />
</m:if>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  parent.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 }

function MsgEr(a)
{
  var msger=ParseTxt(a,";",2,2)
  MsgI(msger)
  return
}

function Sbm()
{
 var vl=GetVl("rkvid")
 var prm="w4delpaym.Sbm;"+vl
 //alert("prm="+prm)
 var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) S:A="" A=" " W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a.substr(0,2) == '0;') { MsgEr(a); GetId("rkvid").value="";return }

 parent.MsgOK()
 parent.ifrHide("MUST")

}

function ClickMenu(vl,cdnm)
{
  var prm="w4delpaym.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W:$E(A,1,2)="0;" A Q:$E(A,1,2)="0;"  W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a.substr(0,2) == '0;') { MsgEr(a); return }

  if ( a=='END' ) { parent.PswOk() ; return }
  
  ShowPage()
}

function Cnc()
{
 var prm="w4discount.Cnc"
 var a=<m:serverExec expr='W $$CNC^W4SCASK' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)

 if ( a == 'BEG' )
 {
  var prm="w4delpaym.Cnc"

  var vp=<m:serverExec expr='W $$GETP^%W1PRM("VP")' varName='PRM' varValue='prm' />

  parent.ifrHide("MUST")
  return
 }

 ShowPage()
}

function ShowPage()
{
 //alert("ShowPage")
 self.location.replace('w4delpaym.jsp?JB='+GetJB()+'&VZ=ASK')
}

function FreeText()
{
 var to="w4abc.jsp?JB="+GetJB()+"&TXT=~~<CAUSEDELPAYM&SHID=<m:out expr='$$VP^W4SCASK' />&FIRST=1"
 //alert("FreeText.to="+to)
 parent.location.replace(to)
}

function OnLoad()
{
 //alert("w4delpaym.Load")
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



