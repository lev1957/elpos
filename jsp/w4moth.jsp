<html>
<!-- ----------- w4moth.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4MOTH" D ^W3CSS,^W4CSS' />

<m:if expr='$G(%ARG("FIRST"))=1' >
 <m:exec expr='S EEFROM="W4MOTH" D CLEAR^W4SCASK D PUT^%W1PRM("VP","DISCOTH"),PUT^%W1PRM("MOTH",1) K @$$^W4MAIN("TMPOTH")' />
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
 var prm="w4discount.Sbm;"+vl
 //alert("prm="+prm)
 var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) S:A="" A=" " W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a.substr(0,2) == '0;')
  { MsgEr(a); GetId("rkvid").value="";return }

 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"&VZ=")
 to=to+"&VZ=ASK&NP=2"
 self.location.replace(to)
}

function ClickMenu(vl,cdnm)
{
  var prm="w4discount.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W:$E(A,1,2)="0;" A Q:$E(A,1,2)="0;"  W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a.substr(0,2) == '0;') { MsgEr(a); return }

  if ( a=='END' ) { ShowOrd(vl,cdnm) ; return }
  
  ShowPage()
}

function PutDisc()
{
   var prm="w4discount.PutDisc"
   //alert("PutDisc.prm="+prm)
   var a=<m:serverExec expr='D PUTDISC^W4MOTH W 1' varName='PRM' varValue='prm' />

}

function KillBack()
{
 var prm="w4moth.KillBack"
 var a=<m:serverExec expr='D KILL^%W1PRM("MOTH") K @$$^W4MAIN("TMPOTH") W 1' varName='PRM' varValue='prm' />
}

function Cnc()
{
 var prm="w4moth.Cnc"
 var a=<m:serverExec expr='W $$CNC^W4SCASK' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("Cnc.a="+a)

 if ( a == 'BEG' )
 {
  Back()
  return
 }

 ShowPage('&STEP=1')
}

function ShowPage(dop)
{
 if ( typeof dop == 'undefined' ) dop = ""
 //alert("ShowPage")
 self.location.replace('w4moth.jsp?JB='+GetJB()+'&VZ=ASK'+dop)
}

function FreeText()
{
 var to="w4abc.jsp?JB="+GetJB()+"&TXT=~~<CAUSEDISC&SHID=<m:out expr='$$VP^W4SCASK' />&FIRST=1"
 //alert("FreeText.to="+to)
 self.location.replace(to)
}

function ShowOrd() 
{
 var pord=parent.ord
 if (pord==null || pord== undefined) pord=parent.parent.ord
 if ( pord !== null && pord !== undefined ) pord.location.reload()
 var to="w4moth.jsp?JB="+GetJB()+"&STEP=2"
 self.location.replace(to)
}

function Submit()
{
  PutDisc()
  Back()
}

function Back()
{
 KillBack()
 var to="w4menu.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />"
 parent.location.replace(to)
}

function OnLoad()
{
 //alert("Load")
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >

<m:if expr='$G(%ARG("STEP"))=1'> 
 <m:exec expr='D ^W4SCASK' />
</m:if>

<m:if expr='$G(%ARG("STEP"))=2'>
 <m:exec expr='D ^W4MOTH' />
</m:if>

</m:session>
</body>
</html>



