<html>
<!--  ----------- w4tbloc.jsp ------------- -->      
<head>
<title>Local Tables</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TABLES")' />
</m:if>

<m:exec expr='S EEFROM="W4TABLES" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4TABLES" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4TABLES" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function SaveBack()
{
 SaveBackHref("HRFB")
}

function CitiesTable()
{
 SaveBack()
 var sugtb=0
 var to
 while ( +sugtb !==1 && +sugtb !== 2 )
 { sugtb=prompt(Txt4Msg("HOWINPUTCITY"),'2') }
 if ( sugtb == '1' )
 {
  to="w4sp.jsp?JB="+GetJB()+"&GLOB=P1IR&SCR=P1IR&FIRST=1"
 }
 else
 {
  to="w3ctyed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1"
 }
 DoJspLink(to,3)
}

function MapPrmTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4MAPPRM&SCR=W4MAPPRM&FIRST=1"
 DoJspLink(to,3)
}

function CityDistrictsTable()
{
 SaveBack()
 DoJspLink("w3azred.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1",3)
}

function DistrictStreetsTable()
{
 SaveBack()
 DoJspLink("w3azsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1",3)
}

function CityStreetsTable()
{
 SaveBack()
 DoJspLink("w4street.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1",3)
}

function PaintMap()
{
  SaveBackHref("HRFSRV")
  to="w4crplgn.jsp?JB="+GetJB()+"&FUNC=SHOW&FIRST=1"
  DoJspLink(to,3)
}

function ChoiceRest()
{
  var msd=GetVl("rest")
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&MSD")
  hrf=hrf+"&MSD="+msd
  DoJspLink(hrf,3)
}

function Back(opt)
{
 if ( BackHref("HRFB2M") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("TBLOC")' />
   </td>
  </tr> 
  </table>
  <m:if expr='+$$MM^W4PRM=0' >
   <m:exec expr='D ^%W1WEBMN("TBLOC")' />
  </m:if>

  <m:if expr='+$$MM^W4PRM' >
   <m:exec expr='D ^W4MMMN("TBLOC")' />
  </m:if>
 </m:if>

 <m:if expr='$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("TBLOC^TBLOC")' />
 </m:if>

</m:session>

</body> 
</html>


















































































