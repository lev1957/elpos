<html>
<title>Create & update "supplier-items price list" table</title>
<!-- ---------------- w4spkmh.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D ^W3CSS I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='S MSD=$$GETP^%W1PRM("MSD")' />
<head>

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3calc.jsp" %>

function ClearChn()
{
  setCookie("CHNSPKMH"+GetJB(),"0",0)
}


function Par2Tmp(spk)
{
  var prm="w4spkmh.Par2Tmp;"+spk ;
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PAR2TMP^W4SPKMH(PRM) W 1' varName='PRM' varValue='prm' />;
}

function AskSave(stam)
 {
    var chnspk=getCookie("CHNSPKMH"+GetJB())
    ClearChn()
    var spk=GetSPK()
    if ( +chnspk == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        Par2Tmp(spk) //???
        return;
      }

     Save()
     return
    }

    Par2Tmp(spk)
 }

function Save()
{
 ClearChn()
 var prm="w4spkmh.Save;"+GetSPK()
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4SPKMH(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}

function DelSpP()
{
 ClearChn()
 var del=confirm(Txt4Msg("AREYOUSURE"))
 if (!del) return

 var spk=GetSPK()
 var a=<m:serverExec expr='D DEL^W4SPKMH(SPK) W 1' varName="SPK" varValue="spk" />
 MsgA("DONE")
 PageReload()
}

function SupplierPrice(codp,vl,pr)
{
 //alert("codp="+codp+" vl="+vl+" pr="+pr)
 var prm="w4spkmh.SupplierPrice;"+codp+";"+vl+";"+pr
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETMH^W4SPKMH(PRM) W 1' varName='PRM' varValue='prm' />
 setCookie("CHNSPKMH"+GetJB(),'1','1')
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 return document.getElementById("grprt").value
}

function GetSPK()
{
 var a=document.getElementById("spk").value
 if ( a== "" )
 {
  a="<m:out expr='$$FIRSTGR^W4SPKMH' />"
 }
 return a
}

function PageReload()
{
 var prm
 if ( document.getElementById("mhonly").checked ) prm='&MHONLY=1'
 else prm='&MHONLY=0'

 hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MHONLY")
 hrf=HrefWithoutPrmS(hrf,"&SPK")
 hrf=hrf+prm
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ShowSpP(VL,prm)
{
 if (typeof VL == 'undefined' ) VL=GetSPK();
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrspmh=document.getElementById("idspmh")
  ifrspmh.src="w4spkmhr.jsp?JB=<m:out expr='$G(JB)' />&SPK="+VL+"&SHMV="+GetShmv()+prm
}

function ShowPrt(VL,prm,NoClrSrc)
{
  if (typeof NoClrSrc=='undefined' ) NoClrSrc=0
  //alert("KV="+VL+" CDKV="+GetCDKV())
  if (typeof VL == 'undefined' ) VL=GetKV()
  if (typeof prm == 'undefined' ) prm=""
  var ifrprt=document.getElementById("idprt")
  if (!NoClrSrc)
  { ClearSrc() }
  var kv=VL
  var srch=U2L(GetSRCH())
  if ( srch !== "" ) kv=""
  ifrprt.src="w4spkmhp.jsp?JB=<m:out expr='$G(JB)' />&KV="+kv+"&SPK="+GetSPK()+"&SHMV="+GetShmv()+"&SRCH="+srch+prm
}

function ShowArchiv()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFSP",hrf)
  var spk=GetVl("spk")
  var prm="w4spkmh.ShowArchiv;"+spk 
  var lastdat=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$LASTDAT^W4SPKMH(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
  lastdat=Trim(lastdat)
  if ( lastdat =="" || lastdat=="<PUSTO>" )
  { 
    MsgI("NODATA!")
    return
  }
  var to="w4spkmharh.jsp?JB="+GetJB()+"&SPK="+spk+"&DAT="+lastdat+"&FIRST=1"
  self.location.replace(to) 
}

function Search()
{
  ShowPrt(GetKV(),"",1)
}

function Unload()
{
 var a=<m:serverExec expr='S SEFROM="W3SPKMHED" K ^[$$^W3MAIN]TMPPAR($$^%W1JB) W 1' />
}

function OnLoad()
{
 Par2Tmp(GetSPK())
 ShowSpP(GetSPK())
 ShowPrt(GetKV())
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()" onMouseDown="ifrHide()" >

<%@ include file="w1toltip.jsp" %>

<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />" >
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SUPPLIERPRICESLIST")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <m:if expr='$$SMALL^W4SPKMH!$G(%ARG("MHONLY"))' >
  <td width="20%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:out expr='$$^%W1DICT("SUPPLIER")' />&nbsp; 
  </m:if>
  <m:if expr='+$$SMALL^W4SPKMH=0&(+$G(%ARG("MHONLY"))=0)' >
  <td width="30%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
  </m:if>
   <m:exec expr='S EEFROM="W3SPKMH" N FIRSTGR S FIRSTGR="SPK" D GROUP^W4SPKMH K FIRSTGR' />
  </td>

  <m:if expr='$$SMALL^W4SPKMH!$G(%ARG("MHONLY"))' >
   <td width="20%" align="center">
    <m:out expr='$$^%W1DICT("SHOWSUPPLIERSWITHPRICESLISTONLY")' />
    <input type="checkbox" id="mhonly"
    <m:out expr='$S($G(%ARG("MHONLY")):"checked=""checked""",1:"")' />
    onChange="PageReload()"
   </td>
  </m:if>

  <td>
   <input type="button" value="<m:out expr='$$^%W1DICT("SHOWARCHIV")' />"
     id ="showarh" onClick="ShowArchiv()" />
  </td>
  
  <td width="20%" valign="top" >
   <m:out expr='$$^%W1DICT("GROUP")' />&nbsp; 
   <m:exec expr='S EEFROM="W3SPKMHED" N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W4SPKMH K FIRSTGR' />
  </td>

  <td valign="top">
   <input type="text" id="srcid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="60%"><iframe style="width:100%;height:100%" name="spmh" id="idspmh" ></iframe></td>
  <td width="6%"><iframe style="width:100%;height:100%" src="w4spkmhmv.jsp?JB=<m:out expr='+$G(JB)' />&SPK=<m:out expr='$$FIRSTGR^W4SPKMH' />" name="mv" id="idmv" ></iframe></td>
  <td width="34%"><iframe style="width:100%;height:100%" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>










