<html>
<title>Create & update "set-items" table</title>
<!-- ---------------- w3seted.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCVR")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS,^%W1ARG I $G(%ARG("FIRST")) D INIT^W3SETIDK' />
<m:exec expr='D:$G(%ARG("SETKIND")) PUT^%W1PRM("SETKIND",%ARG("SETKIND"))' /> 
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
 AskSave()
 SetChn()

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB-S",hrf)
 //var to="w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&NEWSET=1"
 to=HrefWithoutPrmS(hrf,"&NEWSET")
 to=to+"&NEWSET=1"
 //alert("to="+to)
 self.location.replace(to)
}

function NewShow()
{
 var cd=GetVl("newsetcd")
 var nm=GetVl("newsetnm")
 var prm=cd+";"+U2L(nm);
 var a=<m:serverExec expr='W $$NEWSET^W3SETIDK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("NewShow.a="+a)
 if (a==-1) {MsgA("ENTERCODE"); GetId("newsetcd").focus();return;}
 if (a==-2) {MsgA("ENTERNAME"); GetId("newsetnm").focus(); return;}
 if (a==-3) {MsgA("CODEEXIST"); GetId("newsetcd").select(); return;}

 setCookie("W3NEWSET"+GetJB(),cd,1)
 //var to="w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&NEWSET=0&SET="+cd+"&FIRST=1"
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&NEWSET")
 hrf=HrefWithoutPrmS(hrf,"&SET")
 to=hrf+"&NEWSET=0&SET="+cd+"&FIRST=1"
 //alert("to="+to)
 self.location.replace(to)
}

function CancelNewSet()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&NEWSET")
 self.location.replace(hrf)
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
   sqn=+sqn+(+qn)
  }

  var qnmax=GetSetId("qnmax").value

  if (sqn > parseInt(qnmax) && parseInt(qnmax)>0 && qnmax.indexOf(">")<0 && qnmax.indexOf("^")<0 )
   {
     MsgA("QNTOOMUCH"); el.value=0;el.focus();el.select();return;
   }
}

function Save(Show,NoReload)
{
 //--- 915
 if (typeof Show == 'undefined' ) Show=true
 if (typeof NoReload == 'undefined' ) NoReload=0
 var tb=GetTblSet()
 if (tb == null || tb == undefined ) return;
 ClearChn()
 var rowcng;
 var code,nm,mh;
 var nme,mhe
 //alert("tb.rows="+tb.rows.length)
 var VL;
 var qn
 var sqn=0,qnmax=0

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=GetCdI(i)
   //alert("code="+code)
   if (code<0) continue; 

   nme=GetSetId("name"+code)
   //alert("nme="+nme.innerHTML)
   if (nme==null || nme == undefined ) continue;
   nm=nme.innerHTML
   //alert("nm="+nm)
   //if (nm.length=0 ) continue;

   mhe=GetSetId("mhset"+code)
   if (mhe===null || mhe === undefined ) continue;
   mh=ClearNmb(mhe.value)  
   //alert("mh="+mh)

   qn=1
   <m:if expr='$$SETKIND^W3SETIDK=1' >
    qne=GetSetId("qnset"+code)
    //alert("qn="+qne.value)
    if (qne===null || qne === undefined ) continue;
    qn=qne.value //+ClearNmb(qne.value)   // *** LEV 16/01/17
    sqn=+sqn+(+qn)
   </m:if>

   prm=code+";"+ClWeb(nm)+";"+mh+";"+qn;
   //alert("prm="+prm);
   a=<m:serverExec expr='W $$SAVE^W3SETIDK(PRM)' varName='PRM' varValue='prm' /> 
  } //-- for

  var qnmaxid=GetSetId("qnmax")
  if ( qnmaxid !== null && qnmaxid !== undefined )
  {
   qnmax=qnmaxid.value
   
   //alert("sqn="+sqn+"  qnmax="+qnmax)
   if (sqn > parseInt(qnmax) && parseInt(qnmax) > 0 )
   {
     MsgA("QNTOOMUCH"); return;
   }
  }

 if (!NoReload) // from w3setidk.Swap
 {
  var aa=""
  var nmset=GetSetId("nmset").value
  var prm=ClWeb(nmset)+";"+qnmax
  a=<m:serverExec expr='W $$SAVEND^W3SETIDK(PRM)' varName='PRM' varValue='prm' /> 
  if ( Show )
  {
   MsgA("SAVED")
   ShowPage()
  }
 }
}

function Confirm(oper)
{
 var prm="w3seted.Confirm"
 var name=<m:serverExec expr='N SET S SET=$$GET^%W1PRM("SET") S A=$$NMSET^W3SETIDK(SET) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( name == '<PUSTO>' ) name =" "
 var Set=GetPrmSET()
 if ( isNaN(Set) ) { MsgA("SETNUMBERISWRONG") ; return false }
 if ( Set == "" ) return false
 if ( +Set == 0 ) return false

 var txt=Txt4Msg("SAVESET",GetPrmSET()+";"+name)
 //alert("Confirm:"+txt)
 var a=confirm(txt)
 return a
}


