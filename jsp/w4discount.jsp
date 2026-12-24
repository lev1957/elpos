<html>
<!-- ----------- w4discount.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DISCOUNT" D ^W4CSS' />

<m:if expr='$G(%ARG("FIRST"))' >
 <m:if expr='+$G(%ARG("ITEM"))=0' >
  <m:if expr='+$G(%ARG("DISCNIS"))=0' >
   <m:exec expr='S EEFROM="W4DISCOUNT" D CLEAR^W4SCASK D PUT^%W1PRM("VP","DISCOUNT")' />
  </m:if>
  <m:if expr='+$G(%ARG("DISCNIS"))' >
   <m:exec expr='S EEFROM="W4DISCOUNT" D CLEAR^W4SCASK D PUT^%W1PRM("VP","DISCNIS")' />
  </m:if>
 </m:if>
 <m:if expr='+$G(%ARG("ITEM"))' >
  <m:exec expr='S EEFROM="W4DISCOUNT" D CLEAR^W4SCASK D PUT^%W1PRM("VP","DISCIT")' />
 </m:if>
</m:if>

<style>
 <%@ include file="w1scroll.jsp" %>
</style>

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
 if ( a.substr(0,2) == '0;') { MsgEr(a); GetId("rkvid").value="";return }
 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"&VZ=")
 to=to+"&VZ=ASK&NP=3"
 self.location.replace(to)
}

function ClickMenu(vl,cdnm)
{
  var prm="w4discount.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W:$E(A,1,2)="0;" A Q:$E(A,1,2)="0;"  W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("a="+a)
  if ( a.substr(0,2) == '0;') { MsgEr(a); return }

  if ( a=='END' ) { PutDisc(vl,cdnm) ; return }
  
  ShowPage()
}

function PutDisc(vl,cdnm)
{
   var prm="w4discount.PutDisc;"+vl+"::"+cdnm
   //alert("PutDisc.prm="+prm)
   var a=<m:serverExec expr='W $$PUTDSC^W4SCASK' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("PutDsc.a="+a)
   if ( a !== '1' )
   {
     MsgI(a)
     Sleep(2)
   }

   var ordvw=getCookie("ORDVW"+GetJB())
  
   if ( ordvw !== null && ordvw !== undefined )
   {
     setCookie("ORDVW"+GetJB(),"",0)
     if ( ordvw == 1 )
     {
      parent.parent.bot.location.reload()
      parent.ifrHide("MUST")
      return
     } 
   }

   var ppbot=parent.parent.bot
   //alert("ppbot="+ppbot) 
   if ( ppbot !== null && ppbot !== undefined )
   {
    var phrf=parent.location.href
    if ( phrf.indexOf("&SOPT=POP3")> -1 )
    {
      var hrf=parent.parent.location.href
      hrf=HrefWithoutPrmS(hrf,"&SOPT")
      parent.parent.location.replace(hrf)
      return
    } 

    ppbot.Back2Menu('POP')
   }

   var pord=parent.parent.ord
   if ( pord == null || pord == undefined ) pord=parent.parent.parent.ord
   if ( pord !== null && pord !== undefined )
   {
    pord.location.replace(pord.location.href)
   }

   parent.ifrHide("MUST")
}

function Cnc()
{
 var prm="w4discount.Cnc"
 var a=<m:serverExec expr='W $$CNC^W4SCASK' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)

 if ( a == 'BEG' )
 {
  var prm="w4discount.Cnc"

  var vp=<m:serverExec expr='W $$GETP^%W1PRM("VP")' varName='PRM' varValue='prm' />
  //alert("vp="+vp)
  if ( vp == 'DISCIT')
  {
   var ppbot=parent.parent.bot
   if ( ppbot !== null && ppbot !== undefined )
   {
    ppbot.Back2Menu('POP')
   }

    return
  }

  parent.ifrHide("MUST")
  return
 }

 ShowPage()
}

function PageDown()
{
 var prm="w4discount.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4discount.PgUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

  ShowPage()
 }

function ShowPage()
{
 var to='w4discount.jsp?JB='+GetJB()+'&VZ=ASK'
 //alert("ShowPage.to="+to )
 self.location.replace(to)
}

function FreeText()
{
 var to="w4abc.jsp?JB="+GetJB()+"&TXT=~~<CAUSEDISC&SHID=<m:out expr='$$VP^W4SCASK' />&FIRST=1"
 //alert("FreeText.to="+to)
 parent.location.replace(to)
}

function OnKeyPress(ev)
{
 var vl=ev.keyCode
 //alert("vl="+vl)
 if ( vl == null || vl == undefined || vl == 0 ) vl=ev.which
 if ( vl == null || vl == undefined ) return
 if ( EnterPressed(vl) ) Sbm()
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
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



