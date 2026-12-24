
<html>
<title>Create & update "items-comments" table</title>
<!-- ---------------- w3phred.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4PRHED" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PHRED")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS D KILL^%W1PRM("GRADD") I $G(%ARG("NEW")),$G(%ARG("GRADD"))?1N D PUT^%W1PRM("GRADD",%ARG("GRADD"))' />

<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w3procbo.jsp" %>
var shmv=0

function CommentsOnly()
{
 var a=document.getElementById("commentsonly")
 if (a== null || a== undefined) return 0;
 if (a.checked) return 1;
 return 0 ;
}

function ShowPage(prm1,prm2)
{
 if ( typeof prm1 == 'undefined' ) prm1=""
 if ( typeof prm2 == 'undefined' ) prm2=""
 ShowPhr(GetJB(),prm1)
 ShowCmn(GetJB(),prm2)
 /* 
 if ( GetVl("srcphrid").length > 0 ) 
 {
   var el=GetId("grphr")
   if ( el !== null && el !== undefined )
   { el.value="" }
 }
 */
}

function CommentsChange()
{
 AskSave()
 var prm=""
 var hronly=GetVl("commentsonly")
 var a=<m:serverExec expr='D PUT^%W1PRM("MAINCHN",1) W 1' varName='PRM' varValue='prm' />
 ShowPage("&NEW=1&COMMENTSONLY="+hronly)
}

function GetIfrCmn()
{
 return document.getElementById("idcmn")
}

function GetIfrPhr()
{
 return document.getElementById("idphr")
}

function GetTblCmn()
{ 
 var ifr=GetCmnIfr()
 if (ifr==null || ifr==undefined) return null;
 var a=ifr.document.getElementById("TblCmn")
 //alert("GetTblCmn.a="+a.id)
 return a
} 

function GetTblPhr()
{ 
 var ifr=GetPhrIfr()
 if (ifr==null || ifr==undefined) return null;
 return ifr.document.getElementById("TblPhr")
} 

function GetSrcCmn()
{
 return document.getElementById("srccmnid")
}

function GetSrcPhr()
{
 return document.getElementById("srcphrid")
}

function ClearSrcCmn()
{
 var src=GetSrcCmn()
 if (src==null || src==undefined) return ;
 src.value=""
}

function GetSrcCmnVl()
{
 //alert ("GetSrcCmn="+ document.getElementById("srccmnid").value)
 var a=GetSrcCmn()
 if (a==null || a== undefined) return ""
 //alert("a.value="+a.value)
 return a.value
}

function ClearSrcPhr()
{
 var a=GetSrcPhr()
 if (a==null || a== undefined) return ""
 a.value=""
}


function GetSrcPhrVl()
{
 //alert ("GetSrcPhr="+ document.getElementById("srcphrid").value)
 var a=GetSrcPhr()
 if (a==null || a== undefined) return ""
 //alert("a.value="+U2L(a.value))
 var vl=a.value
 vl=ClearScanCode(vl)
 return vl
}

function GetGrCmn()
{
 return document.getElementById("grcmn")
}

function GetGrPhr()
{
 return document.getElementById("grphr")
}

function GetCDKV()
{
 var a=GetGrPhr()
 if (a==null || a== undefined) return ""
 return a.options[a.selectedIndex].value
}

function ClearMain()
{
 var ifrphr=GetPhrIfr()
 if (ifrphr==null || ifrphr==undefined) return;
 var a=ifrphr.document.getElementById("main")
 if (a==null || a== undefined) return
 a.selectedIndex=-1
}

function GetPrmMain()
{
  var prm="w3phred.GetOldMain"
  var a=<m:serverExec expr='W +$$GET^%W1PRM("MAIN")' varName='PRM' varValue='prm' />
}

function GetFirstMain()
{
  var prm="w3phred.GetFirstMain"
  var a=<m:serverExec expr='N A S A=$$FIRSTMAIN^W3PHRIDK S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a== "<PUSTO>" ) a = " "
  return a
}

function GetPhrIfr()
{
 return window.frames[0]
}

function GetMvIfr()
{
 return window.frames[1]
}
function GetCmnIfr()
{
 return window.frames[2]
}

function GetMain()
{
 var ifrphr=GetPhrIfr()
 if (ifrphr==null || ifrphr==undefined) return "";
 var a=ifrphr.document.getElementById("main")
 if (a==null || a== undefined) return ""
 //alert("aselind="+a.selectedIndex+"  aopt="+a.options[a.selectedIndex].value)
 if (a.selectedIndex<0) return ""
 return a.options[a.selectedIndex].value
}

function ShowPhr(jb,prm)
{
 if (typeof prm=='undefined' ) prm='';
  //alert("ShowPhr")
  var srch=ClWeb(U2L(GetSrcPhrVl()))
  if (srch=="undefined") { srch="" ; }
  if (srch==undefined) { srch="" ; }
  var kv=GetCDKV()
  if ( srch !=="" ) kv="" 
  var a="w3phridk.jsp?JB="+jb+"&CDKV="+kv+"&MAIN="+GetMain()+"&SHMV="+GetShmv()+"&SRCH="+srch+"&COMMENTSONLY="+CommentsOnly()+prm
  //alert("ShowPhr:"+a) 
  var ifrphr=GetIfrPhr()
  ifrphr.src=a
}