function ShowPage(First)
 {
  if (typeof First == 'undefined' ) First = '1'
  //alert("ShowPage: first="+First )
  setTimeout(function() {ShowSet(GetSET(),First)},100) 
  var tmo=setTimeout(function(){ShowPrt(GetKV())},500)
 }

function GetCdI(i)
{ 
 var tb=GetTblSet()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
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
  if (typeof First=='undefined')  First='0';
  var ifrset=document.getElementById("idset")
  var to="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+VL+"&SHMV="+GetShmv()+"&FIRST="+First+"&NEWSET=<m:out expr='$G(%ARG("NEWSET"))' />"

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
  
  if ( VL.substr(0,1) == "&" ) VL=VL.substr(1)
  if ( !isNaN(VL) && VL !== "" ) 
  {
   VL=CdSuper(VL)
   GetId("srcid").value=VL
  }

  VL=U2L(VL)
  //alert("VL="+VL)
  var ifrprt=document.getElementById("idprt")
  var kv=GetKV()
  if ( VL !== "" ) kv=""
  ifrprt.src="w3kvprt.jsp?JB=<m:out expr='JB' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+kv+"&SET="+GetSET()+"&SRCH="+VL+"&SHMV="+GetShmv()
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
 var first='<m:out expr='+$G(%ARG("FIRST"))' />'
 ShowPage(first)

 <m:if expr='$G(%ARG("NEWSET"))'>
  FocSelTO("newsetnm")
 </m:if>

}

function UnLoad()
{
 /*
 var prm="w3seted.OnUnload;"
 var a=<m:serverExec expr='D CLR^W3SETIDK W 1' varName='PRM' varValue='prm' />
 */
}
</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()" >
<div align="center" >

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
  <m:if expr='$$SETKIND^W3SETIDK=1'>
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SETITEMSTABLE")' />
  </m:if>
  <m:if expr='$$SETKIND^W3SETIDK=2'>
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SETREPORTTABLE")' />
  </m:if>
  <m:if expr='$$SETKIND^W3SETIDK=3'>
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SETSALETABLE")' />
  </m:if>
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <m:if expr='+$G(%ARG("NEWSET"))=0' >
 <tr>
  <td width="30%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <b><m:out expr='$$^%W1DICT("SET")' /></b>&nbsp;
   <m:exec expr='N FIRSTSET S FIRSTSET=1 D SET^W3SETIDK K FIRSTSET' />
  </td>
  <td width="10%"><input type="button" value="<m:out expr='$$^%W1DICT("NEWSET")' />" onClick="NewSet()" /></td>
  <td width="10%">&nbsp;
  </td>
  <td width="10%">&nbsp;</td>
  <td width="20%">
   <m:exec expr='N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3SETIDK K FIRSTGR' />
  </td>
  <td>
   <input type="text" id="srcid" maxlength="14" size="14" onKeyPress="KeyPress(this.value,event)" onFocus="this.select()"/>
   <input type="button" id="srcsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCH")' />" onClick="Search()" />
  </td>
 </tr> 
 </m:if>

  <m:if expr='+$G(%ARG("NEWSET"))' >
  <tr>
   <td width="15%"><m:out expr='$$^%W1DICT("SETCODE")' />&nbsp;<input type="text" id="newsetcd" value="<m:out expr='$O(@$$GLSET^W3SETIDK@(999999),-1)+1' />" size="2" onClick="this.select()" ></td>
   <td width="<m:out expr='$S($$1024^W4WDSCR:38,1:25)' />%"><m:out expr='$$^%W1DICT("SETNAME")' />&nbsp;<input type="text" id="newsetnm" size="20" dir="m:out expr='$$^%W1DIR' />" >
   &nbsp;<input type="button" id="newsetsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="NewShow()" style="color:green" ></td>
   <td>
    &nbsp;<input type="button" id="cancelnewset" value="<m:out expr='$$^%W1DICT("CANCEL")' />" onClick="CancelNewSet()" style="color:red" ></td>
   </td>
   <td >&nbsp;</td>
  </tr>
  </m:if>
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
 <td width="<m:out expr='$$WD1^W3SETIDK' />"><iframe style="width:100%;height:100%" src="w3setidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET=<m:out expr='+$G(%ARG("SET"))' />&NEWSET=<m:out expr='$G(%ARG("NEWSET"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="set" id="idset" ></iframe></td>
 <td width="<m:out expr='$$WD2^W3SETIDK' />"><iframe style="width:100%;height:100%" src="w3setmv.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mv" id="idmv" ></iframe></td>
 <td width="<m:out expr='$$WD3^W3SETIDK' />">
    <iframe style="width:100%;height:100%"
 src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV=ALL&SRCH=&NEWSET=<m:out expr='$G(%ARG("NEWSET"))'/>&SET=0&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




