<html>
<!-- -------------------- w3mslpic.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W4MAIN")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3MSLPIC" D KILL^%W1PRM("ENDSENDING") D ^%W1ARG,^W3CSS' /> 

<m:exec expr='S EEFROM="W3MSLPIC" D:+$G(MSD) PUT^%W1PRM("MSD",MSD) S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />

<script>
<%@ include file="w1procg.jsp" %>

var t

function Back()
{
 if ( BackHref("HRFB") ) return
 self.location.replace("w4bo.jsp?JB="+GetJB())
}

function Show()
{
  GetId("divbut").style.visibility="hidden"
  var prm="w3mslpic.Show"
  var endloop=<m:serverExec expr='W +$$GET^%W1PRM("ENDSENDING")' varName='PRM' varValue='prm' />
  //alert("endloop="+endloop)
  var a;

  prm="w3mslpic.Show.1;"+GetJB()
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4BGVW(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)

  var prev=+ParseTxt(a,";",1,1)
  var last=+ParseTxt(a,";",2,2)

  var tb=GetId("TblMsg")
  var txt,tr,td,i

  for (i=+prev+1 ; i<last ; i++ )
  {
    prm="w3mslpic.Show.1;"+i
    txt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TXT^W4BGVW(PRM)' varName='PRM' varValue='prm' />
    var lastrow=tb.rows.length
    tr=tb.insertRow(tb.rows.length)
    tr.insertCell(0)
    //alert("i="+i+" prev="+prev+" last="+last+" lastrow="+lastrow+" txt="+txt)
    tr.cells[0].innerHTML=txt
    scrollBy(0,25)
  }

  if ( +endloop == 1 )
   {
    clearTimeout(t)
    a=<m:serverExec expr='D KILL^%W1PRM("ENDBACKUP") K @$$^W4MAIN("TMP") W 1' varName='PRM' varValue='prm' />
    GetId("divbut").style.visibility="visible"
    GetId("start").style.visibility="hidden"
    scrollBy(0,50)
    return
   }

  t=setTimeout(function(){Show()},1000)
}

function OnLoad()
{
}
</script>
</head>

<body onload="OnLoad()" >
 <div align="center" >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("PICTURES2MISHLOHIM")' />

   </td>
  </tr>
  </table>

 <table id="TblMsg" dir="<m:out expr='$$^%W1DIR' />" >
  <tr><td>&nbsp;</td></tr> 
 </table>

 <m:exec expr='J ^W3MSLPIC($G(JB))' />

 <div id="divbut">
  <table dir="<m:out expr='$$^%W1DIR' />">
   <tr>
      <td width="90%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("start",$$^%W1DICT("START"),"Show()","color:green;font-weight:bold","wh,22,,70")' /></td>
      <td width="4%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold","wh,22,,70")' /></td>
   </tr>
  </table>
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrglob" class="ifr"></iframe>
</div>
</body>
</m:session>
</html>


















































































































































































