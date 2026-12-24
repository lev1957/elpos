<html>
<!-- ----------------------- W3LKSHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 <m:if expr='$$DLVWEB^W4DLVCSR!$$ONLINE^W4DLVCSR'>
 var to="w3stam.jsp?JB="+GetJB()
 parent.location.replace(to)
 return
 </m:if>

 BackBO()
}

function Print()
{
 ChangeFontSize(-1,parent.bd)
 parent.bd.print()
}

function AskSave(Ask)
{
 //if (typeof Ask == 'undefined' ) { Ask=1; }

 var prm="w3lkshd.AskSave"
 var chng=getCookie("LKHSRV"+GetJB())
 setCookie("LKHSRV"+GetJB(),"",0)
 //alert("chng="+chng)
 if ( chng !== '1' ) return false ;

 var sv=confirm(Txt4Msg("SAVECHANGES")) ;
 if (!sv) return false; 
  
 var prm="w3lkshd.AskSave1"
 var a=<m:serverExec expr='D SAVEND^W3LKHSRV W 1' varName='PRM' varValue='prm' /> 

 MsgA("DONE")
 return true
}

function Search()
{
 var a=AskSave()
 GetId("dlvfree").checked=false
 GetId("credit").checked=false
 var to="w3lkhsrv.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&SRCH="+ClWeb(U2L(GetVl("srchtxt")))
 //alert("to="+to)
 var st='<p>&nbsp;</p><div style="text-align:center;font-size:<m:out expr='$$^W3FSZ(14)' />">WAIT ...</div>'
 parent.bd.document.writeln(st)
 setTimeout(function(){parent.bd.location.replace(to)},500)
}

function ShowRed()
{
  GetId("show").style.backgroundColor="red"
  GetId("show").style.color="yellow"
}

function Show()
{
 var a=AskSave()
 var dlvfree;
 var credit;

 if ( GetId("dlvfree").checked ) { dlvfree='1' }
 else { dlvfree='0' }
 if ( GetId("credit").checked ) { credit='1' }
 else { credit='0' }

 var to="w3lkhsrv.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&SRCH="+ClWeb(U2L(GetVl("srchtxt")))+"&DLVFREE="+dlvfree+"&CREDIT="+credit
 to=to+"&HBMAIL="+GetVl("hbmail")
 //alert("to="+to)
 parent.bd.location.replace(to)
}

function OnLoad()
{
}
</script>
</head>
<body onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
 <td width="3%">&nbsp;</td>
 <td width="<m:out expr='$S($$^W4TABLET=2:40,1:23)' />%" >
  <b><m:out expr='$$^%W1DICT("CUSTOMER2SEARCH")' /></b>&nbsp;
  <input type="text" id="srchtxt" > 
 </td> 
 <td width="4%">
  <m:exec expr='D ROUNDBUT^%W1JS("srchbtn",$$^%W1DICT("SEARCH"),"Search()",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:green;width:100%",",,"_$$BGHD^W3CSS($$COLOR^W3CSS))' />
 </td> 

 <m:if expr='($$^W4TABLET=2)=0'>
 <td style="font-size:<m:out expr='$$^W3FSZ(14)' />;text-align:left" >
  <m:exec expr='W "<span style=""color:yellow;font-size:"_$$^W3FSZ(11)_""">"_$$H2U^%L1FRM($$^W3MSDG(+MSD))_"</span> "_$$^%W1DICT("CREDITANDSERVISTABLE")' />
 </td>
 </m:if>

 <td width="<m:out expr='$S($$^W4TABLET=2:25,1:5)' />%">&nbsp;</td>

 <td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onClick="AskSave()" /></td>
 <td><img src="w3print.jpg" style="cursor:pointer" name="print" id="printid" alt="Print" onClick="Print()" /></td>
 <td><img src="w3close.jpg" style="cursor:pointer" name="back" id="backid" alt="Close" onClick="Back()" /></td>
</tr>
</table>

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
 <td width="3%">&nbsp;</td>
 <td>
  <b><m:out expr='$$^%W1DICT("SHOWCUSTOMERSDELIVERYFREE")' />&nbsp;</b>
  <input type="checkbox" id="dlvfree" onChange="ShowRed()" />
 </td>
 <td>
  <b><m:out expr='$$^%W1DICT("SHOWCREDITCUSTOMERS")' />&nbsp;</b>
  <input type="checkbox" id="credit" onChange="ShowRed()" />
 </td>
 <td
 >
  <b><m:out expr='$$^%W1DICT("SHOWMAILINVCUST")' />&nbsp;</b>
  <input type="checkbox" id="hbmail" onChange="ShowRed()" />
 </td>

 <m:if expr='($$^W4TABLET=2)=0'>
 <td width="22%">
  &nbsp;
 </td>
 </m:if>

 <td width="5%">
  <m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOW"),"Show()",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:green;width:100%",",,"_$$BGHD^W3CSS($$COLOR^W3CSS))' />
 </td> 

 <m:if expr='$$^W4TABLET=2'>
 <td width="1%">
  &nbsp;
 </td>
 </m:if>
</tr>
</table>
</m:session>
</body>
</html>




