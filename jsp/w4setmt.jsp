<html>
<title>Create & update "set-items" table</title>
<!-- ---------------- w4setmt.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4SETMT")' />
</m:if>
<m:exec expr='D ^W3CSS,^%W1ARG I $G(%ARG("FIRST")) D INIT^W4SETMIK' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

<m:exec expr='D CLRNMB^%W1JS' />


var cnt=0
function AddCnt()
{ cnt=cnt+1; }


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

function Save(Show,NoReload)
{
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
 var qn,qnid
 var sqn=0,qnmax=0

 var prm="w4setmt.Save"
 a=<m:serverExec expr='K @$$GLSET^W4SETMIK W 1' varName='PRM' varValue='prm' /> 

 for ( var i=1; i<tb.rows.length ; i++)
 {
   code=GetCdI(i)

   qnid=GetSetId("qnset"+code)
   qn=0
   if ( qnid !== null && qnid !== undefined ) qn=qnid.value
   prm=code+";"+qn
   //alert("prm="+prm);
   a=<m:serverExec expr='W $$SAVE^W4SETMIK(PRM)' varName='PRM' varValue='prm' /> 
   //alert("a="+a)
 } //-- for

 MsgA("SAVED") 
}

function ShowPage(First)
 {
  if (typeof First == 'undefined' ) First = '1'
  //alert("ShowPage: first="+First )
  ShowSet(First)
  var tmo=setTimeout(function(){ShowPrt(GetKV())},500)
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

function ShowSet(VL,First)
{
  //alert("VL="+VL)
  if (typeof First=='undefined')  First='0';
  var ifrset=document.getElementById("idset")
  var to="w4setmtik.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET="+VL+"&SHMV="+GetShmv()+"&FIRST="+First
  //alert("ShowSet.to="+to)
 
  ifrset.src=to
}

function ShowPrt(VL)
{
  //alert("KV="+VL+" )
  var ifrprt=document.getElementById("idprt")
  ClearSrc()
  var to="w3kvprt.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+VL+"&SRCH=&MEAT=1&SHMV="+GetShmv()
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
  var kv=GetKV()
  if ( VL !== "" ) kv=""
  ifrprt.src="w3kvprt.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&MEAT=1&KV="+kv+"&SRCH="+VL+"&SHMV="+GetShmv()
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

}

function UnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()" >
<div align="center" >

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT($$HD^W4SETMIK)' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="<m:out expr='$S($$GET^%W1PRM("PR800"):"35%",1:"30%")' />" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
     &nbsp;
  </td>
  <td width="10%">&nbsp;</td>
  <td width="10%">&nbsp;
  </td>
  <m:if expr='+$$GET^%W1PRM("PR800")=0' >
  <td width="10%">&nbsp;</td>
  </m:if>
  <m:if expr='+$$GET^%W1PRM("PR800")' >
  <td width="5%">&nbsp;</td>
  </m:if>
  <td width="20%">
   <m:exec expr='N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W4SETMIK K FIRSTGR' />
  </td>
  <td>
   <input type="text" id="srcid" maxlength="10" size="10" onFocus="this.select()" />
   <input type="button" id="srcsbm" style="font-size:<m:out expr='$$^W3FSZ(12)' />" value="<m:out expr='$$^%W1DICT("SEARCH")' />" onClick="Search()" />
  </td>
 </tr> 

</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
 <td width="51%"><iframe style="width:100%;height:100%" src="w4setmtik.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SET=<m:out expr='+$G(%ARG("SET"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="set" id="idset" ></iframe></td>
 <td width="9%"><iframe style="width:100%;height:100%" src="w4setmtmv.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mv" id="idmv" ></iframe></td>
 <td width="40%">
    <iframe style="width:100%;height:100%"
      src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV=ALL&SRCH=&MEAT=1&FIRST=<m:out expr='$G(%ARG("FIRST"))' />&SHOW=0" name="prt" id="idprt" >
    </iframe>
 </td>
 </tr>
</table>

</m:session>
</body>
</html>




