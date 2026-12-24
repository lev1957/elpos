<html>
<!-- -------------------- w4maazback.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4mail.jsp" %>

function ShowConc()
{
 var href=HrefWithoutFirst(parent.rep,"&RKZ")
 parent.rep.location.replace("w3stam.jsp?JB="+GetJB()+"&TXT=WAIT")
 setTimeout(function(){parent.rep.location.replace(href+"&RKZ=1")},500)
}

function ShowDet()
{
 var href=HrefWithoutFirst(parent.rep,"&RKZ")
 parent.rep.location.replace("w3stam.jsp?JB="+GetJB()+"&TXT=WAIT")
 setTimeout(function(){parent.rep.location.replace(href+"&RKZ=0")},500)
}

function ShowPrtNoDep()
{
 var vl=GetVl("prtnodep")
 var href=HrefWithoutFirst(parent.rep,"&PRTNODEP")
 
 parent.rep.location.replace("w3stam.jsp?JB="+GetJB()+"&TXT=WAIT")
 setTimeout(function(){parent.rep.location.replace(href+"&PRTNODEP="+vl)},500)
}

function Back()
{
 <m:if expr='+$G(%ARG("MNREP"))=0'> 
  BackHref("REPBACK",parent)
 </m:if>

 <m:if expr='+$G(%ARG("MNREP"))'> 
  BackHref("REPBACK",parent.rep)
 </m:if>
} 

function Print()
{
    var divexc=parent.rep.document.getElementById("excel")
    if (divexc !== null && divexc !== undefined )
    { 
     divexc.innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
    }
    parent.rep.print()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div id="maazback" align="center">

 <m:exec expr='D ^%W1HD($$GET^%W1PRM("REPNAME"))' />

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td width="10%" >&nbsp;</td>

      <td><m:out expr='$$^%W1DICT("SHOWNODEPREP")' /><input type="checkbox" id="prtnodep" <m:out expr='$S($G(%ARG("PRTNODEP")):"checked=""checked""",1:"")' /> onClick='ShowPrtNoDep()' /></td>
      <td>&nbsp;</td>

      <td><m:out expr='$$^%W1DICT("DETAILED")' /><input type="radio" name="sik" <m:out expr='$S($G(%ARG("RKZ")):"",1:" checked=""checked""")' /> onClick='ShowDet()' /></td>
      <td>&nbsp;</td>
      <td><m:out expr='$$^%W1DICT("CONCENTRATED")' /><input type="radio" name="sik" <m:out expr='$S($G(%ARG("RKZ")):"checked=""checked""",1:"")' /> onClick='ShowConc()' /></td>
      <td width="16%" >&nbsp;</td>
      <td>
       <img src="w3calc.jpg" alt="Calculator"
        onClick="parent.rep.BOCalc('25','60')"
        style="cursor:pointer"
       />
      </td>
      <%@ include file="w4btnmail.jsp" %>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")' /></td>
      <td width="3%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































