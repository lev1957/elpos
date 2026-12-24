
<html>
<title>Create & update "Item Tree" table</title>
<!-- ---------------- w4ezmed.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("PRKUP",+$G(%ARG("PRKUP")))' />
<%@ include file="w1jbarg.jsp" %>
<head>

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w3procbo.jsp" %>
<%@ include file="w3calc.jsp" %>

var shmv=0

function Msd()
{
 return '<m:out expr='$G(%ARG("MSD"))' />'
}

function TreesOnly()
{
 var a=document.getElementById("treesonly")
 if (a== null || a== undefined) return 0;
 if (a.checked) return 1;
 return 0 ;
}

function TreeChange()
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

function GetIfrEzm()
{
 return document.getElementById("idezm")
}

function GetTblPrt()
{ 
 var ifr=GetPrtIfr()
 if (ifr==null || ifr==undefined) return null;
 var a=ifr.document.getElementById("TblPrt")
 //alert("GetTblPrt.a="+a.id)
 return a
} 

function GetTblEzm()
{ 
 var ifr=GetEzmIfr()
 if (ifr==null || ifr==undefined) return null;
 return ifr.document.getElementById("TblEzm")
} 

function GetSrcPrt()
{
 return document.getElementById("srcprtid")
}

function GetSrcEzm()
{
 return document.getElementById("srcezmid")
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
 return a.value
}

function ClearSrcEzm()
{
 var a=GetSrcEzm()
 if (a==null || a== undefined) return ""
 a.value=""
}


function GetSrcEzmVl()
{
 //alert ("GetSrcEzm="+ document.getElementById("srcezmid").value)
 var a=GetSrcEzm()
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

function GetGrEzm()
{
 return document.getElementById("grezm")
}

function GetCDKV()
{
 var a=GetGrEzm()
 if (a==null || a== undefined) return ""
 return a.options[a.selectedIndex].value
}

function ClearMain()
{
 var ifrezm=GetEzmIfr()
 if (ifrezm==null || ifrezm==undefined) return;
 var a=ifrezm.document.getElementById("main")
 if (a==null || a== undefined) return
 a.selectedIndex=-1
 setCookie("WASLOAD",'0',1)
}

function GetEzmIfr()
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
 var ifrezm=GetEzmIfr()
 if (ifrezm==null || ifrezm==undefined) return "";
 var a=ifrezm.document.getElementById("main")
 if (a==null || a== undefined) return ""
 if (a.selectedIndex<0) return ""
 return a.options[a.selectedIndex].value
}

function ShowEzm(jb,prm,prmain)
{
 if (typeof prm=='undefined' ) prm='';
 if (typeof prmain=='undefined' ) prmain='' ;

 //alert("ShowEzm")
 var srch=U2L(GetSrcEzmVl())
 if (srch=="undefined") { srch="" ; }
 if (srch==undefined) { srch="" ; }

 var main=GetMain()
 //alert("main1="+main)
 if (prmain=='1') { main=GetPrmMain() }
 var kv=GetCDKV()
 if ( srch !== "" ) kv=""
 var a="w4ezmidk.jsp?JB="+jb+"&MSD="+Msd()+"&CDKV="+kv+"&MAIN="+main+"&SHMV="+GetShmv()+"&SRCH="+srch+"&TREESONLY="+TreesOnly()+prm
 //alert("ShowEzm. a="+a)
 var ifrezm=GetIfrEzm()
 ifrezm.src=a
}

function ShowPrt(jb,prm,prmain)
{
 if (typeof prm=='undefined' ) prm='';
 if (typeof prmain=='undefined' ) prmain='';
  //alert("ShowPrt")
  var srch=U2L(GetSrcPrtVl())
  if (srch=="undefined") { srch="" ; }

  var main=GetMain()
  if ( prmain == '1' ) { main=GetPrmMain() }

  var kv=GetKV()
  if ( srch !=="" ) kv=""

  var a="w4ezmprt.jsp?JB="+jb+"&MSD="+Msd()
  a=a+"&KV="+kv+"&SRCH="+srch+"&SHMV="+GetShmv()+"&MAIN="+main+prm
  //alert("ShowPrt:"+a)
  var ifrprt=GetIfrPrt()
  ifrprt.src=a
}

function SetChn()
{
 setCookie("EZMCHN"+GetJB(),"1",1)
}

function ClearChn()
{
 setCookie("EZMCHN"+GetJB(),"0",0)
}

function Chn()
{
 var a=getCookie("EZMCHN"+GetJB())
 if ( a == undefined || a == null ) return false
 if ( +a == 1 ) return true
 return false
}

function MainChange(jb)
{
 var prm=""
 if (AskSave())
  {
   var ezm=GetEzmIfr()
   var href=ezm.location.href
   prm="&SAVE="+GetPrmMain()
  }

 if ( prm == "" ) prm="&MAIN="+GetVl("main",window.frames[0])
 prm=prm+"&NEW=1"

 //alert("MainChange.prm="+prm)
 ShowEzm(jb,prm)
 setTimeout(function(){ShowPrt(GetJB(),"")},500)
}

function SaveExit()
{
 SaveEzm(true) 
 BackBO(false)
}

