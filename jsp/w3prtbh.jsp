<html>
<title>List "items without discount" table</title>
<!-- ---------------- w3prtbh.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I $G(%ARG("FIRST")) D INIT^W3PRTBH' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function AskSave(stam)
 {
    var chn=getCookie("CHN"+GetJB())
    setCookie("CHN"+GetJB(),"0",0)

    if ( +chn == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        return;
      }

     Save()
    }

 }

function Save()
{
 setCookie("CHN"+GetJB(),"0",0)
 var prm="w3prtbh.Save"
 var a=<m:serverExec expr='D SAVE^W3PRTBH(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 return document.getElementById("grprt").value
}

function ShowPrtBH(VL,prm)
{
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrprtbh=document.getElementById("idprtbh")
  ifrprtbh.src="w3prtbhidk.jsp?JB=<m:out expr='$G(JB)' />&SHMV="+GetShmv()+prm
}

function ShowPrt(VL,prm,NoClrSrc)
{
  if (typeof NoClrSrc=='undefined' ) NoClrSrc=0
  if (typeof VL == 'undefined' ) VL=GetKV()
  if (typeof prm == 'undefined' ) prm=""
  var ifrprt=document.getElementById("idprt")
  if (!NoClrSrc)
  { ClearSrc() }
  ifrprt.src="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&KV="+VL+"&SHMV="+GetShmv()+"&PRTBH=1&SRCH="+U2L(GetSRCH())+prm
}

function Search()
{
  var kv=GetKV()
  if (GetSRCH() !== "" ) kv=""
  ShowPrt(kv,"",1)
}

function OnLoad()
{
 var prm="w3prtbh.OnLoad"
 var a=<m:serverExec expr='D PAR2TMP^W3PRTBH W 1' varName='PRM' varValue='prm' />
 ShowPrt()

 ShowPrtBH()
}

function Unload()
{
 var prm="w3kvped.Unload"
 var a=<m:serverExec expr='K ^[$$^W3MAIN]TMPPAR($$^%W1JB) W 1' varName='PRM' varValue='prm' />
}
</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()">
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <th style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$KOT^W3PRTBH' />
  </th>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td >
   <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp; 
   <m:exec expr='S EEFROM="W3PRTBH" N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3PRTBH K FIRSTGR' />
  </td>
  
  <td width="<m:out expr='$S($$^W4TABLET=2:10,$$1024^W4WDSCR:21,1:40)' />%" >&nbsp;</td>

  <td>
   <input type="text" id="srcid" maxlength="14" size="14" onFocus="this.select()" />
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="41%"><iframe style="width:100%;height:100%" src="w3prtbhidk.jsp?JB=<m:out expr='+$G(JB)' />&SHOW=0" name="prtbh" id="idprtbh" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w3prtbhmv.jsp?JB=<m:out expr='+$G(JB)' />" name="mv" id="idmv" ></iframe></td>
  <td width="50%"><iframe style="width:100%;height:100%" src="w3kvprt.jsp?JB=<m:out expr='+$G(JB)' />&PRTBH=1&SHOW=0&SRCH=" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




