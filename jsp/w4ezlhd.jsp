<html>
<!-- ----------------------- W4EZLHD.JSP ------------ -->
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
 BackBO()
}

function Print()
{
  ChangeFontSize(-1,parent.lkh)
  parent.lkh.print()
  Back()
}

var chn=0

function AddChn()
{ chn=chn+1; }


function AskSave()
{
 var waschn=getCookie("CHNLK"+GetJB())
 setCookie("CHNLK"+GetJB(),"0",0)
 //alert("waschn="+waschn)
 if ( +waschn == 1 )
 {
  sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(0)}
 }
}
 
function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 

 var prm="w4ezlhd.Save"
 var a=<m:serverExec expr='D SAVEND^W4EZL W 1' varName='PRM' varValue='prm' /> 
 MsgA("DONE")
 
 setCookie("CHNLK"+GetJB(),"0",0)
 
 var href=parent.lkh.location.href
 //alert("href="+href)
 parent.lkh.location.replace(href)
}

function ShowPage(VL)
{
  //alert(1)
  AskSave(false)
  parent.lkh.location.replace("w4ezlidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />") 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="20%" >&nbsp;
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("CUSTOMERUNIONTABLE")' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3print.jpg" style="cursor:pointer" name="print" id="printid" alt="Print" onMouseUp="Print()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




