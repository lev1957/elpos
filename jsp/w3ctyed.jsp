<html>
<title>Create & update cities table</title>
<!-- ---------------- w3ctyed.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='S EEFROM="W3CTYED" D ^W3CSS D IR2TMP^W3CTYIDK' />

<head>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function AskSave()
 {Save(1)}

function Save(Show)
{
 if (typeof Show=='undefined') {Show=1}
 var sv=1
 if (Show==1)
  { sv=confirm(Txt4Msg("SAVECHANGES"))
    if (!sv) 
      {
        return;
      }
  }
 var prm=""
 var a=<m:serverExec expr='S SEFROM="W3CTYED" D SAVE^W3CTYIDK(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 //Back()
}

function ShowIr(prm)
{
 if (typeof prm == 'undefined' ) prm=""
 var ifrir=document.getElementById("idir")
 var prm="w3ctyed.ShowIr"
 var abc=<m:serverExec expr='W +$$ABC^W3CTYIDK' varName='PRM' varValue='prm' />
 ifrir.src="w3ctyidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHMV="+GetShmv()+prm+"&ABC=-"
}

function ShowCity(prm)
{
  if (typeof prm == 'undefined' ) prm=""
 
  var ifrcty=document.getElementById("idcty")

  ifrcty.src="w3cty.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHMV="+GetShmv()+prm
}

function Excel()
{
 var prm="w3ctyed.Excel"
 var a=<m:serverExec expr='D ^W3CTYX W 1' varName='PRM' varValue='prm' />
 
}

function Unload()
{
 var a=<m:serverExec expr='S SEFROM="W3CTYED" K ^[$$^W3MAIN]TMPCTY($$^%W1JB),^[$$^W3MAIN]TMPYR($$^%W1JB) W 1' />
}

</script>
</head>


<body>

<div align="center" >

<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <td style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />; background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("CITYTABLE")' />
  </td>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="1" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="<m:out expr='$S($$DLVWEB^W4DLVCSR:70,1:61)'/>%"><iframe style="width:100%;height:100%" src="w3ctyidk.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="ir" id="idir" ></iframe></td>
  <td width="<m:out expr='$S($$DLVWEB^W4DLVCSR:8,1:9)'/>%"><iframe style="width:100%;height:100%" src="w3ctymv.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mv" id="idmv" ></iframe></td>
  <td width="<m:out expr='$S($$DLVWEB^W4DLVCSR:22,1:30)'/>%"><iframe style="width:100%;height:100%" src="w3cty.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="cty" id="idcty" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




