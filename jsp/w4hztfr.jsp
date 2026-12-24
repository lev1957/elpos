<html>
<!--  ----------- w4hztfr.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG D ^W4CSS D RESTUR^W4SCASK I $G(%ARG("FIRST")) D START^W4HZTFR' /> 

<m:if expr='$$GETP^%W1PRM("SCANER")'>
 <m:exec expr='S %ARG("RKVID")="sccd"' />
</m:if> 

<style>
 <%@ include file="w1scroll.jsp" %>
</style>

<script type="text/javascript" >

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4soadim.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w4itchoice.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgNotExist()
{
  Beep()
  Beep()
  ScMsg("ITEMNOTEXIST","red")
  GetId("sccd").value=""
  FocSelID("sccd")
}

function ScKeyPress(ev)
{

 if (ev.keyCode ==13 || ev.keyCode == 9 ) { Submit() ; Delay() ; return }

 if (ev.which ==13 || ev.which == 9 ) { Submit() ; Delay(); return }
}

function ScMsg(cdmsg,bgclr)
{
 GetId("scmsg").style.backgroundColor=bgclr
 GetId("scmsg").style.color="white"
 GetId("scmsg").value=Txt4Msg(cdmsg)
} 

function Sbm()
{
  parent.bot.KeyCodePress(13,GetId("sccd"))
}

function SetStOrd(cd)
{
   //alert("SetStOrd.cd="+cd) 
   if ( cd=="" )
   { 
    ScMsg("CODEMUSTBEFILLED","red")
    GetId("sccd").value=""
    GetId("sccd").focus()
    return
   }

   if ( isNaN(cd) )
   { 
    ScMsg("CODEMUSTBENUMERIC","red")
    GetId("sccd").value=""
    FocSelID("sccd")
    return
   }

   cd=+cd
   if ( ItemNotExist(cd) && cd !=='0' )
   {
    //alert('1')
    MsgNotExist()
    return
   }

   prm="w4hztfr.SetStOrd;"+cd
   var qnmsk=getCookie("QNMSK"+GetJB())
   if ( qnmsk !==null && qnmsk !== undefined )
   {
     if ( !isNaN(qnmsk) ) prm=prm+";"+(qnmsk*.001) 
     setCookie("QNMSK"+GetJB(),"",0)
   }

   var txt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$STADD^W4HZTFR(PRM)' varName='PRM' varValue='prm' />
   //alert("txt="+txt)
   if ( txt.substr(0,2) == "0:" )
   {
    txt=ParseTxt(txt,":",2,6)
    if ( RemaindError(txt) )
    {
     setTimeout(function(){ self.location.reload() },4000)
     return
    }
    ScMsg("ERROR","red")
    return
   }

   txt=unescape(txt)
   //alert("txt= "+txt)
   if ( txt.substr(0,2) !== "0~" ) { ScMsg("ERROR","red");return }
   
   ScMsg("ITEMRECORDEDTOORDER","green")

   var to='w4hzord.jsp?JB='+GetJB()+'&TXT='+escape(txt)
   if ( POrd() !== null && POrd() !== undefined )
   {
    POrd().location.replace(to)
   }
   GetId("sccd").value=""
   FocSelID("sccd")
}

function ScanerCode(el)
{ 
 var prscan=false
 var cd=el.value

 cd=ClearScanCode(cd)
 SetStOrd(cd)
}

function Submit()
{
   var cd=GetVl("sccd")

   SetStOrd(cd)
}

