<html>
<title>Create & update "group-items" table</title>
<!-- ---------------- w3kvped.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />
<%@ include file="w1jbarg.jsp" %>
<head>
<script>

<%@ include file="w1proc.jsp" %>
function ClearSrc()
{
 var src=document.getElementById("srcid")
 if (src==null || src==undefined) return ;
 src.value=""
}

function GetSRCH()
{
 //alert ("GetSRCH="+ document.getElementById("srcid").value)
 return document.getElementById("srcid").value
}

function GetKV()
{
 return document.getElementById("grprt").value
}

function GetCDKV()
{
 return document.getElementById("grkvp").value
}

function ShowKvp(VL)
{
  //alert("VL="+VL)
  var ifrkvp=document.getElementById("idkvp")
  ifrkvp.src="w3kvpidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL
}

function ShowPrt(VL)
{
  //alert("KV="+VL+" CDKV="+GetCDKV())
  var ifrprt=document.getElementById("idprt")
  ClearSrc()
  ifrprt.src="w3kvprt.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+VL+"&CDKV="+GetCDKV()+"&SRCH="
}

function Search()
{
  var VL=GetSRCH()
  if (VL==null || VL==undefined) return;
  VL=U2L(VL)
  //alert("VL="+VL)
  var ifrprt=document.getElementById("idprt")
  ifrprt.src="w3kvprt.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+GetKV()+"&CDKV="+GetCDKV()+"&SRCH="+VL
}

</script>
</head>
<body>
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:16pt; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("GROUPITEMSTABLE")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="40%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <m:exec expr='N FIRSTGR S FIRSTGR="KVP" D GROUP^W3KVPIDK K FIRSTGR' />
  </td>
  <td width="8%">&nbsp;</td>
  <td width="25%">
   <m:exec expr='N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3KVPIDK K FIRSTGR' />
  </td>
  <td>
   <m:out expr='$$^%W1DICT("SEARCH")' />&nbsp;<input type="text" id="srcid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td><iframe width="40%" height="100%" src="w3kvpidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />" name="kvp" id="idkvp" /></td>
  <td><iframe width="8%" height="100%" src="w3kvpmv.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />" name="mv" id="idmv" /></td>
  <td><iframe width="52%" height="100%" src="w3kvprt.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />&KV=NO&SRCH=" name="prt" id="idprt" /></td>
 </tr>
</table>

</m:session>
</body>
</html>




