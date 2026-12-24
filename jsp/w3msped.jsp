<html>
<title>Create & update "delivery-items price list" table</title>
<!-- ---------------- w3msped.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='S MSD=$$GET^%W1PRM("MSD") D KILL^%W1PRM("TBL") I $L($G(%ARG("TBL"))) D PUT^%W1PRM("TBL",%ARG("TBL"))' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>
<%@ include file="w4procl.jsp" %>


function ClearChn()
{
  setCookie("CHNMSP"+GetJB(),"0",0)
}

function Par2Tmp()
{
  var prm="w3msped.Par2Tmp;"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PAR2TMP^W3PARMSL W 1' varName='PRM' varValue='prm' />;
}

function AskSave(stam)
 {
    var chnmsp=getCookie("CHNMSP"+GetJB())
    ClearChn()
    if ( +chnmsp == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        Par2Tmp()
        return;
      }

     Save()
     return
    }

    Par2Tmp()
 }


function Save()
{
 ClearChn()
 var prm="w3msped.Save;"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W3PARMSL W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}

function CustomerPrice(codp,vl)
{
 //alert("CustomerPrice.codp="+codp+" vl="+vl)
 var prm="w3msped.CustomerPrice;"+codp+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETVL^W3PARMSL(PRM) W 1' varName='PRM' varValue='prm' />
 setCookie("CHNMSP"+GetJB(),'1','1')
}

function NewDep(codp,vl)
{
 //alert("NewDep.codp="+codp+" vl="+vl)
 var prm="w3msped.NewDep;"+codp+";"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETVL^W3PARMSL(PRM) W 1' varName='PRM' varValue='prm' />
 setCookie("CHNMSP"+GetJB(),'1','1')
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetKV()
{
 return document.getElementById("grprt").value
}

function PageReload()
{
 var prm
 if ( document.getElementById("mhonly").checked ) prm='&MHONLY=1'
 else prm='&MHONLY=0'

 hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MHONLY")
 hrf=hrf+prm
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ShowMsP(VL,prm)
{
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrmsp=document.getElementById("idmsp")
  ifrmsp.src="w3mspidk.jsp?JB="+GetJB()+"&SHMV="+GetShmv()+prm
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
  ifrprt.src="w3msprt.jsp?JB="+GetJB()+"&KV="+kv+"&SHMV="+GetShmv()+"&SRCH="+srch+prm
}

function Search()
{
  ShowPrt(GetKV(),"",1)
}

function Unload()
{
 var prm="w3msped.Unload"
 var a=<m:serverExec expr='K ^[$$^W3MAIN]TMPPAR($$^%W1JB) D KILL^%W1PRM("TBL") W 1' varName='PRM' varValue='prm' />
}

function OnLoad()
{
 Par2Tmp()
 ShowMsP()
 ShowPrt(GetKV())
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()" onMouseDown="ifrHide()" >

<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />" >

   <m:if expr='$G(%ARG("TBL"))="DLV"' >
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("DELIVERYITEMSPRICELIST")' />
   </m:if>

   <m:if expr='$G(%ARG("TBL"))="TAW"' >
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("TAKEAWAYPRICELIST")' />
   </m:if>

   <m:if expr='$G(%ARG("TBL"))="DEP"' >
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("ASCITEMS2OTHERDEPS")' />
   </m:if>
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td >
   <m:out expr='$$^%W1DICT("GROUP")' />&nbsp; 
   <m:exec expr='S EEFROM="W3MSPED" N FIRSTGR S FIRSTGR="KVPRT" D GROUP^W3PARMSL K FIRSTGR' />
  </td>

  <td width="<m:out expr='$S($$^W4TABLET=2:18,$$1024^W4WDSCR:27,1:50)' />%" >&nbsp;</td>

  <td >
   <input type="text" id="srcid" maxlength="14" size="14" onFocus="this.select()"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHITEM")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="48%"><iframe style="width:100%;height:100%" name="msp" id="idmsp" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w3mspmv.jsp?JB=<m:out expr='+$G(JB)' />" name="mv" id="idmv" ></iframe></td>
  <td width="43%"><iframe style="width:100%;height:100%" name="prt" id="idprt" ></iframe></td>
 </tr>
</table>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>