function ShowCmn(jb,prm)
{
 if (typeof prm=='undefined' ) prm='';
  //alert("ShowCmn")
  var srch=ClWeb(U2L(GetSrcCmnVl()))
  if (srch=="undefined") { srch="" ; }
  var to="w3phrcmn.jsp?JB="+jb+"&SRCH="+srch+"&SHMV="+GetShmv()+"&MAIN="+GetMain()+prm
  //alert("ShowCmn:"+to)
  var ifrcmn=GetIfrCmn()
  ifrcmn.src=to
}

function MainChange(jb)
{
 var prm=""
 if (AskSave())
  {
   var phr=GetPhrIfr()
   var href=phr.location.href
   prm="&SAVE="+GetPrmMain()
  }

 prm=prm+"&NEW=1"

 ShowPhr(jb,prm)
 ShowCmn(jb,"")
}

function AskSave(Z)
{
 if ( !Chn()) return false 
 ClearChn()
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv) { SavePhr(true); return true }
 return false
}

function SaveExit()
{
 SavePhr(1)
 BackBO(false)
}

function SavePhr(prmsg)
{
 ClearChn()
 var mn=<m:serverExec expr='N MN S MN=$$GET^%W1PRM("MAIN") W +MN' />
 //alert("mn="+mn)
 var nomust="NO"
 var vlmust=GetVl("must",GetPhrIfr())
 //alert("vlmust="+vlmust) 
 if ( vlmust == '1' ) nomust=""
 mn=mn+";"+nomust
 //alert("mn="+mn)
 var a=<m:serverExec expr='D SAVE^W3PHRIDK(MAIN) W 1' varName="MAIN" varValue="mn" />
 if (typeof prmsg=="undefined") return a;
 if ( +prmsg == 1 ) prmsg=true
 if (!prmsg) return a;
 MsgA("DONE")
 return a;
}

function DelPhr(prmsg)
{
 ClearChn()
 var mn=<m:serverExec expr='N MN S MN=$$GET^%W1PRM("MAIN") W +MN' />
 var del=confirm(Txt4Msg("AREYOUSURE"))
 if (!del) return
 //alert("mn="+mn)
 var a=<m:serverExec expr='D DEL^W3PHRIDK(MAIN) W 1' varName="MAIN" varValue="mn" />
 MsgA("DONE")

 var srch =ClWeb(U2L(GetSrcPhrVl()))
 var a="w3phridk.jsp?JB="+GetJB()+"&CDKV="+GetCDKV()+"&MAIN="+GetFirstMain()+"&SHMV="+GetShmv()+"&SRCH="+srch+"&COMMENTSONLY="+CommentsOnly()+"&NEW=1"
 //alert("a="+a)
 var ifrphr=GetIfrPhr()
 ifrphr.src=a

 setTimeout(function(){ShowCmn(GetJB())},500)

 return a;
}

function Back()
{
 BackBO(true)
 ClearChn()
}

function NewView(jb)
{ //790 
 //alert("NewView")
 AskSave()
 ClearMain()

 ShowPage("&NEW=1")
}

function SetChn()
{
 setCookie("PHRCHN"+GetJB(),"1",1)
}

function ClearChn()
{
 setCookie("PHRCHN"+GetJB(),"0",0)
}

function Chn()
{
 var a=getCookie("PHRCHN"+GetJB())
 if ( a == undefined || a == null ) return false
 if ( +a == 1 ) return true
 return false
}

function OnUnload()
{
 var prm=""
 var a=<m:serverExec expr='D GL^W3PHRIDK K @GL W 1' varName='PRM' varValue='prm' />
}
</script>

</head>


<body onUnload='OnUnload()' >
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))_" - "_$$CAPTION^W3PHRIDK' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <m:if expr='+$$GRADD^W3PHRIDK=0' > 
  <td width="17%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTGR S FIRSTGR="PHR" D GROUP^W3PHRIDK K FIRSTGR' />
  </td>
  </m:if>

  <td width="33%">
   <input type="text" id="srcphrid" maxlength="14" size="14" onFocus="this.select()"/>
   <input type="button" id="srcsbm" value="<m:out expr='$S($$GRADD^W3PHRIDK:$$^%W1DICT("SEARCHITEMSGROUP"),1:$$^%W1DICT("SEARCHITEM"))' />" onClick="NewView(GetJB())" />
  </td>

  <m:if expr='+$$GRADD^W3PHRIDK' > 
  <td width="17%" >
   &nbsp;
  </td>
  </m:if>

  <td width="33%">
   <input type="text" id="srccmnid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHCOMMENT")' />" onClick="ShowCmn(GetJB())" />
  </td>
 </tr> 

 <tr><td colspan="2"><m:out expr='$$^%W1DICT("SHOWITCMNTONLY")' />&nbsp;<input type='checkbox' id='commentsonly' onChange='CommentsChange()' /></td>
 </tr>

</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="48%"><iframe width="100%" height="100%" src="w3phridk.jsp?JB=<m:out expr='$G(JB)' />&CDKV=ALL&SRCH=&NEW=1&MAIN=<m:out expr='$G(%ARG("MAIN"))' />" name="phr" id="idphr" ></iframe></td>
  <td width="6%"><iframe width="100%" height="100%" src="w3phrmv.jsp?JB=<m:out expr='$G(JB)' />" name="mv" id="idmv" ></iframe></td>
  <td width="46%"><iframe width="100%" height="100%" src="w3phrcmn.jsp?JB=<m:out expr='$G(JB)' />&SRCH=&NEW=1" name="cmn" id="idcmn" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




