<html>
<!-- -------------- w4itd.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4ITDEL' />

<script type="text/javascript" >

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

function GetOrd()
{
  return <m:out expr='+$G(%ARG("ORD"))' />
}

function DelPlus(ord)
{
 var prm="w4itd.DelPlus;"+ord
 var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $$PLUS^W4ITDEL(ORD)' varName='PRM' varValue='prm' />
 //alert("DelPlus.a="+a)
 if ( +a < 1 ) { ShowMsg(a); return ;}
 var elid="QND"+a
 var qnel=window.frames[1].document.getElementById(elid)
 //alert("qnel="+qnel)
 if ( qnel == null || qnel == undefined ) return ;
 qnel.value=+qnel.value+1
 TotDel(ord)

 frsrc(GetId("ifrbd"))
}

function DelMin(ord)
{
 var prm="w4itd.DelMin;"+ord
 var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $$MIN^W4ITDEL(ORD)' varName='PRM' varValue='prm' />
 //alert("DelMin.a="+a)
 if ( +a < 1 ) { ShowMsg(a); return ;}

 var elid="QND"+a
 var qnel=window.frames[1].document.getElementById(elid)
 //alert("qnel="+qnel)
 if ( qnel == null || qnel == undefined ) return ;
 qnel.value=+qnel.value-1

 frsrc(GetId("ifrbd"))
 TotDel(ord)
}

function DelAll(ord)
{
 var prm="w4itd.DelAll;"+ord
 var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $$ALL^W4ITDEL(ORD)' varName='PRM' varValue='prm' />
 //alert("DelAll,a="+a)
 if ( +a < 1 ) { ShowMsg(a); return ;}
 var elid="QND"+a
 var qnel=window.frames[1].document.getElementById(elid)
 //alert("qnel="+qnel)
 if ( qnel == null || qnel == undefined ) return ;
 a="w4itd.DelAll1;"+a
 qnel.value=<m:serverExec expr='S SH=$$^W4PRMSRV(SH) W +$$ITRAST^W3HZMST(JB,SH)' varName='SH' varValue='a' />
 TotDel(ord)
}

function TotDel(ord)
{
 var prm="w4itd.ToDel;"+ord
 var totdel=GetId("totdel")
 //alert("TotDel.totdel="+totdel)
 if (totdel== undefined || totdel == null ) return ;
 var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $J($$TOTDEL^W4ITDEL(ORD),2,2)' varName='PRM' varValue='prm' />
 //alert("TotDel.a="+a)
 totdel.value=a
}

function ShowMsg(a)
{
 //alert("w4itd.ShowMsg: a="+a )
 if (+a==-1 || +a== -2 || +a == -2.1) { MsgI("LINENO2DELETE"); return ; }
 if (+a==-2.5) { MsgI("SIGNMAINITEM"); return ; }
 if (+a==-3) { MsgI("QNDELTOOBIG"); return ; }
 if (+a==-4 || +a == 0) { MsgI("NOQN2DEL"); return ; }
 if (+a==-4.1) { MsgI("NOQN2MOVE"); return ; }
 if (+a==-4.2) { MsgI("NOQN2MOVE"); return ; }
 if (+a==-4.4) { MsgI("MAINITEMNOTSIGNED"); return ; }
 if (+a==-4.5) { MsgI("MAINITEMSIGNEDBUTSONSNOT"); return ; }
 if (+a==-5) { MsgI("ITEMSWASPAID"); return ; }
 if (+a<-6) { MsgI("ERRORCREATEORDER"); return ; }
}

