<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
<title>sandwivh2</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<script language="javascript">AC_FL_RunContent = 0;</script>
<script src="w3anim.js" language="javascript"></script>

<script>

<%@ include file="w1proc.jsp" %>

function OnLoad()
{
 BgColor(document.body,"<m:out expr='$$BGBODY^W3CSS($$COLOR^W3PRM)' />")
}
var tm =null
function PlayMovie()
{
 if (tm !==null && tm !== undefined) clearTimeOut(tm)
 var mv=document.getElementById("movieid")
 mv.style.visibility="visible"
 tm=setTimeout("self.close()",7000)
}
</script>

</head>


<body onLoad="OnLoad()">
<!--url's used in the movie-->
<!--text used in the movie-->
<!-- saved from url=(0013)about:internet -->

<input type="button" value="Press Me" onClick="PlayMovie()" /> 

<div id="movieid" style="position:absolute;top:50;visibility:hidden" >
<table width="100%" border="0" align="center">
  <tr align="center">
    <td align="center">
 <script language="javascript">
 if (AC_FL_RunContent == 0) {
  alert("This page requires AC_RunActiveContent.js.");
 } else {
  AC_FL_RunContent(
   'codebase', 'http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0',
   'width', '450',
   'height', '450',
   'src', 'w3anim',
   'quality', 'high',
   'pluginspage', 'http://www.macromedia.com/go/getflashplayer',
   'align', 'middle',
   'play', 'true',
   'loop', 'true',
   'scale', 'showall',
   'wmode', 'window',
   'devicefont', 'false',
   'id', 'sandwivh2',
   'bgcolor', '#ffffff',
   'name', 'sandwivh2',
   'menu', 'true',
   'allowFullScreen', 'false',
   'allowScriptAccess','sameDomain',
   'movie', 'w3anim',
   'salign', ''
   ); //end AC code
 }
    </script>
      <noscript>
      <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="450" height="450" id="sandwivh2" align="middle">
        <param name="allowScriptAccess" value="sameDomain" />
        <param name="allowFullScreen" value="false" />
        <param name="movie" value="w3anim.swf" />
        <param name="quality" value="high" />
        <param name="bgcolor" value="#ffffff" />
        <embed src="w3anim.swf" quality="high" bgcolor="#ffffff" width="450" height="450" name="sandwivh2" align="middle" allowScriptAccess="sameDomain" allowFullScreen="false" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.co
</object>
      </noscript></td>
  </tr>
</table>
</div>
</m:session>
</body>
</html>
