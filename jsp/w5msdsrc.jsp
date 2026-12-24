<html>
<!-- -------------------- w5msdsrc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("MSDR")) S %W1LNG=$$LNG^W3MSDR(%ARG("MSDR")) D PUT^%W1PRM("LNG",%W1LNG)' />
<m:exec expr='D ^W3CSS' />

<style>
 body {
      <m:out expr='$$BGBDSMALL^W3CSM' />
      }


.ifr {
  position: absolute;
  border: 2px ridge #dddddd;
  visibility: hidden;
  height:10;top:0;
  z-index: 100;
  font-family: Arial;
  font-size:11;
  color: black;
  filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);
 }
</style>
<script>

<%@ include file="w1procg.jsp" %>

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function FindStreet(el)
{
 if (el===null) return;
 if (el===undefined) return;
 cityv=GetVl("CITY")
 //alert("cityv="+cityv)
 if (cityv.length<2) return;
 if (cityv=="ALL")
 {
   MsgA("CHOICECITY");
   return;
 }
 noIfrHide=0;
 var elv=el.value
 var fr=GetId("ifr")
 if (fr ===null || fr === undefined) return;
 fr.src="w3street.jsp?JB=<m:out expr='+$G(JB)' />&CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 if ( !Simul() )
 {
  fr.style.left="30px"
  fr.style.width="500px"
  fr.style.height="380px"
  fr.style.top="200px"
 }

 if ( Simul() )
 {
  fr.style.left="10px"
  fr.style.width="240px"
  fr.style.height="240px"
  fr.style.top="240px"
 }

 fr.style.backgroundColor="white"
 fr.style.color="black"
 fr.style.visibility="visible"

}


function GetCity()
{ 
 var city=document.getElementById("selcity");
 if (city==null || city == undefined) return ""; 
 return city.options[city.selectedIndex].value
}

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function Search()
{
 var to="w5msd.jsp"
 to=to+"?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 to=to+"&MSDN="+U2L(GetVl("nmid"))+"&REGION="+U2L(GetVl("AZOR"))
 to=to+"&CITY="+U2L(GetVl("CITY"))+"&STREET="+U2L(GetVl("STREET"))
 to=to+"&KKIND="+U2L(GetVl("TXKITCH"))+"&KASHER="+U2L(GetVl("KASHER"))
 to=to+"&PRICE="+GetVl("PRICE")+"&SRCH=1"

 self.location.replace(to)
}

function ShowSearchPage()
{
 var to="w5msdhd.jsp"
 var to=to+"?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&SRC=1"

 parent.location.replace(to)
}

function Back()
{
 BackHref("HRFB5")
}

function OnLoad()
{
}

</script>
</head>
<body onLoad='OnLoad()' onClick="ifrHide()">
 <div align="center">

 <m:exec expr='S CODE=0,PRM="IN",NOZW="",PRZ="SRC"' />

 <m:if expr='+$G(%ARG("MSDR"))'>
  <m:exec expr='S %W1LNG=$$DEFLNG^W3MSD(%ARG("MSDR"))' />
 </m:if>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;color:white;font-weight:bold;<m:out expr='$$FONTFM^W3CSS' />">
   <tr>
     <td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>" >
      <m:out expr='$$^%W1DICT("RSTRNNAME")' />
     </td>
     <td>&nbsp;&nbsp;<m:exec expr='D SELNAME^W3MSD(+$G(%ARG("MSDR")))' /></td>
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr>
     <m:exec expr='D AZOR^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr> 
     <m:exec expr='D CITY^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr>
     <m:exec expr='D STREET^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr>
     <m:exec expr='D KKIND^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr>
     <m:exec expr='D KASHER^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr>
     <m:exec expr='D MAHIR^W3MSDRG' />
   </tr>

   <tr><td>&nbsp; </td></tr>

   <tr> 
     <td>&nbsp;</td>
     <td>&nbsp;&nbsp;<input type="button" style="color:green"
          id="srcid" value="<m:out expr='$$^%W1DICT("SEARCH")' />"
           onClick="Search()"  />

      &nbsp;&nbsp;<input type="button" class="btnsmall" style="color:red"
          id="back" value="<m:out expr='$$^%W1DICT("BACK")' />"
           onClick="Back()"  />
     </td>
   </tr>

  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































