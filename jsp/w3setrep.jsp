<html>
<title>Create & update "set-report" table</title>
<!-- ---------------- w3setrep.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='K MSD D ^%W1ARG I $G(%ARG("NEWPAGE")) K JB,%ARG("JB") K %ARG("NEWPAGE")' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCVR")' />
</m:if>
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='D ^W3CSS' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>
<m:exec expr='D CLRNMB^%W1JS' />


var cnt=0
function AddCnt()
{ cnt=cnt+1; }

function NewSet()
{
 SetChn()
 self.location.replace("w3setrep.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&NEWSET=1")
}

function NewShow()
{
 var cd=GetVl("newsetcd")
 var nm=GetVl("newsetnm")
 var prm=cd+";"+U2L(nm);
 var a=<m:serverExec expr='W $$NEWSET^W3SETREP(PRM)' varName='PRM' varValue='prm' />
 if (a==-1) {MsgA("ENTERCODE"); return;}
 if (a==-2) {MsgA("ENTERNAME"); return;}
 if (a==-3) {MsgA("CODEEXIST"); return;}
 self.location.replace("w3seted.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&NEWSET=0")
}

function DelSet()
{
 var curset=GetId("grset")
 if (curset == undefined || curset == null ) return ;
 var cursetnm=curset.options[curset.selectedIndex].text
 var del=confirm(Txt4Msg("DELETESET")+" "+cursetnm)
 if (!del) return;
 var prm=GetSET()+""
 var a=<m:serverExec expr='W $$DELSET^W3SETIDK(PRM)' varName='PRM' varValue='prm' /> 
 self.location.replace("w3seted.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&NEWSET=0")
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

function GetSetId(ID)
{
 return self.set.document.getElementById(ID)
}

function TestQn(el)
{ 
 SetChn()
 var tb=GetTblSet()
 if (tb == null || tb == undefined ) return;
 var code
 var sqn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=GetCdI(i)
   if (code<0) continue; 
   qne=GetSetId("qnset"+code)
   if (qne===null || qne === undefined ) continue;
   qn=+qne.value  
   if ( isNaN(qn)) continue;
   sqn=sqn+qn
  }

  var qnmax=parseInt(GetSetId("qnmax").value)
  if (sqn > qnmax )
   {
     MsgA("QNTOOMUCH"); el.value=0;el.focus();el.select();return;
   }
}

function Save(Show,NoReload)
{
 //--- 915
 if (typeof Show == 'undefined' ) Show=0
 if (typeof NoReload == 'undefined' ) NoReload=0
 var tb=GetTblSet()
 if (tb == null || tb == undefined ) return;
 ClearChn()
 var rowcng;
 var code,nm,mh;
 var nme,mhe
 //alert("tb.rows="+tb.rows.length)
 var VL;
 var sqn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=GetCdI(i)
   //alert("code="+code)
   if (code<0) continue; 
    nme=GetSetId("name"+code)
    //alert("nme="+nme.innerHTML)
    if (nme==null || nme == undefined ) continue;
    nm=nme.innerHTML
   //if (nm.length=0 ) continue;

   mhe=GetSetId("mhset"+code)
   if (mhe===null || mhe === undefined ) continue;
   mh=ClearNmb(mhe.value)  
   //alert("mh="+mh)

   qne=GetSetId("qnset"+code)
   //alert("qn="+qne.value)
   if (qne===null || qne === undefined ) continue;
   qn=+ClearNmb(qne.value)  
   sqn=sqn+qn

   prm=code+";"+ClWeb(nm)+";"+mh+";"+qn;
   //alert("prm="+prm);
   a=<m:serverExec expr='W $$SAVE^W3SETIDK(PRM)' varName='PRM' varValue='prm' /> 
  } //-- for

  var qnmax=GetSetId("qnmax").value
  if (sqn > parseInt(qnmax) && parseInt(qnmax) > 0 )
   {
     MsgA("QNTOOMUCH"); return;
   }

 if (!NoReload) // from w3setidk.Swap
 {
  var aa=""
  var nmset=GetSetId("nmset").value
  var prm=ClWeb(nmset)+";"+qnmax
  a=<m:serverExec expr='W $$SAVEND^W3SETIDK(PRM)' varName='PRM' varValue='prm' /> 
  MsgA("SAVED")
  ShowPage()
 }
}

function Confirm(oper)
{
 var prm="w3seted.Confirm"
 var name=<m:serverExec expr='N SET S SET=$$GET^%W1PRM("SET") S A=$$NMSET^W3SETIDK(SET) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name =" "
 var txt=Txt4Msg("SAVESET",GetPrmSET()+";"+name)
 //alert("Confirm:"+txt)
 var a=confirm(txt)
 return a
}


function ShowPage(First)
 {
  if (typeof First == 'undefined' ) First = 1
  //alert("ShowPage: first="+First )
  ShowSet(GetSET(),First)
  var tmo=setTimeout(function(){ShowPrt(GetKV())},1000)
 }