function AskSave()
{
 if ( Chn() )
 {
  ClearChn()
  var sv=ConfirmSave()
  if ( sv ) { SaveEzm(true); return true }
 }
 ClearChn()
 return false
}

function GetPrmMain()
{
 var prm='w4ezmed.GetPrmMain'
 var a=<m:serverExec expr='N MN S MN=$$GETP^%W1PRM("MAIN") S MN=$$CLR^W4PK(MN) W +MN' varName='PRM' varValue='prm'/>
 //alert("GetPrmMain.a="+a)
 return a
}

function SaveEzm(prmsg)
{
 ClearChn()
 var mn=GetPrmMain()
 mn=mn+";"+GetVl("prcmain",window.frames[0])
 mn=mn+";"+GetVl("qnmanot",window.frames[0])
 //alert("mn="+mn)
 var a=<m:serverExec expr='D SAVE^W4EZMIDK(MAIN) W 1' varName="MAIN" varValue="mn" />

 if (typeof prmsg=="undefined") return a;
 if (!prmsg) return a;
 MsgA("SAVED")

 return a;
}

function ConfirmDelete()
{
 var main=GetPrmMain()
 var prm="w4ezmed.ConfirmDelete"
 var name=<m:serverExec expr='N PRT S PRT=$$GET^%W1PRM("MAIN") S A=$$NM^W4EZMIDK(PRT) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name = " "
 var a=confirm(Txt4Msg("AREYOUSURE2DELETEITEMSTREE",main+";"+name))
 return a
}

function ConfirmSave()
{
 var main=GetPrmMain()
 var prm="w4ezmed.ConfirmSave;"+main
 var name=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$NM^W4EZMIDK(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name =" "
 var a=confirm(Txt4Msg("SAVEPRODUCTTREE",main+";"+name))
 return a
}

function DelEzm()
{
 ClearChn()
 var del=ConfirmDelete()
 if (!del) return

 var prm="w4ezmed.DelEzm"
 var a=<m:serverExec expr='N MAIN S MAIN=$$GETP^%W1PRM("MAIN") D DEL^W4EZMIDK(MAIN) W 1' varName="PRM" varValue="prm" />

 MsgA("DONE")
 
 SetFirstMain()

 ShowPage(GetJB(),'&NEW=1','1')
 return a;
}

function SetFirstMain()
{
  var prm="w4ezmed.GetFirstMain"
  var a=<m:serverExec expr='D FIRSTMAIN^W4EZMIDK W 1' varName='PRM' varValue='prm' />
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

 //alert("ShowPage: prm1="+prm1+" prmain="+prmain)

 ShowEzm(jb,prm1,prmain)
 setTimeout(function(){ShowPrt(GetJB(),"")},500)
}

function ShowLoadPage(main)
{
 var prm="ShowLoadPage;"+main
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MAIN",PRM) W 1' varName='PRM' varValue='prm' />
 var to="w4ezmidk.jsp?JB="+GetJB()+"&MSD="+Msd()+"&MAIN="+main+"&SHMV="+GetShmv()+"&TREESONLY="+TreesOnly()+"&NEW=1&PRKUP=<m:out expr='$G(%ARG("PRKUP"))' />"
 var ifrezm=GetIfrEzm()
 ifrezm.src=to

 setTimeout(function(){ShowPrt(GetJB(),"")},500)
}

function OnUnload()
{
 var prm=""
 var a=<m:serverExec expr='D TMPEZM^W4EZMIDK K @TMPEZM D KILL^%W1PRM("PRKUP") W 1' varName='PRM' varValue='prm' />
}
</script>

</head>


<body onUnload='OnUnload()' onLoad='ShowLoadPage("<m:out expr='$G(%ARG("MAIN"))' />")' >

<%@ include file="w1toltip.jsp" %>

<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$CAPTION^W4EZMIDK' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="23%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTGR S FIRSTGR="EZM" D GROUP^W4EZMIDK K FIRSTGR' />
  </td>

  <td width="27%">
   <input type="text" id="srcezmid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$SEARCHCAPTION^W4EZMIDK' />" onClick="NewView('<m:out expr='$G(JB)' />')" />
  </td>

  <td width="23%">
   <m:exec expr='N FIRSTGR S FIRSTGR="PRT" D GROUP^W4EZMIDK K FIRSTGR' />
  </td>

  <td width="27%">
   <input type="text" id="srcprtid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHSTOCKITEM")' />" onClick="ShowPrt('<m:out expr='$G(JB)' />','')" />
  </td>
 </tr> 
 <tr><td colspan="2"><m:out expr='$$^%W1DICT("SHOWITEMSTREEONLY")' />&nbsp;<input type='checkbox' id='treesonly' onChange='TreeChange()' /></td>
 </tr>
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="60%"><iframe width="100%" height="100%" src="w4ezmidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=ALL&SRCH=&NEW=1&NOSHOW=1&MAIN=<m:out expr='$G(%ARG("MAIN"))' />&PRKUP=<m:out expr='$G(%ARG("KUP"))' />" name="ezm" id="idezm" ></iframe></td>
  <td width="6%"><iframe width="100%" height="100%" src="w4ezmmv.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mv" id="idmv" ></iframe></td>
  <td width="34%"><iframe width="100%" height="100%" src="w4ezmprt.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV=ALL&SRCH=&NEW=1&NOSHOW=1" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>




