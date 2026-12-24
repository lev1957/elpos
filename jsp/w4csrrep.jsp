
<html>
<!--  ----------- w4csrrep.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPORTS")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function Submit(PRM)
{
 if ( DatVld("MEDATE")===false ) return ; 
 if ( DatVld("ADDATE")===false ) return ; 

 var to="w4csrrep1.jsp?JB="+GetJB()+"&MEDATE="+GetVl("MEDATE:D")+"&ADDATE="+GetVl("ADDATE:D")+"&CODREP="+PRM+"&FIRST=1"

 GetId("mrq").style.visibility="visible"

 CallIfr(to,"ifr",self,10,"60%","84%","20%","13%")
}

function SaveBack()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
}

function Back()
{
 BackHref("HRFB")
}

function Print(PRM)
{
  var ifr = window.frames[0]
  var hrf= ifr.location.href
  //alert("hrf="+hrf)
  var dop=ParseTxt(ParseTxt(hrf,"&DOP=",2,2),"&",1,1)
  //alert("dop="+dop)
  //var dop =ifr.document.getElementById("dop")
  var prm='w4csrrep.Print;'+PRM+";"+GetVl("MEDATE:D")+";"+GetVl("ADDATE:D")+";"+dop
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINT^W4TELREP(PRM)' varName='PRM' varValue='prm' />
  MsgI("DONE")
}

function OnLoad()
{
}

function OnUnload()
{
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onUnload="OnUnload()"  >

<div align="center">
 <m:exec expr='D ^%W1HD($G(%ARG("NAMEREP")))' />

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td width="6%" align="center"><img id="calcid" src="w3calc.jpg" alt="Calculator" onClick="BOCalc('','','1')" style="cursor:pointer" /></td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("MEDATE",DTZ,$$^%W1DICT("FROMDATE"))' /> </td>      <td width="6%" align="center">
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDATE",DTZ,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td><input type="button" id="sbm" value="<m:out expr='$$^%W1DICT("SUBMIT")'/>" onClick="Submit('<m:out expr='$G(%ARG("PRM"))' />')" style="padding:4px;color:green" /></td>
      <td><input id="tdprint" type="button" id="print" value="<m:out expr='$$^%W1DICT("PRINT")'/>" onClick="Print('<m:out expr='$S($L($G(%ARG("CODREP"))):%ARG("CODREP"),1:$G(%ARG("PRM")))' />')" style="padding:4px;color:blue;display:none" ></td>
      <td><input type="button" id="back" value="<m:out expr='$$^%W1DICT("BACK")'/>" onClick="Back()" style="padding:4px;color:red" /></td>
   </tr> 

  </table>
  <div id="wait">
  <marquee id="mrq" style="visibility:hidden" direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <span style="color:green;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITREPORTCREATING")' /></span> 
  </marquee>

  </div> 
 </div>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body> 
</m:session>
</html>


















































































