<html>
<!-- ----------------------- W4TBMNLNETHD.JSP ------------ -->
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
 var chn=getCookie("tbmnlnet"+GetJB())
 //alert("chn="+chn)
 if ( chn !== null && chn !== undefined )
 {
  if ( chn == '1' )
  { 
    Save(1)
  }
  setCookie("tbmnlnet"+GetJB(),"",0)
 }

 var to="w3stam.jsp?JB="+GetJB()
 parent.location.replace(to)
}

var chn=0

function AddChn()
{ chn=chn+1; }


function AskSave()
{
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(0)}
}
 
function Save(Ask)
{
 if (typeof Ask == 'undefined' ) Ask=1
 //alert("Save.Ask="+Ask)

 if (+Ask !==0) 
 { var sv=confirm(Txt4Msg("SAVECHANGES")) ;
   if (!sv) return; 
 } 

 var prm="w4tbmnlnethd.Save;"
 var t=GetId("Tbl",parent.bd)
 var i,cd,nm,tel,mail

 for ( i=1 ; i < t.rows.length ; i++ )
 {
   cd=GetTbTxtVl(t,i,0)
   nm=GetTbTxtVl(t,i,1)
   nm=ClrRkv(nm)
   tel=GetTbTxtVl(t,i,2)
   mail=GetTbTxtVl(t,i,3)

   prm=prm+cd+"~"+nm+"~"+tel+"~"+mail+";"
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVEND^W4TBMNLN(PRM)' varName='PRM' varValue='prm' /> 
 //alert("Save.a="+a)

 MsgA("DONE")
 
 setCookie("tbmnl"+GetJB(),"0",0)
 
 var href=parent.bd.location.href
 //alert("href="+href)
 parent.bd.location.replace(href)
 //Back()

}

function ShowPage(VL)
{
  //alert(1)
  AskSave(false)
  parent.bd.location.replace("w4tbmnlnet.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />") 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="20%" >&nbsp;
</td> 
<td style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT($$HD^W4TBMNLN)' />
</td>
<td width="15%">&nbsp;</td>

<td><img src="w3save.jpg" style="cursor:pointer" name="save" id="saveid" alt="Save" onMouseUp="Save(0)" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" style="cursor:pointer" name="back" id="back" alt="Close" onMouseUp="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




