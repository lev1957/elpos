<html>
<!-- ----------- w4xmenu.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D:+$$GETP^%W1PRM("MSD")=0 PUT^%W1PRM("MSD",1) D CLEAR^W4SCASK D PUT^%W1PRM("VP",$S($$^W4LKH:"XMENULK",$$SUPER^W3PRM:"XMENU1",1:"XMENU")) D PUT^%W1PRM("REPORT","X")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W4CSS D:$G(%ARG("SMALL"))?1N PUT^%W1PRM("SMALL",%ARG("SMALL"))' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  parent.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 }

function Sbm()
{
   var rkv=GetId("rkvid")
   if (rkv == null || rkv == undefined ) return ;
   var rkvl=rkv.value
   var prm="w4xmenu.Sbm;"+rkvl
   //alert("w4xmenu.Sbm: prm="+prm)
   var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
   //alert("w4xmenu.Sbm: a="+a)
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
     if ( Small() ) { ShowSg(); return }

     ShowPage('2')
     return
    } 
}

function SvX()
{
  //var to=parent.location.href
  var to=self.location.href
  PutHrf("HRFX-S",to)
}

function ShowSg()
{
  SvX()
  self.location.replace("w4sgyom.jsp?JB="+GetJB())
}

function ClickMenu(vl,cdnm)
{
  var prm="w4xmenu.ClickMenu;"+vl
  SvX()

  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W A' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a == 'END')
   {
     <m:if expr='(+$$^W4SMALL=0)&(($G(%ARG("VZ"))="ASK")=0)'>
      ShowPage('2')
      return
     </m:if>

     ShowSg()
     return
   }

   if ( a== '1;4' )
    {
      self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=MLZ&NP=1')
      return;
    }

   if ( a== '1;6' || a== '1;6.4' )
    {
      self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=MSH&NP=1')
      return;
    }

   if ( a== '1;7' )
    {
      self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=TBL&NP=1')
      return;
    }

   if ( a== '1;8' )
    {
      //alert("VZ=POS")
      self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=POS&NP=1')
      return;
    }

   if ( a== '1;9' )
    {
      self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=ATAR&NP=1')
      return;
    }

   if ( Small() )
   {
     ShowSg()
     return
   }

   ShowPage()
}

function Cnc()
{
  var prm="w4xmenu.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage('1&FIRST=1') 
     return
   }

  if (a == 'BEG') 
   {
    var net=localStorage.getItem("NET2"+GetJB())
    //alert("w4xmenu.net="+net)

    if ( net == "1")
    {
     //var message = "SGYOMIFRCLOSE~ifrmenu"
     var message = "CloseTelMenu"
     var targetWindow = window.parent
     targetWindow.postMessage(message, '*')
     localStorage.removeItem("NET2"+GetJB())
     return
    }

    if ( BackHref("TELBACK") ) return

    <m:if expr='$G(%ARG("VZ"))="ASK"'>
     parent.CloseMenu()
     return;
    </m:if>

     ShowPage('1&FIRST=1') 
   }
}

function PageDown()
{
 var prm="w4xmenu.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4xmenu.PgUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

  ShowPage()
 }

function ShowPage(np)
{
 if ( typeof np =='undefined' ) { prm=""; }
 else { prm="&NP="+np; }
 //alert("ShowPage.prm="+prm)
 self.location.replace('w4xmenu.jsp?JB='+GetJB()+'&VP=XMENU&VZ=ASK'+prm)
}

function OnLoad()
{
 var net=getCookie("NET2"+GetJB())
 if ( net =="1" )
 {
   window.addEventListener("message", function(event) {
    var rcvMsg = event.data;
    //alert("w4xmenu.rcvMsg"+rcvMsg)
    if ( rcvmsg.indexOf("SGYOMCLOSEIFR") > 0 )
    {
      var ifrid=ParseTxt(rcvMsg,"~",2,2)
      if ( ifrid !=="" )
      {
        var ifr=GetId(ifrid)
        if (ifr) ifr.style.visibility = "hidden"
      }
    }
   });
 }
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