function GetCdI(i)
{ 
 var tb=GetTblSet()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[0];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function GetTblSet()
{
  return GetSetId("TblSet")
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 return GetVl("grprt")
}

function GetSET()
{
 //alert("GetSET")
 var grset=GetVl("grset")
 return grset
}

function GetPrmSET()
{
 var prm="w3seted.GetPrmSET"
 var a=<m:serverExec expr='W +$$GET^%W1PRM("SET")' varName='PRM' varValue='prm' />
 return a
}

function ShowSet(VL,First)
{
  //alert("VL="+VL)
  if (typeof First=='undefined')  First=0;
  var ifrset=document.getElementById("idset")
  var to="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+VL+"&SHMV="+GetShmv()+"&FIRST="+First+"&NEWSET=<m:out expr='$G(%ARG("NEWSET"))' />"
  //alert("to="+to)
  ifrset.src=to
}

function ShowPrt(VL)
{
  //alert("KV="+VL+" SET="+GetSET())
  var ifrprt=document.getElementById("idprt")
  ClearSrc()
  var to="w3kvprt.jsp?JB=<m:out expr='JB' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+VL+"&SET="+GetSET()+"&SRCH=&SHMV="+GetShmv()+"&NEWSET=<m:out expr='$G(%ARG("NEWSET"))' />"
  //alert("ShowPrt : to="+to)
  ifrprt.src=to
}

function Search()
{
  var VL=GetSRCH()
  if (VL==null || VL==undefined) return;
  VL=U2L(VL)
  //alert("VL="+VL)
  var ifrprt=document.getElementById("idprt")
  ifrprt.src="w3kvprt.jsp?JB=<m:out expr='JB' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+GetKV()+"&SET="+GetSET()+"&SRCH="+VL+"&SHMV="+GetShmv()
}

function SetChn()
{
 setCookie("SETCHN"+GetJB(),"1",1)
}

function ClearChn()
{
 setCookie("SETCHN"+GetJB(),"0",0)
}

function Chn()
{
 var a=getCookie("SETCHN"+GetJB())
 if ( a == undefined || a == null ) return false
 if ( +a == 1 ) return true
 return false
}

function OnLoad()
{
 ShowPage()
}

</script>
</head>

<body onLoad="OnLoad()">
<div align="center" >

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SETITEMSTABLE")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <m:if expr='+$G(%ARG("NEWSET"))=0' >
 <tr>
  <td width="<m:out expr='$S($$GET^%W1PRM("PR800"):"35%",1:"30%")' />" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <b><m:out expr='$$^%W1DICT("SET")' /></b>&nbsp;
   <m:exec expr='N FIRSTSET S FIRSTSET=1 D SET^W3SETIDK K FIRSTSET' />
  </td>
  <td width="10%"><input type="button" value="<m:out expr='$$^%W1DICT("NEWSET")' />" onClick="NewSet()" /></td>
  <td width="10%">&nbsp;
  <!--
   <input type="button" value="<m:out expr='$$^%W1DICT("DELSET")' />" onClick="DelSet()" />
  -->
  </td>
  <m:if expr='+$$GET^%W1PRM("PR800")=0' >
  <td width="10%">&nbsp;</td>
  </m:if>
  <m:if expr='+$$GET^%W1PRM("PR800")' >
  <td width="5%">&nbsp;</td>
  </m:if>
  <td width="20%">
   <m:exec expr='N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3SETIDK K FIRSTGR' />
  </td>
  <td>
   <input type="text" id="srcid" maxlength="10" size="10"/>
   <input type="button" id="srcsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCH")' />" onClick="Search()" />
  </td>
 </tr> 
 </m:if>

  <m:if expr='+$G(%ARG("NEWSET"))' >
  <tr>
   <td><m:out expr='$$^%W1DICT("SETCODE")' />&nbsp;<input type="text" id="newsetcd" value="<m:out expr='$O(@$$^W3GL("P1SETA")@(999999),-1)+1' />" size="2" ></td>
   <td><m:out expr='$$^%W1DICT("SETNAME")' />&nbsp;<input type="text" id="newsetnm" size="20" dir="m:out expr='$$^%W1DIR' />" >
   &nbsp;<input type="button" id="newsetsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="NewShow()" ></td>
   <td colspan="2">&nbsp;</td>
  </tr>
  </m:if>
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
 <td width="52%"><iframe style="width:100%;height:100%" src="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET=0&NEWSET=<m:out expr='$G(%ARG("NEWSET"))' />" name="set" id="idset" ></iframe></td>
 <td width="8%"><iframe style="width:100%;height:100%" src="w3setmv.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET=<m:out expr='$$FIRSTGR^W3SETIDK' />" name="mv" id="idmv" ></iframe></td>
 <td width="40%">
    <iframe style="width:100%;height:100%"
 src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV=ALL&SRCH=&NEWSET=<m:out expr='$G(%ARG("NEWSET"))'/>&SET=0" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




