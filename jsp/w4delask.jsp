
<html>
<!-- ----------- w4delask.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D CLEAR^W4SCASK D PUT^%W1PRM("VP",$S($G(%ARG("PRMDEL"))=5:"ZIC",1:"DEL")),PUT^%W1PRM("PRMDEL",$G(%ARG("PRMDEL")))' />
</m:if>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<style>
 <%@ include file="w1scroll.jsp" %>
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4delord.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
{
  //alert("MsgI:Txt="+Txt)
  var pord=POrd()
  //alert("pord="+pord)
  if ( pord !== null && pord !== undefined )
  {
   //pord.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
   MsgIfr(pord,"ifrmsg",Txt,Prm,Style,wd,hg,left,top,kind)
  }
}

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function Sbm()
{
  var vl=GetVl("rkvid") 
  //alert("w4delask.Sbm.vl="+vl) 
  if ( vl == "" ) 
  {
    MsgI("CODEMUSTBEFILLED")
    return
  }
  var prm="w4delask.Sbm;"+vl
  var nm=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4NAME(PRM)' varName='PRM' varValue='prm' />
  nm=Trim(nm)
  //alert("w4delask.Sbm.nm="+nm)

  if ( nm == "" ) 
  {
    MsgI("CODENOTEXIST")
    GetId("rkvid").value=""
    return
  }

  <m:if expr='$G(%ARG("PRMDEL"))=5' >// -- zicuy
   var prm="w4delask.Sbm;"+GetVl("rkvid")
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4TMPANS("ZIC","WHOSUBMIT",PRM) D PUT^%W1PRM("NP",2) W 1' varName='PRM' varValue='prm' />
   a=Trim(a)
   ShowPage()
   return
  </m:if>

  var prm="w4delask.Sbm;"+GetVl("rkvid")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4TMPANS("DEL","WHOSUBMIT",PRM) D PUT^%W1PRM("NP",2) W 1' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("w4delask.Sbm.a="+a)

  ShowPage()
} 

function FreeText()
{
 var to="w4abc.jsp?JB="+GetJB()+"&TXT=~~<CAUSEDEL&SHID=<m:out expr='$$VP^W4SCASK' />&PRMDEL=<m:out expr='$G(%ARG("PRMDEL"))' />&FIRST=1&ABC=1"
 //alert("FreeText.to="+to)

 var wnd=self
 var hrf=parent.location.href
 if ( hrf.indexOf("w4ordvw.jsp")>-1 )
 {
  wnd=POrd()
  parent.fn.GetId("delask").style.visibility="hidden"
 }

 wnd.location.replace(to)
}

function ClickMenu(vl,cdnm)
{
  var prm="w4delask.ClickMenu;"+vl+"::"+cdnm+"::<m:out expr='+$G(%ARG("PRMDEL"))' />"
  //alert("w4delask.ClickMenu.prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("w4delask.ClickMenu.a="+a)
  if ( a=='END' )
   {
     <m:if expr='$G(%ARG("PRMDEL"))=5'>// -- zicuy
       var to="w4zichlk.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />"
       parent.location.replace(to)
       return
      </m:if>

      MsgI("WAIT4DELORD")
      //console.log("MsgWait4DelOrd")
      var prmdel='<m:out expr='+$G(%ARG("PRMDEL"))' />'
      setTimeout('DelOrderOrItems('+prmdel+')',200)
      return
   }
  ShowPage()
}

function PageDown()
{
 var prm="w4delask.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4delask.PgUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 ShowPage()
}

function Back(prm)
{
  //alert("Back") 
  if ( typeof prm== 'undefined' )
   {
     prm=''
   }

  var prm1
  if ( prm == 'HRFN' )
   {
     prm1="w4delask.Back"
     var hrf=<m:serverExec expr='N A S A=$$GETP^%W1PRM("HRFN") S:A="" A="<PUSTO>" D KILL^%W1PRM("HRFN")  W A' varName='PRM1' varValue='prm1' />

     if ( hrf == '<PUSTO>' ) hrf =""
     hrf=unescape(hrf)

     if ( hrf== '' )
      { hrf='w4hzgsh.jsp?JB='+GetJB()+'&MLZR=<m:out expr='$$GETP^%W1PRM("MLZR")' />&NEW=1' }

     self.location.replace(hrf)
     return ;
   }

}

function ShowPage()
{
 var to='w4delask.jsp?JB='+GetJB()+'&PRMDEL=<m:out expr='$G(%ARG("PRMDEL"))' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&ORD=<m:out expr='$G(%ARG("ORD"))' />'
 //alert("w4delask.ShowPage.to="+to)
 self.location.replace(to)
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4delask.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />

  if (a == '1') 
   {
     ShowPage() 
     return 
   }

  if (a == 'BEG') 
  {
   DelNoEd()
   <m:if expr='$E($$GETP^%W1PRM("SHID"),1,2)="LV"' >
    a=<m:serverExec expr='D KILL^%W1PRM("DELITM"),KILL^%W1PRM("SHID") W 1' varName='PRM' varValue='prm' />
   </m:if>

   var pord=POrd()
   if ( pord !== null && pord !== undefined )
   {
    pord.location.replace(pord.location.href)
   }

   Back("HRFN")

   var pbot=parent.bot
   if ( pbot !== null && pbot !== undefined ) pbot.location.reload()
  }
}

function OnLoad()
{
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{ 
} 

</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" style="overflow-x:hidden" >

<div id="delask" > 
 <m:exec expr='D SETLAST^W4MENUBT($$VP^W4SCASK,0) D ^W4SCASK' />
</div>

</m:session>
</body>
</html>



