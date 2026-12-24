<html>
<title>Create & update busyness-lunch table</title>
<!-- ---------------- w3treeed.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3TREE")' />
</m:if>
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='N SUGA S SUGA=$S($G(%ARG("EZT")):"T",1:"A") D PUT^%W1PRM("SUGA",SUGA) D ^W3CSS,^W3TREE K ^[$$^W3MAIN]TMPMHQ($$^%W1JB)' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

var cnt=0
function AddCnt()
{ cnt=cnt+1; }

function TreeChange()
{
 AskSave()
 var prm=""
 //alert(1)
 self.location.replace("w3treeed.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&TREEONLY="+TreeOnly()+"&EZT=<m:out expr='$$GETP^%W1PRM("SUGA")="T"'/>&SEARCHTREE="+ClWeb(U2L(GetSearchTree())))
 //alert(2)
}

function AskSave()
{
 if (Chn())
 {
  ClearChn()
  var sv=Confirm("SAVE")
  if (sv) { Save() }
 }
 ClearChn()
} 

function TreeOnly()
{
 var tre=document.getElementById("treeonly")
 if (tre==null || tre == 'undefined') return 0 ;
 if (tre.checked) return 1;
 return 0;
}

function GetSearchTree()
{
 var a=GetId("srctrid")
 if (a==null) return ""
 if (a==undefined) return ""
 var vl=a.value
 vl=ClearScanCode(vl)
 return vl
}

function GetTreeId(ID)
{
 return self.tree.document.getElementById(ID)
}

