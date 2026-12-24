<html>
<!-- ----------- w4telmenu.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4TELREP ;;S %ARG("SMALL")=1' />
</m:if>

<m:exec expr='D ^%W1ARG D ^W4CSS ;;S %ARG("VP")="TELMENU"' />

<script>
 var KFWDC=0.36
 var KFWDL=0.1
 var KFWDR=0.62

 var WDSC=screen.availWidth;
 if  ( WDSC >1200 )
 {
  KFWDC=0.41
  KFWDL=0.16
  KFWDR=0.66
 }

<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function Sbm()
{
   var rkv=GetId("rkvid")
   if (rkv == null || rkv == undefined ) return ;
   var rkvl=rkv.value
   var prm="w4telmenu.Sbm;"+rkvl
   //alert("w4telmenu.Sbm: prm="+prm)
   var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a+"  prm="+prm)
   var ok=ParseTxt(a,";",1,1)
   var msg=ParseTxt(a,";",2,2) 
   var prm=ParseTxt(a,";",3,3)

   if (msg=='' && ok =='0' ) { msg='DATAINVALID' }

   if (+ok == 0 )
    {
     MsgI(msg,prm);rkv.value="";return;
    }

    if (a == 'END') 
    {
     if ( ChangeVZ() ) return

     ShowRep()
     return
    } 
    
    ShowPage()
}

function ShowRep()
{
  GetId("cmnt").innerHTML='<br><br><br><br><span style="font-size:50pt" dir="LTR">WAIT ...</span>'

  //var hrf=getCookie("HRFTEL"+GetJB())
  var hrf=localStorage.getItem("HRFTEL"+GetJB())
  //alert("hrf="+hrf)
  if ( hrf !== undefined && hrf !== null & hrf !=='' )
  {
   PutHrf("HRFTEL",hrf)
   var to="w4telrep.jsp?JB="+GetJB()+"&DAT=<m:out expr='$G(%ARG("DAT"))' />"
   //alert("ShowRep.to="+to)
   self.location.replace(to)
  }
}

function ClickMenu(vl,cdnm)
{
  var prm="w4telmenu.ClickMenu;"+vl
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W A' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a == 'END')
   {
     ShowRep()
     return
   }

   ShowPage()
}


function Cnc()
{
  var prm="w4telmenu.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage() 
     return
   }
  if (a == 'BEG') 
   {
     <m:if expr='$G(%ARG("NET"))=2'>
       window.parent.postMessage('CloseTelMenu', '*');
       return
     </m:if>

     <m:if expr='+$G(%ARG("NOBACK"))=0&(+$G(%ARG("OPNWND"))=0)' >
       if ( BackHref("HRFBACK") ) return
       return 
     </m:if>

     <m:if expr='+$G(%ARG("NOBACK"))=0&(+$G(%ARG("OPNWND"))=1)' >
       parent.close()
       return 
     </m:if>

     ShowMain() 
   }
}

function To()
{
 var to='w4telmenu.jsp?JB='+GetJB()+'&VP=TELMENU'
 to=to+'&OPWND=<m:out expr='$G(%ARG("OPWND"))' />'
 to=to+'&BACK=<m:out expr='$G(%ARG("BACK"))' />'
 to=to+'&NOBACK=<m:out expr='$G(%ARG("NOBACK"))' />'
 to=to+'&NET=<m:out expr='$G(%ARG("NET"))' />'
 return to
} 

function ShowMain()
{
 var to=To()+'&VZ=ASK&FIRST=1'
 self.location.replace(to)
}

