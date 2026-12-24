<html>
<title>Create & update "group-employes" table</title>
<!-- ---------------- w4gremp.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='S EEFROM="W4GREMP" D ^W3CSS D EMP2TMP^W4GREMP' />
<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function AskSave(stam)
 {
    var chngre=getCookie("CHNGRE"+GetJB())
    setCookie("CHNGRE"+GetJB(),"0",0)

    if ( +chngre == 1 )
    {
     var sv=confirm(Txt4Msg("SAVECHANGES"))
     if (!sv) 
      {
        var prm="w4gremp.AskSave";
        var a=<m:serverExec expr='D EMP2TMP^W4GREMP W 1' varName='PRM' varValue='prm' />;
        return;
      }

     Save()
    }

 }

function Save()
{
 setCookie("CHNGRE"+GetJB(),"0",0)
 var prm="w4gremp.Save;"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4GREMP(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function GetCDKV()
{
 return GetVl("grgre")
}

function GetKV()
{
 return ""
}

function ShowGre(VL,prm)
{
 if (typeof VL == 'undefined' ) VL=GetCDKV();
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrgre=document.getElementById("idgre")
  ifrgre.src="w4greidk.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV="+VL+"&SHMV="+GetShmv()+prm
}

function ShowEmp(VL,prm,NoClrSrc)
{
  if (typeof NoClrSrc=='undefined' ) NoClrSrc=0
  //alert("KV="+VL+" CDKV="+GetCDKV())
  if (typeof VL == 'undefined' ) VL=GetKV()
  if (typeof prm == 'undefined' ) prm=""
  var ifremp=document.getElementById("idemp")
  if (!NoClrSrc)
  { ClearSrc() }
  ifremp.src="w4emp.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&KV="+VL+"&CDKV="+GetCDKV()+"&SHMV="+GetShmv()+"&SRCH="+ClrRkv(GetSRCH())+prm
}

function Search()
{
  ShowEmp("",Pail(),1)
}

function ShowActWorkersOnly(el)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PAIL")
  if ( el.checked )
  {
   hrf=hrf+"&PAIL=1"
}
  else
  {
   hrf=hrf+"&PAIL=0"
  }
  self.location.replace(hrf)
}

function Back()
{
 AskSave()
 BackHref("HRFEMP")
}

function Pail()
{
 return '&PAIL=<m:out expr='+$G(%ARG("PAIL"))' />' 
}

function OnLoad()
{
 ShowGre(Pail())
 setTimeout(function(){ShowEmp("",Pail())},500)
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
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("GROUPEMPTABLE")' />
  </td>
 </tr> 
</table>

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td width="25%" style="text-align:<m:out expr='$S($$^%W1DIR="LTR":"left",1:"right")' />" >
   <b><m:out expr='$$^%W1DICT("GROUP")' /></b>&nbsp; 
   <m:exec expr='S EEFROM="W4GREMP" N FIRSTGR S FIRSTGR="GRE" D GROUP^W4GREMP K FIRSTGR' />
  </td>
  <td width="25%"><m:exec expr='D ACTIVE^W4GREMP' /></td>
  <td width="25%">&nbsp;</td>
  <td>
   <input type="text" id="srcid" maxlength="14" size="14"/>
   <input type="button" id="srcsbm" value="<m:out expr='$$^%W1DICT("SEARCHEMP")' />" onClick="Search()" />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="41%"><iframe style="width:100%;height:100%" src="w4greidk.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W4GREMP' />&NOSHOW=1" name="gre" id="idgre" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w4gremv.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W4GREMP' />" name="mv" id="idmv" ></iframe></td>
  <td width="50%"><iframe style="width:100%;height:100%" src="w4emp.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$$FIRSTGR^W4GREMP' />&KV=NO&SRCH=&NOSHOW=1" name="emp" id="idemp" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




