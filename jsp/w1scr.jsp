
<html>
<!--  ----------- w1scr.jsp ------------- -->      
<head>
<title>Screen Editor</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1SF")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) Edit()
 if ( ev.which == 13 ) Edit()
}

function Clear(scr)
{
 scr=scr.replace(/\(/g,'$28')
 scr=scr.replace(/\)/g,'$29')
 scr=scr.replace(/\"/g,'$22')
 scr=scr.replace(/\+/g,'$2B')
 return scr
}

function Search()
{
 var find=GetVl("scr")
 var to="w4find.jsp?JB="+GetJB()+"&GL=SCR&FIND="+find+"&ID=scr&DIR=LTR"
 CallIfr(to,"ifr",self,10,"20%","80%","30%","15%")
}

function Edit() 
{
 var scr=GetVl("scr")
 if ( scr == "" )
 {
   MsgA("FILL SCREEN CODE")
   return
 }
 scr=Clear(scr)

 var to="w1scr1.jsp?JB="+GetJB()+"&SCR="+scr.toUpperCase()+"&OPT=1"
 //alert("w1scr1.to="+to)
 self.location.replace(to)
}

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}


function OnLoad()
{
 GetId("scr").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />;border:double 4px lightgrey" width="100%" border="0">
  <tr>
   <td dir="LTR">
    SCREEN NAME : <input id="scr" type="text" size="10" >
    &nbsp; 
    &nbsp;
    <button onClick="Search()">Search</button> 
   </td>
   <td width="20%" ></td> 
   <td>
    <input type="button" value="Edit" onClick="Edit()" >
   </td>
   <td>
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr> 
 </table>
 <p></p>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body> 
</html>


















































































