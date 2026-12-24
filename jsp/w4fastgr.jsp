<html>
<title>"Fast Groups" table</title>
<!-- ---------------- w4fastgr.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='I $G(%ARG("FIRST")) D INIT^W4FASTGR' />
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
 var prm="w4fastgr.Save"
 var a=<m:serverExec expr='D SAVE^W4FASTGR(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
}

function ShowFastGr(VL,prm)
{
 if (typeof prm == 'undefined' ) prm=""
  //alert("VL="+VL)
  var ifrfastgr=document.getElementById("idfastgr")
  ifrfastgr.src="w4fastgridk.jsp?JB=<m:out expr='$G(JB)' />&SHMV="+GetShmv()+prm
}

function ShowGr(VL,prm)
{
  if (typeof prm == 'undefined' ) prm=""
  var ifrgr=document.getElementById("idgr")
  ifrgr.src="w4gr.jsp?JB=<m:out expr='$G(JB)' />&SHMV="+GetShmv()+prm
}

function OnLoad()
{
 ShowGr()
 ShowFastGr()
}

function Unload()
{
 var prm="w3kvped.Unload"
 var a=<m:serverExec expr='K @$$^W4MAIN("TMPFGR") W 1' varName='PRM' varValue='prm' />
}
</script>
</head>

<body onLoad="OnLoad()" onUnload="Unload()">
<div align="center" >
<table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr>
  <th style="text-align:center;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />" >
   <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$KOT^W4FASTGR' />
  </th>
 </tr> 
</table>

<table align="center" width="100%" height="85%" border="0" dir="<m:out expr='$$^%W1DIR' />" >
 <tr height="100%">
  <td width="41%"><iframe style="width:100%;height:100%" src="w4fastgridk.jsp?JB=<m:out expr='+$G(JB)' />&SHOW=0" name="fastgr" id="idfastgr" ></iframe></td>
  <td width="9%"><iframe style="width:100%;height:100%" src="w4fastgrmv.jsp?JB=<m:out expr='+$G(JB)' />" name="mv" id="idmv" ></iframe></td>
  <td width="50%"><iframe style="width:100%;height:100%" src="w4gr.jsp?JB=<m:out expr='+$G(JB)' />" name="gr" id="idgr" ></iframe></td>
 </tr>
</table>

</m:session>
</body>
</html>