function Submit(ord)
{
  var prm="w4itd.Submit;"+ord+";<m:out expr='$$^W4MVFROM' />;<m:out expr='$G(%ARG("TS"))' />;<m:out expr='$G(%ARG("TBDEL"))'/>"
  var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) W $$SUBMIT^W4ITDEL(ORD)' varName='PRM' varValue='prm' />
  //alert("w4itd.Submit.a="+a)
  if ( !isNaN(a) )
  {
   if ( +a < 1 )
   {
     ShowMsg(a)
     return
   }
  }

  if ( a== "NOITEMS4DEL" )
  {
   MsgI(a)
   return
  }  

  if ( a.indexOf("BITHLK:") > -1 )
  {
    var ordnew=ParseTxt(a,":",2,2)
    var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ordnew+"&FIRST=1"
    //alert("w4itd.BITHLK.to="+to)
    self.location.replace(to) 
    return
  }

  <m:if expr='$G(%ARG("TBDEL"))' >
   BackHref("HRFMENU")
   return
  </m:if>

  var to="w4hzgmlz.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$$GET^%W1PRM("MLZR")' />&PR800=0"

  <m:if expr='$$^W4MVFROM' >

   <m:if expr='$$ASKMVIT^W4PRM'>
    var prep=confirm(Txt4Msg("PULLOUTITEMS"))
    var prm=prep?"1":"0"
    var a=<m:serverExec expr='D PUT^%W1PRM("PULLITOUT",PRM) W 1' varName='PRM' varValue='prm' />
   </m:if>

   self.location.replace(to)
   return
  </m:if>
  
  <m:if expr='$G(%ARG("TS"))'>
   MsgI("ACCOUNTPRINTED")
   Sleep(2)
   //var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
   var to="w4pay.jsp?JB="+GetJB()+"&ORD="+ord+"&ORDVW=1&FIRST=1"
   parent.location.replace(to)
  </m:if>

  Back()
}

function Back()
{
 var prm='w4itd.Back'
 var hrf=<m:serverExec expr='W $$GET^%W1PRM("HRFITD")' varName='PRM' varValue='prm' />
 hrf=unescape(hrf)
 //alert("hrf="+hrf)
 if (hrf.indexOf("UNDEF") > -1 || hrf == '')
  { hrf="w4ordvw.jsp?JB="+GetJB()+"&ORD="+GetOrd() }
 prm='w4itd.Back1'
 var a=<m:serverExec expr='K @$$^W3TMPORD@(JB,"DEL") D KILL^%W1PRM("HRFITD") D KILL^W4MVFROM,KILLVD0^W4MVFROM,KILLUR^W4MENU("ITD") W 1' varName='PRM' varValue='prm' />

 parent.location.href=hrf

}


function LineDown()
{
 var prm="w4itd.LineDown"
 var a=<m:serverExec expr='W $$LNDN^W4ITDEL' varName='PRM' varValue='prm' />
 //alert("LineDown: a="+a)
 if ( +a<1 ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
}

function LineUp()
{
 var prm="w4itd.LineUp"
 var a=<m:serverExec expr='W $$LNUP^W4ITDEL' varName='PRM' varValue='prm' />
 //alert("LineUp: a="+a)
 if ( +a< 1 ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
} 

function PageDown()
{
 var prm="w4itd.LineDown"
 var a=<m:serverExec expr='W $$PGDN^W4ITDEL' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
}

function PageUp()
{
 var prm="w4itd.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4ITDEL' varName='PRM' varValue='prm' />
 if ( a== '0' ) { return ;}
 var ifr=document.getElementById("ifrbd")
 frsrc(ifr)
} 

function OnLoad()
{
 var fr=document.getElementById("ifrbd")
 fr.style.align="center"
 fr.style.width="98.7%"
 //fr.style.left="0.7%"
 fr.style.height="<m:out expr='$$^W4KF($S($$^W4TABLET:420,1:540))'/>px"
 fr.style.top="<m:out expr='$$^W4KF(81)'/>px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 //alert("w4itd:load")
 frsrc(fr)

 TotDel(GetOrd())
}

function frsrc(fr)
{
 fr.src="w4itdel.jsp?JB="+GetJB()+"&ORD="+GetOrd()+"&TS=<m:out expr='$G(%ARG("TS"))' />"
}

</script>
</head>

<body class="bodybg" style="overflow:hidden" onLoad="OnLoad()">

<iframe name="cwindow" id="ifrmsg" name="ifrbd" class="ifr"></iframe>
<iframe name="cwindow" id="ifrbd" name="ifrbd" class="ifr"></iframe>


<m:exec expr='D KB^W4ITDEL(%ARG("ORD"))' />


</m:session>
</body>
</html>

































































































































































































































































































































































































