
<html>
<title>Create & update "items-addons" table</title>
<!-- ---------------- w3ptsed.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D INIT^W3PTSIDK' />
<%@ include file="w1jbarg.jsp" %>
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w3procbo.jsp" %>
var shmv=0

function AddsOnly()
{
 var a=document.getElementById("addsonly")
 if (a== null || a== undefined) return 0;
 if (a.checked) return 1;
 return 0 ;
}

function AddsChange()
{
 var prm=""
 var a=<m:serverExec expr='S MAINCHN=1 D PUT^%W1PRM("MAINCHN",MAINCHN) W 1' varName='PRM' varValue='prm' />
 setCookie("WASLOAD",'0',1)
 MainChange(GetJB())
}

function GetIfrPrt()
{
 return document.getElementById("idprt")
}

function GetIfrPts()
{
 return document.getElementById("idpts")
}

function GetTblPrt()
{ 
 var ifr=GetPrtIfr()
 if (ifr==null || ifr==undefined) return null;
 var a=ifr.document.getElementById("TblPrt")
 //alert("GetTblPrt.a="+a.id)
 return a
} 

function GetTblPts()
{ 
 var ifr=GetPtsIfr()
 if (ifr==null || ifr==undefined) return null;
 return ifr.document.getElementById("TblPts")
} 

function GetSrcPrt()
{
 var el=GetId("srcprtid")

 return el
}

function GetSrcPts()
{
 return document.getElementById("srcptsid")
}

function ClearSrcPrt()
{
 var src=GetSrcPrt()
 if (src==null || src==undefined) return ;
 src.value=""
}

function GetSrcPrtVl()
{
 //alert ("GetSrcPrt="+ document.getElementById("srcprtid").value)
 var a=GetSrcPrt()
 if (a==null || a== undefined) return ""
 //alert("a.value="+a.value)
 var vl=a.value
 vl=ClearScanCode(vl)
 return vl
}

function ClearSrcPts()
{
 var a=GetSrcPts()
 if (a==null || a== undefined) return ""
 a.value=""
}


function GetSrcPtsVl()
{
 //alert ("GetSrcPts="+ document.getElementById("srcptsid").value)
 var a=GetSrcPts()
 if (a==null || a== undefined) return ""
 //alert("a.value="+U2L(a.value))
 return a.value
}

function GetGrPrt()
{
 return document.getElementById("grprt")
}

function GetKV()
{
 var a=GetGrPrt()
 if (a==null || a== undefined) return ""
 return a.options[a.selectedIndex].value
}

function SetKV(ind)
{
 var a=GetGrPrt()
 if (a==null || a== undefined) return ""
 a.selectedIndex=ind
}

function GetGrPts()
{
 return document.getElementById("grpts")
}

function GetCDKV()
{
 var a=GetGrPts()
 if (a==null || a== undefined) return ""
 var el= a.options[a.selectedIndex]
 if ( el == null || el == undefined ) return ""
 return el.value
}

function ClearMain()
{
 var ifrpts=GetPtsIfr()
 if (ifrpts==null || ifrpts==undefined) return;
 var a=ifrpts.document.getElementById("main")
 if (a==null || a== undefined) return
 a.selectedIndex=-1
 setCookie("WASLOAD",'0',1)
}

function GetPtsIfr()
{
 return window.frames[0]
}

function GetMvIfr()
{
 return window.frames[1]
}
function GetPrtIfr()
{
 return window.frames[2]
}

function GetMain()
{
 var ifrpts=GetPtsIfr()
 if (ifrpts==null || ifrpts==undefined) return "";
 var a=ifrpts.document.getElementById("main")
 if (a==null || a== undefined) return ""
 //alert("aselind="+a.selectedIndex+"  aopt="+a.options[a.selectedIndex].value)
 if (a.selectedIndex<0) return ""
 return a.options[a.selectedIndex].value
}

