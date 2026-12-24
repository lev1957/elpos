<html>
<!-- ----------------------- W4RPRABS1HD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4RPRABS1D" D ^%W1ARG,^W3CSS K @$$^W4MAIN("TMPLAST") '/>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 AskSave()
 if (!BackHref("HRFB",parent))
 {
  parent.location.replace("w4rprabs.jsp?JB="+GetJB())
 }
}

function Tbl()
{
 var tb=parent.bd.Tbl()
 return tb
} 

function AskSave(ShowGr)
{
 var tb=Tbl()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.bd.GetNom(i)
   if (code < 0 ) continue;
   rowcng=bdId("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  if (chn == 0 ) return;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowGr)}
}

function bdId(ID)
{  return parent.bd.document.getElementById(ID) }

function GetBdVl(ID)
{
  var bdid=bdId(ID)
  if ( bdid == null || bdid == undefined ) return ""
  if ( bdid.value == null || bdid.value == undefined ) return ""
  return bdid.value
}

function Save(ShowGr)
{
 //--- 915
 SaveScrollY(parent.bd)

 var tb=Tbl()
 var rowcng;
 var nom,prm,chn;

 var prm="w4rprabs1phd.Save;<m:out expr='$G(%ARG("OVED"))' />"

 for ( var i=1; i<tb.rows.length ; i++)
  {
   nom=parent.bd.GetNom(i)
   //alert("nom="+nom)
   if (nom == "" ) continue; 
   prm=prm+GetBdVl("selhrIN"+nom)+":"+GetBdVl("selmnIN"+nom)
   prm=prm+";"+GetBdVl("selhrOU"+nom)+":"+GetBdVl("selmnOU"+nom)+";"
  } //-- for

 //alert("prm="+prm)
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4RPRAB1(PRM)' varName='PRM' varValue='prm' /> 

 if ( a !== '1' )
  {
   alert("Error !")
   return
  }

if (ShowGr)
 {
  parent.bd.location.replace(parent.bd.location.href) 
 }
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="25%">&nbsp;</td>
<td width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
<m:if expr='$$GET^%W1PRM("MSD")'>
 <m:exec expr='S EEFROM="W4RPRABS1HD" N MSD S MSD=$$GET^%W1PRM("MSD") W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" : "_$$^%W1DICT("WORKERABSENCECAUSE")' />
</m:if> 
</td>
<td width="12%"></td>
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>
<td><img src="w3close.jpg" name="back" id="back" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




