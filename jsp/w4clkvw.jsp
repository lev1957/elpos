<html>
<head>
<!-- ----------------------- w4clkvw.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr="D ^%W1ARG,^W4CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>

function VP()
{
 return '<m:out expr='$G(%ARG("VP"))' />'
}

function VZ()
{
 return '<m:out expr='$G(%ARG("VZ"))' />'
}

function MsgI(Txt,Prm)
 {
  //alert("w4clkvw.MsgI.Txt="+Txt)
  var win=self
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,"","","","","300","1")
 }

function MsgClose()
 {
   document.getElementById("ifrmsg").style.visibility = "hidden"
   var ok=getCookie("OKCLK"+GetJB())
   setCookie("OKCLK"+GetJB(),"",0)
   if ( ok !== null && ok !== undefined ) 
   {
    if ( ok == '1' )
    {
     if ( BackHref("HRFCLK",parent) ) return
     var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1"
     parent.location.replace(to)
     return
    }
   }

   var to="w4clk.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&FIRST=1"
   parent.location.replace(to)
   document.getElementById("ifrmsg").src=""
   return true
 }

function Back(msd)
 {
  var to="w4opt.jsp?JB="+GetJB()
  //alert(to)
  self.location.replace(to)
 }

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function OnLoad()
{
 <m:if expr='$L($$SPA^%L1FRM($G(%ARG("MSG"))))' >
   MsgI("<m:out expr='$G(%ARG("MSG"))' />")
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()">

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />" class="sheetheader" >
   <m:exec expr='W $$^%W1DICT("PRESENTWATCH")' />
  </td>
 </tr>
 </table>

<m:exec expr="D ^W4CLKVW" />

</m:session>
</body>
</html>



