function ChangeVZ()
{
 var np='<m:out expr='+$$GETP^%W1PRM("NP")' />'
 var prm='w4telmenu.ChangeVZ'
 var rep=<m:serverExec expr='N REP S REP=$$GET^W4TMPANS("TELMENU","KINDOFREPORT") S:REP="" REP="<PUSTO>" W REP' varName='PRM' varValue='prm' />

 <m:if expr='$G(%ARG("VZ"))="ASK"' >

 if ( rep == 'MZV' )
 {
  var hrf=self.location.href
  PutHrf("TELBACK",hrf)
  //PutHrf("HRFX",hrf)
  var to='w4telmzv.jsp?JB='+GetJB()+'&FIRST=1&DAT=<m:out expr='$G(%ARG("DAT"))' />'
  self.location.replace(to)
  return true
 }
 
 if ( rep == 'XMENU' )
 {
  var hrf=self.location.href
  PutHrf("TELBACK",hrf)
  //PutHrf("HRFX",hrf)
  var to='w4xmenu.jsp?JB='+GetJB()+'&VZ=ASK&FIRST=1&BACK=2'
  self.location.replace(to)
  return true
 }

 if ( rep == 'COPYZ' )
 {
  var hrf=self.location.href
  PutHrf("TELBACK",hrf)
  var to='w4copyz.jsp?JB='+GetJB()+'&FIRST=1&TELMENU=1'
  self.location.replace(to)
  return true
 }

 if ( +np > 2 ) 
 {
  <m:exec expr='S REP=$$GET^W4TMPANS("TELMENU","KINDOFREPORT") S:REP="" REP=" " D PUT^%W1PRM("TELREP",REP)' />

  <m:if expr='$D(@$$^W4GL("W4ASK")@("TELMENU",$$GETP^%W1PRM("TELREP")))' >
   var prm="w4telmenu.ShowPage"
   var a=<m:serverExec expr='K @$$^W4MAIN("VRMASK") M @$$^W4MAIN("VRMASK")=@$$^W4MAIN("TMPANS")@("TELMENU") D CREATE^W4TELREP W 1' varName='PRM' varValue='prm' />
 
   var to=To()+'&VZ=<m:out expr='$$GETP^%W1PRM("TELREP")' />'
   self.location.replace(to)
   return true
  </m:if>
 }
 </m:if>
 return false
}

function ShowPage(dop)
{
 if ( typeof dop == 'undefined' ) dop=""

 if ( ChangeVZ() ) return

 var to=To()+'&VZ=<m:out expr='$G(%ARG("VZ"))' />'+dop
 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("FIRST"))'>
  localStorage.setItem("HRFTEL"+GetJB(),self.location.href)
  localStorage.setItem("SMALL"+GetJB(),"1")
  //setCookie("HRFTEL"+GetJB(),self.location.href,1)
  //setCookie("SMALL"+GetJB(),'1',1)
 </m:if> 

 <m:if expr='$G(%ARG("NET"))=2'>
  localStorage.setItem("NET2"+GetJB(),'1')
  //setCookie("NET2"+GetJB(),'1',1)
 </m:if>
} 

function ShowPsw(lv)
{
 if ( typeof lv == 'undefined' ) lv=''
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=GetId("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()

 if ( lv=='PSWREMOTE' )
 { 
  to=ParseTxt(to,"&LVL=",1,1)+"&LVL=PSWREMOTE"
 }
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="20%"
 fr.style.width="60%"
 fr.style.height="70%"
 fr.style.top=0.2*hg
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk(lvl)
{
 //alert("PswOk:lvl="+lvl)
 if ( typeof lvl == 'undefined' ) lvl=''
 if ( lvl == 'PSWREMOTE' )
 {
  <m:if expr='$$PSWREMOTE^W4MAIN' >
  var prm="w4main"
  var a=<m:serverExec expr='S @$$^W4GL("W4PSWREM")@($$^W4DZ,JB)=$H W 1' varName='PRM' varValue='prm' />
  self.location.reload()
  </m:if>

  return
 }
}

function OnUnload()
{ 
} 
</script>

</head>

<m:if expr='(($G(%ARG("NET"))=2)=0),$$PSWREMOTE^W4MAIN,+$G(%ARG("NOBACK")),+$D(@$$^W4GL("W4PSWREM")@($$^W4DZ,JB))=0'>
 <body onLoad="ShowPsw('PSWREMOTE')">             
</m:if>

<m:if expr='+$$PSWREMOTE^W4MAIN=0!(+$G(%ARG("NOBACK"))=0)!$D(@$$^W4GL("W4PSWREM")@($$^W4DZ,JB))!($G(%ARG("NET"))=2)'>
 <body onLoad='OnLoad()' onUnload="OnUnload()" >

 <m:exec expr='D ^%L1WEBHD' />

 <br>
 <m:exec expr='D ^W4SCASK' />
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>



