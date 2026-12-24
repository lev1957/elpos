<html>
<!-- ----------------------- w4mlahrvhd.jsp ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^[$$^W3MAIN]TMPLAST(+$G(JB))" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 AskSave()
 setCookie("CHNAH"+GetJB(),"",0)

 var prm="w4mlahrv.Back"
 var a=<m:serverExec expr='K @$$^W4MAIN("VRMT") D KILL^%W1PRM("GLOBT") W 1' varName='PRM' varValue='prm' />
 BackBO()
}

var chn=0

function AddChn()
{ chn=chn+1; }

function WasChange()
{
 setCookie("CHNAH"+GetJB(),"1",1)
}

function AskSave()
{
 var waschn=getCookie("CHNAH"+GetJB())
 setCookie("CHNAH"+GetJB(),"",0)
 //alert("waschn="+waschn)
 if ( +waschn == 1 )
 {
  sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(0)}
 }
}
 
function SaveAndBack()
{
 Save(0)
 Back()
}

function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 

 var prm="w4mlahrvhd.Save;"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEND^W4MLAHRV W 1' varName='PRM' varValue='prm' /> 
 MsgA("DONE")
 
 setCookie("CHNAH"+GetJB(),"0",0)
 
 var href=parent.par.location.href
 //alert("href="+href)
 parent.par.location.replace(href)
}

function GetSrcId()
{
 return document.getElementById("srcid")
}

function Search(VL)
{
  VL=VL+""
  //alert("VL1="+VL+" LEN="+VL.length)
  VL=U2L(VL)
  //alert("VL2="+VL)
  var kv=""
  if ( Trim(VL) == "" ) { kv=GetVl("grkvp") }
  var to="w4mlahrvidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&SRCH="+VL
  //alert("to="+to)
  parent.par.location.replace(to) 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
 <td width="10%" >&nbsp;</td>
 <td style="font-size:<m:out expr='$$^W3FSZ(14)' />;width:75%;text-align:center" >
  <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("PROFITPERCENTTABLE")' />
 </td>

 <td width="3%" >&nbsp;</td>
 <td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" /></td>

 <m:if expr='$$^W4TABLET=2'>
  <td width="3%">&nbsp;</td>
 </m:if>

 <td>
  <img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onMouseUp="Back()" /></td>
 </td>

</tr></table>
</m:session>
</body>
</html>










