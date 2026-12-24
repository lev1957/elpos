<html>
<title>Create & update "group-items" table</title>
<!-- ---------------- w3kvped.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='D PUT^%W1PRM("MSDPRT",$G(%ARG("MSDPRT"))),PUT^%W1PRM("KVZRKZ",$G(%ARG("KVZRKZ"))) D ^W3CSS D:$G(%ARG("FIRST")) PAR2TMP^W3KVPIDK' />

<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function AskSave(stam)
 {
    var chnkvp=getCookie("CHNKVP"+GetJB())
    setCookie("CHNKVP"+GetJB(),"0",0)

    if ( +chnkvp == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        var prm="";
        var a=<m:serverExec expr='D PAR2TMP^W3KVPIDK W 1' varName='PRM' varValue='prm' />;
        return;
      }

     Save()
    }

 }

function Save()
{
 setCookie("CHNKVP"+GetJB(),"0",0)
 var prm=""
 var a=<m:serverExec expr='D SAVE^W3KVPIDK(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
}

function SaveAndBack()
{
 Save()
 BackBO()
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 <m:if expr='+$$MSDPRT^W3KVPIDK=0'>
  return document.getElementById("grprt").value
 </m:if>
 
 return GetCDKV() 
}

function GetCDKV()
{
 return document.getElementById("grkvp").value
}

function ShowKvp(VL,prm)
{
 if (typeof VL == 'undefined' ) VL=GetCDKV();
 if (typeof prm == 'undefined' ) prm=""
 //alert("VL="+VL)
 var ifrkvp=document.getElementById("idkvp")
 var to="w3kvpidk.jsp?JB=<m:out expr='$G(JB)' />&CDKV="+VL+"&SHMV="+GetShmv()+prm
  
 <m:if expr='$$MSDPRT^W3KVPIDK' >
  to=to+'&MSDPRT=<m:out expr='$$MSDPRT^W3KVPIDK'/>'
 </m:if>

 <m:if expr='$$KVZRKZ^W3KVPIDK' >
  to=to+'&KVZRKZ=<m:out expr='$$KVZRKZ^W3KVPIDK'/>'
 </m:if>

 ifrkvp.src=to
 ShowDep(VL)
}

function ShowDep(prm)
{
  var depnm=<m:serverExec expr='W $$CLWEB^%L1FRM($$DEPG1^W4P(PRM))' varName='PRM' varValue='prm' />
  GetId("dep").innerHTML=Txt4Inp(unescape(depnm))
}

function ShowPrt(VL,prm,NoClrSrc)
{
  if (typeof NoClrSrc=='undefined' ) NoClrSrc=0
  //alert("KV="+VL+" CDKV="+GetCDKV())
  if (typeof VL == 'undefined' )
  { 
    VL=GetKV()
  }

  if (typeof prm == 'undefined' ) prm=""
  var ifrprt=document.getElementById("idprt")

  if (!NoClrSrc)
  { ClearSrc() }

  var to="w3kvprt.jsp?JB=<m:out expr='$G(JB)' />&KV="+VL+"&CDKV="+GetCDKV()+"&SHMV="+GetShmv()+"&SRCH="+U2L(GetSRCH())+prm
  //alert("to="+to)
  <m:if expr='$$MSDPRT^W3KVPIDK' >
   to=to+'&MSDPRT=<m:out expr='$$MSDPRT^W3KVPIDK'/>'
  </m:if>

  <m:if expr='$$KVZRKZ^W3KVPIDK' >
   to=to+'&KVZRKZ=<m:out expr='$$KVZRKZ^W3KVPIDK'/>'
  </m:if>
  ifrprt.src=to
}

function Search()
{
  ShowPrt(GetKV(),"",1)
}

function SetRest(el)
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&MSDPRT")
  hrf=hrf+"&MSDPRT=1;"+el.value
  //alert("hrf="+hrf)
  self.location.replace(hrf)
} 

function OnLoad()
{
 ShowDep(GetCDKV())
}

function Unload()
{
}

</script>
</head>
<body onLoad="OnLoad()" onUnload="Unload()">
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <th style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />" >

  <m:if expr='+$$MSDPRT^W3KVPIDK=0&(+$$KVZRKZ^W3KVPIDK=0)'> 
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("GROUPITEMSTABLE")' />
  </m:if>

  <m:if expr='$$KVZRKZ^W3KVPIDK'> 
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ITEMS4GRC")' />
  </m:if>

  <m:if expr='+$$MSDPRT^W3KVPIDK'> 
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("SPECIALITEMSFORREST")' />
  </m:if>
  </th>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="20%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp; 
   <m:exec expr='N FIRSTGR S FIRSTGR=$S($$MSDPRT^W3KVPIDK:"ALL",1:"KVP") D GROUP^W3KVPIDK K FIRSTGR' />
  </td>

  <td width="10%" id="dep">&nbsp;</td>

  <td width="20%">
   <m:if expr='+$$MSDPRT^W3KVPIDK=0'>
   &nbsp;
   </m:if>

   <m:if expr='+$$MSDPRT^W3KVPIDK'>
    <m:exec expr='D SELMSD^W3KVPIDK' />
   </m:if>
  </td>
  <td width="25%">
   &nbsp;
   <m:if expr='+$$MSDPRT^W3KVPIDK=0'>
    <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp; 
    <m:exec expr='S EEFROM="W3KVPED" N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3KVPIDK K FIRSTGR' />
   </m:if>
  </td>
  <td>
   <input type="text" id="srcid" maxlength="14" size="14" onFocus='this.select()'/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="41%"><iframe style="width:100%;height:100%" src="w3kvpidk.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />&FIRST=1" name="kvp" id="idkvp" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w3kvpmv.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />" name="mv" id="idmv" ></iframe></td>
  <td width="50%"><iframe style="width:100%;height:100%" src="w3kvprt.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$FIRSTGR^W3KVPIDK' />&KV=<m:out expr='$S($$MSDPRT^W3KVPIDK!$$KVZRKZ^W3KVPIDK:"ALL",1:"NO")' />&SRCH=&FIRST=1" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




