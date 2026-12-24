<html>
<!-- ----------------------- W4LKWEEKHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>

<%@ include file="w1procg.jsp" %>

function AskSave()
{
 var chn=getCookie("lkweek"+GetJB())
 if ( chn !== null && chn !== undefined )
 {
  if ( chn == '1' )
  { 
    setCookie("lkweek"+GetJB(),"",0)
    Save(1)
  }
 }
}

function Back()
{
 AskSave()
 //alert("BackHref")
 BackHref('HRFB',parent)
}

var chn=0


function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 

 var prm="w4lkweekhd.Save"
 //alert("w4lkweekhd.Save.prm="+prm+" JB="+GetJB() )
 var a=<m:serverExec expr='W $$SAVEND^W4LKWEEK' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 //alert("Save.a="+a)

 MsgA("DONE")
 setCookie("lkweek"+GetJB(),"",0)
 
 //var href=parent.idk.location.href
 //parent.idk.location.replace(href)

 Back()
}

function ShowPage(VL)
{
  parent.idk.location.replace("w4lkweekidk.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />") 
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
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("CUSTWEEKTABLE")' />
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