function ShowPts(jb,prm,prmain)
{
 if (typeof prm=='undefined' ) prm='';
 if (typeof prmain=='undefined' ) prmain='' ;

 //alert("ShowPts")
 var srch=U2L(GetSrcPtsVl())
 if (srch=="undefined") { srch="" ; }
 if (srch==undefined) { srch="" ; }

 var main=GetMain()
 if (prmain=='1') main=GetPrmMain()

 <m:if expr='$G(%ARG("GRMAIN"))'>
  main="<m:out expr='%ARG("GRMAIN")' />"
 </m:if>

 var grpts=GetId("grpts")

 if (main.length > 0 && grpts !== null && grpts !== undefined )
 {
  var pr=main
  var cdkv=<m:serverExec expr='N A S A=$$SUG^W4P(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='pr' />
  if ( cdkv !== "<PUSTO>" ) grpts.value=cdkv
 }

 var kv=GetCDKV()
 if ( srch !== "" ) kv=""
 var a="w3ptsidk.jsp?JB="+jb+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+kv+"&MAIN="+main+"&SHMV="+GetShmv()+"&SRCH="+srch+"&ADDSONLY="+AddsOnly()+prm+"&GRMAIN=<m:out expr='$G(%ARG("GRMAIN"))' />"
 //alert("ShowPts.a="+a)
 var ifrpts=GetIfrPts()
 ifrpts.src=a
}


function ShowPrt(jb,prm,prmain)
{
 if (typeof prm=='undefined' ) prm='';
 if (typeof prmain=='undefined' ) prmain='';
  //alert("ShowPrt")
  var srch=GetSrcPrtVl()
  //alert("srch="+srch)
  srch=U2L(srch)

  if (srch=="undefined") { srch="" ; }

  var main=GetMain()
  if ( prmain == '1' ) { main=GetPrmMain() }

  var kv=GetKV()
  if ( srch !=="" ) kv=""

  var a="w3ptsprt.jsp?JB="+jb+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+kv+"&SRCH="+srch+"&SHMV="+GetShmv()+"&MAIN="+main+prm
  //alert("ShowPrt:"+a)
  var ifrprt=GetIfrPrt()
  ifrprt.src=a
}

function SetChn()
{
 setCookie("PTSCHN"+GetJB(),"1",1)
}

function ClearChn()
{
 setCookie("PTSCHN"+GetJB(),"0",0)
}

function Chn()
{
 var a=getCookie("PTSCHN"+GetJB())
 if ( a == undefined || a == null ) return false
 if ( +a == 1 ) return true
 return false
}

function MainChange(jb)
{
 //alert("MainChange")
 var prm=""
 if (AskSave())
  {
   var pts=GetPtsIfr()
   var href=pts.location.href
   prm="&SAVE="+GetPrmMain()
  }

 //if ( prm == "" ) prm="&MAIN="+GetVl("main",window.frames[0])
 prm=prm+"&NEW=1"

 ShowPts(jb,prm)
 setTimeout(function(){ShowPrt(GetJB(),"")},500)
}

function SaveExit()
{
 SavePts(true) 
 BackBO(false)
}

function AskSave()
{
 if ( Chn() )
 {
  ClearChn()
  var sv=ConfirmSave()
  if ( sv ) { SavePts(true); return true }
 }
 ClearChn()
 return false
}

function GetPrmMain()
{
 var prm='w3ptsed.GetPrmMain'
 var a=<m:serverExec expr='N MN S MN=$$GETP^%W1PRM("MAIN") W +MN' varName='PRM' varValue='prm'/>
 return a
}

function VlIdk(Id)
{
 return GetVl(Id,window.frames[0])
}

function SavePts(prmsg)
{
 ClearChn()
 var mn=GetPrmMain()+";"+VlIdk("maxadd")+";"+VlIdk("mustadd")
 mn=mn+";"+VlIdk("imbli")+";"+VlIdk("addsfree")
 //alert("mn="+mn)
 var a=<m:serverExec expr='D SAVE^W3PTSIDK(MAIN) W 1' varName="MAIN" varValue="mn" />
 if (typeof prmsg=="undefined") return a;
 if (!prmsg) return a;
 MsgA("SAVED")
 return a;
}