function OnLoad()
{
  UpdateTime() 

  <m:if expr='+$$GRITVW^W4PRM'>
   ItemCodeFocus(PBot())

   var to="w4hzprtn.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$^W4CDKV' />&SRCH=<m:out expr='$G(%ARG("SRCH"))' />&FIRST=1"
   //alert("to="+to)
   parent.prt.location.replace(to)
  </m:if>

  //UpdateTime()

  if ( Scaner() )
  { 
   GetId("sccd").focus()
  }
  // -- IF NEW TABLE  ---
  <m:if expr='$D(^[$$^W3MAIN]TMPORD(JB,1))=0&($$SOAD^W3HZMST(JB)="")&(+$$^W4DLVCSR=0)' >

   <m:if expr='$$DEFSD^W4HZTFR=""&(+$$GRITVW^W4PRM=0)&(+$$^W6=0)&(+$$^W4ZAG=0)' >
    Soadim()
    return
   </m:if>
  
   <m:if expr='$$DEFSD^W4HZTFR?1N.N' >
     var prm="w4hztfr.onLoad;<m:out expr='$$DEFSD^W4HZTFR' />"
     //alert("prm="+prm)
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3HZMST(JB,"SOAD",PRM) W 1' varName='PRM' varValue='prm' />
     var phd=PHd()

     if ( phd !== null && phd !== undefined )
     {
      var sd=phd.document.getElementById("soadid")
      if ( sd !== null && sd !== undefined )
      {
       sd.innerHTML='<span class="hdordrkv"><m:out expr='$$DEFSD^W4HZTFR' /></span>'

       <m:if expr='$$ASKCUST^W4SUGS($$GETP^%W1PRM("NMB"))' >
        CustomerNumber('1')
        return
       </m:if>

      }
     }

    if (typeof self.BotItemFocus == 'function' )
    {
     BotItemFocus()
    }
   </m:if>
   return
  </m:if>
   
}

function ClickDep(dep)
{
 //alert(gr)
 var prm="w4hzgsh.ClickDep;"+dep
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDEP^W4HZTFR(PRM) W +$$GETP^%W1PRM("CURDEP")' varName='PRM' varValue='prm'/>
 //alert("curdep="+a)
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)

 <m:if expr='$$DEP2FAST^W4PRM'>
 var hdref=parent.hd.location.href
 parent.hd.location.replace(hdref) 
 </m:if>
}

function TfrClick(sh,cdkv)
{
 //alert("TfrClick")
 var win=self
 <m:if expr='+$$GRITVW^W4PRM'>
 win=POrd()
 if ( IfrOrdVis() ) { Beep() ; return }
 </m:if>

 var ifr=GetId("ifr",win)
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return ;}

 if ( cdkv.substr(0,2) == "<>" )
 {
  var cd=cdkv.substr(2)
  if ( cd !== "" )
  {
   var prm="w4hztfr.TfrClick;"+cd
   var toshow=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETUR^W4MENU(2) D PUT^%W1PRM("CDKV",""),PUT^%W1PRM("NEWPRT",1) W $$TOSHOW^W4HZPRTN(PRM)' varName='PRM' varValue='prm' />
   toshow=Trim(toshow)
   eval(toshow)
   return
  }
 }

 ToItems(cdkv)

 //alert("TfrClick.ur="+Ur())
 ShowBottom(GetJB())
}

function BodyScanerKeyPress(ev)
{
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which

 if ( EnterPressed(cd) ) Sbm()
}


function ToItems(cdkv)
{
 KillScrY()
 var prm="w4hztfr.TfrClick"
 var a=<m:serverExec expr='D UR2^W4HZPRTN D KILL^%W1PRM("SUBGR") W 1' varName='PRM' varValue='prm' />
 var to="w4hzprtn.jsp?JB="+GetJB()+"&CDKV="+cdkv+"&FIRST=1"
 //alert("to="+to)
   
 <m:if expr='$$^W6'>
  var to="w5hzprt.jsp?JB="+GetJB()+"&CDKV="+cdkv+"&FIRST=1"
  self.location.replace(to)
  return
 </m:if>

 <m:if expr='+$$GRITVW^W4PRM=0' >
  self.location.replace(to)
  return
 </m:if>

 <m:if expr='+$$GRITVW^W4PRM' >
  var pprt=parent.prt
  if ( pprt !==null && pprt !== undefined )
  { parent.prt.location.replace(to) }
  else { self.location.replace(to) }
  return
 </m:if>
}

</script>

</head>

<body class="noselect" id="BodyId" onLoad="OnLoad()" 
<m:if expr='$$SCANER^W4HZTFR'>
 onKeyPress="BodyScanerKeyPress(event)"
</m:if>
>

<iframe name="cwindow" id="ifrcmnt" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifritra" class="ifr"></iframe>
<iframe name="cwindow" id="ifrtsf" class="ifr"></iframe>

 <div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%">

<m:exec expr='D ^W4HZTFR' />

</div>
</m:session>

</body> 
</html>

