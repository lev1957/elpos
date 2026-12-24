<html>
<!-- ----------------------- W4MSDPRTHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 var chn=getCookie("msdprt"+GetJB())
 if ( chn !== null && chn !== undefined )
 {
  if ( chn == '1' )
  { 
    setCookie("msdprt"+GetJB(),0,0)
    Save(1)
  }
 }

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

 var prm="w4msdprthd.Save"
 var a=<m:serverExec expr='W $$SAVEND^W4MSDPRT' varName='PRM' varValue='prm' /> 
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
  parent.prt.location.replace("w4msdprtidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />") 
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
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("SPECIALITEMSFORREST")' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0);BackBO(false)" /></td>
<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




