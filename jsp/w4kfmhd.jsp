<html>
<!-- ----------------------- W4KFMHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 BackBO()
}

var chn=0

function AddChn()
{ chn=chn+1; }


function AskSave()
{
 var waschn=getCookie("CHNPRT"+GetJB())
 setCookie("CHNPRT"+GetJB(),"0",0)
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

 var prm="w4kfmhd.Save"
 var a=<m:serverExec expr='W $$SAVEND^W4KFM' varName='PRM' varValue='prm' /> 
 //alert("a="+a)

 if ( a !== '0' )
 {
   MsgA("DATAINVALID")
   var iditra="itra"+a
   //alert("iditra="+iditra)
   GetId(iditra,parent.prt).select()
   GetId(iditra,parent.prt).focus()
   return
 }

 MsgA("DONE")
 
 setCookie("CHNPRT"+GetJB(),"0",0)
 
 var href=parent.prt.location.href
 //alert("href="+href)
 parent.prt.location.replace(href)
 //Back()
}

function ShowPage(VL)
{
  //alert(1)
  AskSave(false)
  parent.prt.location.replace("w4kfmidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />") 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width=""5%"">&nbsp;</td>
<td width="20%" >
 <m:exec expr='D DIVEXC^W4KFM' />
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT($S($G(%ARG("GLOB"))="W4KFM2":"UNITSQNTABLE2",1:"UNITSQNTABLE1"))' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0);BackBO(false)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