function ChnQn(Parent,Cd,Vl)
{
  var prm="w3treed.ChnQn;"+Parent+";"+Cd+";"+Vl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETQN^W3TREIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function ChnMh(Parent,Cd,Vl)
{
  var prm="w3treeed.ChnMh;"+Parent+";"+Cd+";"+Vl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETMH^W3TREIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function Save(Show)
{
  var hdtbl=GetId("hdtbl",parent.parent.hd)
  if ( hdtbl !== null && hdtbl !== undefined ) hdtbl.style.display=""

  var prm="w3treed.Save"
  a=<m:serverExec expr='W $$SAVE^W3TREIDK(PRM)' varName='PRM' varValue='prm' /> 
  ClearChn()
  MsgA("SAVED")
}

function Confirm(oper)
{
 var main=GetPrmParent()
 var prm="w3ptsed.ConfirmDelete"
 var name=<m:serverExec expr='N PRT S PRT=$$GET^%W1PRM("PARENT") S A=$$SHEM^W4P(PRT) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name =" "
 if ( oper == "DEL" )
 {
  var a=confirm(Txt4Msg("AREYOUSURETODELETELUNCH",main+";"+name))
 }
 if ( oper == "SAVE" )
 {
  var a=confirm(Txt4Msg("SAVELUNCH",main+";"+name))
 }
 return a
}

function DelTree()
{
 //--- 915
  if ( !Confirm("DEL") ) return ;
  //alert("Deltree")
  var prm="w3treed.DelTree"
  a=<m:serverExec expr='W $$DEL^W3TREIDK(PRM)' varName='PRM' varValue='prm' /> 
  ClearChn()
  parent.location.reload()

  var ppd=parent.parent.hd
  if ( ppd !== null && ppd !== undefined ) ppd.location.reload()
}

function PrintTree()
{
 self.tree.print()
}

function GetCdI(i)
{ 
 var tb=GetTblTree()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[0];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function GetTblTree()
{
  return GetTreeId("TblTree")
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetSrch()
{
 var src=GetSrcId()
 if (src==null || src == undefined) return "";
 return src.value;
}

function GetParent()
{
 return GetVl("parent")
}

function GetPrmParent()
{
 var prm="w3treeed.GetPrmParent"
 var a=<m:serverExec expr='W +$$GET^%W1PRM("PARENT")' varName='PRM' varValue='prm' />
 return a
}

function ShowCont()
{
 setTimeout(function(){ShowTree(0)},200)
}

function ShowTree(First,Prm)
{
  var cont=GetId("showcont")
  if (cont.checked) content=1;
  else content=0;
  //alert("content="+content)
  if (typeof First=='undefined')  First=0;
  if (typeof Prm=='undefined')  Prm="";
  var ifrtree=document.getElementById("idtree")
  var to="w3treeidk.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT="+GetParent()+"&SHMV="+GetShmv()+"&FIRST="+First+"&CONTENT="+content+"&TREEONLY="+TreeOnly()+"&SEARCHTREE="+ClWeb(U2L(GetSearchTree()))+Prm
  //alert("to="+to)
  ifrtree.src=to
}

function ShowSet(CS,prm)
{
  if (typeof CS == 'undefined' ) CS=1;
  if (typeof prm == 'undefined' ) prm=""
  var ifrset=document.getElementById("idset")
  if (CS==1) ClearSrc()
  var to="w3set.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT="+GetParent()+"&SRCH="+ClWeb(U2L(GetSrch()))+"&SHMV="+GetShmv()+prm
  //alert("to="+to)
  ifrset.src=to
}

function Search()
{
 ShowSet(0)
}

function SearchTree()
{
 TreeChange()
}

function CreateSet()
{
 var to="w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&SETKIND=1&FIRST=1&TREE=1"
 to=to+"&SET="+GetVl("srcid")
 setCookie("RELOAD"+GetJB(),"1",1)
 var hrf=parent.location.href
 PutHrf("HRFB-S",hrf)
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function OnLoad()
{
  //GetId("showcont").checked=""
  //alert("LOAD=1")
  ShowTree(1)
}

function OnUnload()
{
  var prm="w3treees.OnUnload"
  var a=<m:serverExec expr='K ^[$$^W3MAIN]TMPEZ($$^%W1JB) W 1' varName='PRM' varValue='prm'  />
}

function SetChn()
{
 setCookie("TRECHN"+GetJB(),"1",1)
}

function ClearChn()
{
 setCookie("TRECHN"+GetJB(),"0",0)
}

function Chn()
{
 var a=getCookie("TRECHN"+GetJB())
 if ( a == undefined || a == null ) return false
 if ( +a == 1 ) return true
 return false
}

</script>
</head>

<body onLoad="OnLoad()">
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$TABLENAME^W3TREE' />
  </td>
 </tr> 
</table>

<m:if expr='($$^W4TABLET=2)=0'>
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr style="font-size:<m:out expr="$$^W3FSZ(11)" />" >
  <td width="45%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTREE S FIRSTREE=1 D TREE^W3TREIDK K FIRSTREE' />
  </td>
  <td width="20%">
   <input type="text" id="srctrid" value="<m:out expr='$$H2U^%L1FRM($$INVH^%L1FRM($G(%ARG("SEARCHTREE"))))' />" maxlength="10" size="10" onFocus="this.select()"/>
   <input type="button" id="srctrsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCHLUNCH")' />" onClick="SearchTree()" onFocus="this.select()"/>
  </td>
  <td>
   <input type="text" id="srcid" value="" maxlength="10" size="10" onFocus="this.select()"/>
   <input type="button" id="srcsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCHSET")' />" onClick="Search()" onFocus="this.select()"/>
  </td>

  <td> 
   <input type="button" id="crset" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("CREATEORUPDATESET")' />" onClick="CreateSet()" />
  </td>
 </tr> 

 <tr><td><m:out expr='$$^%W1DICT("SHOWLUNCHSONLY")' />&nbsp;<input type='checkbox' id='treeonly' onChange='TreeChange()' <m:out expr='$S($G(%ARG("TREEONLY")):"checked=""checked""",1:"")' /> /></td>
  <td><m:out expr='$$^%W1DICT("SHOWSETCONTENT")' />
  <input type="checkbox" id="showcont" onClick="ShowCont()" checked="checked" /> </td>
  <td>&nbsp;</td>
 </tr>
</table>
</m:if>


<m:if expr='$$^W4TABLET=2'>
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr style="font-size:<m:out expr="$$^W3FSZ(11)" />" >
  <td colspan="4" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTREE S FIRSTREE=1 D TREE^W3TREIDK K FIRSTREE' />
  </td>
 </tr>

 <tr>
  <td width="40%">
   <input type="text" id="srctrid" value="<m:out expr='$$H2U^%L1FRM($$INVH^%L1FRM($G(%ARG("SEARCHTREE"))))' />" maxlength="10" size="10" onFocus="this.select()"/>
   <input type="button" id="srctrsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCHLUNCH")' />" onClick="SearchTree()" onFocus="this.select()"/>
  </td>
  <td width="10%">&nbsp</td>
  <td colspan="2">
   <input type="text" id="srcid" value="" maxlength="10" size="10" onFocus="this.select()"/>
   <input type="button" id="srcsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCHSET")' />" onClick="Search()" onFocus="this.select()"/>
  </td>
 </tr> 
 
 <tr>
  <td>
   <input type="button" id="crset" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("CREATEORUPDATESET")' />" onClick="CreateSet()" />
  </td>

  <td colspan="2"><m:out expr='$$^%W1DICT("SHOWLUNCHSONLY")' />&nbsp;<input type='checkbox' id='treeonly' onChange='TreeChange()' <m:out expr='$S($G(%ARG("TREEONLY")):"checked=""checked""",1:"")' /> /></td>
  <td><m:out expr='$$^%W1DICT("SHOWSETCONTENT")' />
   <input type="checkbox" id="showcont" onClick="ShowCont()" checked="checked" />
  </td>
  <td>&nbsp;</td>
 </tr>
</table>
</m:if>


<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="46%"><iframe style="width:100%;height:100%" src="w3treeidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT=0&TREEONLY=0' />" name="tree" id="idtree" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w3treemv.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT=0" name="mv" id="idmv" ></iframe></td>
  <td width="45%"><iframe style="width:100%;height:100%" src="w3set.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&PARENT=0&SRCH=" name="set" id="idset" ></iframe></td>
 </tr>
</table>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>




