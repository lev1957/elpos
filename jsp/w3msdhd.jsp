<html>
<!-- -------------------- w3msdhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3MSD")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS S W3CSS("NOBODYURL")="" D ^%W1ARG,^W3CSS I $G(%ARG("MSDR")) S %W1LNG=$$LNG^W3MSDR(%ARG("MSDR")) D PUT^%W1PRM("LNG",%W1LNG)' />

<style>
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
 fr.style.left="<m:out expr='$$^W4KF(290)' />px"
 fr.style.width="<m:out expr='$$^W4KF(220)' />px"
 fr.style.height="<m:out expr='$$^W4KF(65)' />px"
 fr.style.top="0"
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

function Search(jb)
{
 var to="w3msdtbl.jsp"
 <m:if expr='$G(%ARG("ADVANCED"))' >
 to="w3msd.jsp"
 </m:if>

 var to=to+"?JB="+jb+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 to=to+"&MSDN="+U2L(GetVl("nmid"))+"&REGION="+U2L(GetVl("AZOR"))
 to=to+"&CITY="+U2L(GetVl("CITY"))+"&STREET="+U2L(GetVl("STREET"))
 to=to+"&KKIND="+U2L(GetVl("TXKITCH"))+"&KASHER="+U2L(GetVl("KASHER"))
 to=to+"&PRICE="+GetVl("PRICE")

 <m:if expr='$G(%ARG("ADVANCED"))' >
 var tbl=GetId("TblCond")
 if (tbl== undefined || tbl == null ) return ;
 var ch,tx
 to=to+"&COND="
 for ( i=0; i<tbl.rows.length; i++)
 {
  ch=GetId("CHCOND"+i)
  if ( ch !== null && ch !== undefined )
  {
   if (ch.checked) { to=to+U2L(GetId("TXCOND"+i).innerHTML)+";" }
  }
 }
 //alert(to)
 self.location.replace(to)
 </m:if>

 //alert("Search: to="+to)
 var frtbl=parent.tbl
 if (frtbl !==null && frtbl !== undefined)
  {frtbl.location.replace(to) ; return;}
}

function Back()
{
 if ( BackHref("HRFEX",parent)) return
 if ( BackHref("HRFB",parent)) return
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("ADVANCED"))=0' >
  Search(<m:out expr='+$G(JB)' />)
 </m:if>
}

</script>
</head>
<body style="<m:out expr='$$BGHD^W3MSD(+$G(%ARG("MSDR")))' />" onLoad='OnLoad()' onClick="ifrHide()">
 <div align="center">
 <m:exec expr='S CODE=0,PRM="IN",NOZW="",PRZ="SRC"' />

 <m:if expr='+$G(%ARG("MSDR"))'>
  <m:exec expr='S %W1LNG=$$DEFLNG^W3MSD(%ARG("MSDR"))' />
 </m:if>

 <table dir="<m:out expr="$$^%W1DIR" />" padding="1px" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />;color:white;font-weight:bold;<m:out expr='$$FONTFM^W3CSS' />" >
   <tr>
     <td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />">&nbsp;<m:out expr='$$^%W1DICT("RSTRNNAME")' /></td>
     <td><m:exec expr='D SELNAME^W3MSD(+$G(%ARG("MSDR")))' /></td>
     <!--
     <m:exec expr='D AZOR^W3MSDRG' />
     -->

     <m:if expr='$G(%W1LNG)="H"' >
      <m:exec expr='D CITY^W3MSDRG' />
     </m:if>

     <m:exec expr='D STREET^W3MSDRG' />
   </tr>

   <tr>
     <m:exec expr='D KKIND^W3MSDRG' />
     <m:exec expr='D KASHER^W3MSDRG' />
     <m:exec expr='D MAHIR^W3MSDRG' />
     <td><m:exec expr='D ROUNDBUT^%W1JS("srcid","&nbsp;"_$$^%W1DICT("SEARCH")_"&nbsp;","Search("_JB_")","color:#267f00;"_$$FONTFM^W3CSS_";font-weight:bold")' />

     <m:if expr='+$G(%ARG("ADVANCED"))' >
      <td colspan="2">&nbsp;&nbsp;
       <a href="w3msd.jsp?JB=<m:out expr='+$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
         style="color:brown;text-decoration:underline" target="_self">
         <m:out expr='$$^%W1DICT("BACK")' />
       </a> 
      </td>
     </m:if>

     <m:if expr='+$G(%ARG("ADVANCED"))=0' >
      <td >&nbsp;&nbsp;</td>
       <!--
       <a href="w3msdhd.jsp?JB=<m:out expr='+$G(JB)' />&ADVANCED=1&PR800=<m:out expr='+$G(%ARG("PR800"))' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
         style="color:black;text-decoration:underline;text-align:left"
         target="_parent"
       >
         <m:out expr='$$^%W1DICT("ADVANCEDSEARCH")' />
        </a>
      </td>
      -->
      <td align="center" >
       &nbsp; <m:exec expr='D ROUNDBUT^%W1JS("back","&nbsp;"_$$^%W1DICT("BACK")_"&nbsp;","Back()","color:red;"_$$FONTFM^W3CSS_";font-weight:bold")' />
      </td>
     </m:if>
   </tr>
 </table>

 <m:if expr='$G(%ARG("ADVANCED"))' >
  <br />
  <hr>
  <br />
  <table id="TblCond" dir="<m:out expr='$$^%W1DIR' />" style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold" >
   <m:exec expr='D SELCOND^W3MSDRG' />
  </table>
  <br />
  <hr>
 </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