function ConfirmDelete()
{
 var main=GetPrmMain()
 var prm="w3ptsed.ConfirmDelete"
 var name=<m:serverExec expr='N PRT S PRT=$$GET^%W1PRM("MAIN") S A=$$NM^W3PTSIDK(PRT) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name = " "
 var a=confirm(Txt4Msg("AREYOUSURETODELETEADDS2ITEM",main+";"+name))
 return a
}

function ConfirmSave()
{
 var prm="w3ptsed.ConfirmSave"
 var main=GetPrmMain()
 var name=<m:serverExec expr='N PRT S PRT=$$GET^%W1PRM("MAIN") S A=$$NM^W3PTSIDK(PRT) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name =" "
 var a=confirm(Txt4Msg("SAVEITEM",main+";"+name))
 return a
}

function DelPts()
{
 ClearChn()
 var del=ConfirmDelete()
 if (!del) return

 var prm="w3ptsed.DelPts"
 var a=<m:serverExec expr='N MAIN S MAIN=+$$GET^%W1PRM("MAIN") D DEL^W3PTSIDK(MAIN) W 1' varName="PRM" varValue="prm" />

 MsgA("DONE")
 
 SetFirstMain()

 ShowPage(GetJB(),'&NEW=1','1')
 return a;
}

function SetFirstMain()
{
  var prm="w3ptsed.GetFirstMain"
  var a=<m:serverExec expr='D FIRSTMAIN^W3PTSIDK W 1' varName='PRM' varValue='prm' />
} 

function Back()
{
 BackBO()
 ClearChn()
}

function NewView(jb)
{ //790 
 //alert("NewView")
 AskSave()

 ClearMain()
 ShowPage(jb,"&NEW=1")
}

function ShowPage(jb,prm1,prmain)
{
 if ( typeof prm1=='undefined' ) prm1=""
 if ( typeof prmain=='undefined' ) prmain=""

 //alert("ShowPage")
 ShowPts(jb,prm1,prmain)
 setTimeout(function(){ShowPrt(GetJB(),"")},500)
}

function OnUnload()
{
 var prm=""
 var a=<m:serverExec expr='D GL^W3PTSIDK K @GL W 1' varName='PRM' varValue='prm' />
}
</script>

</head>


<body onUnload='OnUnload()' onLoad='ShowPage(GetJB(),"&NEW=1")' style="overflow-x:hidden">

<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$CAPTION^W3PTSIDK' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <m:if expr='+$$GRADD^W3PTSIDK=0' >
  <td width="17%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTGR S FIRSTGR="PTS" D GROUP^W3PTSIDK K FIRSTGR' />
  </td>
  </m:if>

  <td width="33%">
   <input type="text" id="srcptsid" maxlength="14" size="14" onFocus='this.select()' />
   <input type="button" id="srcsbm" value="<m:out expr='$$SEARCHCAPTION^W3PTSIDK' />" onClick="NewView('<m:out expr='$G(JB)' />')" />
  </td>

  <m:if expr='+$$GRADD^W3PTSIDK' >
  <td>&nbsp;</td>
  </m:if>

  <td width="17%">
   <m:exec expr='N FIRSTGR S FIRSTGR="PRT" D GROUP^W3PTSIDK K FIRSTGR' />
  </td>

  <td width="33%">
   <input type="text" id="srcprtid" maxlength="14" size="14" onFocus="this.select()"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHADDONS")' />" onClick="ShowPrt('<m:out expr='$G(JB)' />','')" />
  </td>
 </tr> 
 <tr>
  <td colspan="2"><m:out expr='$$^%W1DICT($$SHOWADDSONLY^W3PTSIDK)' />
   &nbsp;<input type='checkbox' id='addsonly' onChange='AddsChange()' />
  </td>
 </tr>
</table>

<table align="center" width="98%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="47%"><iframe width="100%" height="100%" src="w3ptsidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=ALL&SRCH=&NEW=1&NOSHOW=0&MAIN=<m:out expr='$G(%ARG("MAIN"))' />" name="pts" id="idpts" ></iframe></td>
  <td width="10%"><iframe width="100%" height="100%" src="w3ptsmv.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mv" id="idmv" ></iframe></td>
  <td width="43%"><iframe width="100%" height="100%" src="w3ptsprt.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV=ALL&SRCH=&NEW=1&NOSHOW=0" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




