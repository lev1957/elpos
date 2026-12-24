<html>
-- -------------------- w5simul.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<style>
div#incl {
         }

table#tblifr {
  background-color:black;
  <m:out expr='$$GRAD^W3CSM("#000000","grey")' />
  <m:out expr='$$RAD^W3CSM("1em")' />
  border:ridge 2px grey;
           }
</style>

<script>
<m:exec expr='D PARSE^%W1JS' />

function NotSuitBrowser()
{
 <m:if expr='$G(%ARG("NOCHK"))' >
 return false
 </m:if>

 var apn=navigator.appName
 var agn=navigator.userAgent
 //alert("apn="+apn+" agn="+agn)
 if ( apn.indexOf("Internet Explorer")>-1) return true
 if ( agn.indexOf("Firefox/3.5")>-1) return true
 if ( agn.indexOf("Firefox/3.4")>-1) return true
 return false
}

function Sorry()
{
 document.getElementById("incl").style.visibility="hidden"
 document.getElementById("sorry").style.visibility="visible"
}

function wr(txt)
{
 document.writeln(txt)
}

function ShowBG()
{
}

function OnLoad()
{
 if ( NotSuitBrowser() )
 {
   Sorry()

   return
 }

 var ifr=document.getElementById("ifr")
 ifr.src="w5open.jsp?MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SIMUL=1"
}

</script> 
</head>


<body onLoad="OnLoad()" bgcolor="black" >

 <div id="incl" align="center">
 <img src="w3iphone.jpg" width="80%" height="95%" >
 <table id="tblifr" style="width:50%;height:97%;position:absolute;left:25%;top:2%" >
 <tr>
 <td align="center" >
   <iframe id="ifr" width="85%" height="88%" bgcolor="white" >
   </iframe>
  </td>
 </tr>
 </table>
 </div>

 <div id="sorry" style="visibility:hidden;position:absolute;top:10px;background-color:black;color:yellow" >
 <pre>
 <p style="left:10%;font-size:<m:out expr='$$^W3FSZ(14)' />;<m:out expr='$$FONTFM^W3CSS' />" >
  Sorry , this site work correctly on browsers Google Chrome, FireFox (3.6+) , Safari (4+) and Opera (11.10+) only
 </p>
 <p style="left:10%;font-size:<m:out expr='$$^W3FSZ(12)' />;<m:out expr='$$FONTFM^W3CSS' />;color:white" >
 <script>
  var agn=navigator.userAgent
  var agn1=Parse(agn,";",1,6)
  var agn2=Parse(agn,";",7,30)
  document.writeln("Your user agent  : "+agn1)
  document.writeln(" "+agn2)
  document.writeln("")
  document.writeln("application Name : "+navigator.appName)
 </script>
 </p>
 </div>
</body>
</m:session>
</html>


















































































































































































