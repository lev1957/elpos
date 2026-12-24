<html>
<!-- -------------------- w4levprnhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function Back()
{
  var prm="w4repscrback.Back"
  BackHref("REPBACK",parent)
} 

function Print()
{
  /*
    var divexc=parent.rep.document.getElementById("excel")
    if (divexc !== null && divexc !== undefined )
    { 
     divexc.innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
     divexc.style.testAlign="center"
    }
   */
    ChangeFontSize(-1,parent.rep)
    parent.rep.print()
    ChangeFontSize(1,parent.rep)
}

function CSRPrint()
{
 var hrf=HrefWithoutFirst(parent.rep)
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=hrf+"&PRINT=1"
 //alert("hrf="+hrf)
 parent.rep.location.replace(hrf)
 Sleep(1)
 MsgA("PRINTOK")
}

function OnLoad()
{
}
</script>
</head>

<body onLoad='OnLoad()' style="<m:out expr='$$FONTFM^W3CSS' />" >

 <div id="repback" align="center" dir="<m:out expr='$$^%W1DIR' />" >

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
   <tr>
    <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$^%W1PCNMR' /> : </span>
      <m:out expr='$$^%W1DICT($$GET^%W1PRM("REPNAME"))' />
    </td>
   </tr>
  </table>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
     <td width="70%">&nbsp;</td>
     <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")' /></td>
     <td><m:exec expr='D ROUNDBUT^%W1JS("csrprint",$$^%W1DICT("CSRPRINT"),"CSRPrint()","color:green","wh,22,,180")' /></td>
     <td width="3%" >&nbsp;</td>
     <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































