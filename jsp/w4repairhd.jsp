<html>
<!-- ----------------------- W4REPAIRHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4REPAIRHD" D ^%W1ARG,^W3CSS K @$$^W4MAIN("TMPLAST") '/>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 AskSave()
 Exit()
}

function Exit()
{
 setCookie("ENDUPD"+GetJB(),"1",1)

 var p=parent
 var hrf="HRFB" 
 if ( window.top !== window.self ) hrf=hrf+"!"
 if (!BackHref(hrf,p))
 {
  p.location.replace("w4rpr.jsp?JB="+GetJB())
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
 if (chn == 0 ) return false ;

 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv)
 {
  if (Save(ShowGr)) return true
 } 
 return false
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

function GetBdHTML(ID)
{
  var bdid=bdId(ID)
  if ( bdid == null || bdid == undefined ) return ""
  if ( bdid.value == null || bdid.value == undefined ) return ""
  return bdid.innerHTML
}

function Save(ShowGr)
{
 //--- 915
 SaveScrollY(parent.bd)

 var tb=Tbl()
 var rowcng;
 var nom,prm,chn;
 var dat
 var a,prm,prm0,oved

 for ( var i=1; i<tb.rows.length ; i++)
 {
  nom=parent.bd.GetNom(i)
  dat=GetHTML("dat"+nom,parent.bd)
  prm0="w4repair.Save0;"+dat+";"
  //alert("nom="+nom)
  oved=GetNumHTML("oved"+nom,parent.bd)
  prm=prm0+oved
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLEAR^W4REPAIR(PRM)' varName='PRM' varValue='prm' /> 
 } 

 for ( var i=1; i<tb.rows.length ; i++)
 {
   nom=parent.bd.GetNom(i)
   //alert("nom="+nom)
   dat=GetHTML("dat"+nom,parent.bd)
   prm0="w4repair.Save;"+dat+";"
   //alert("nom="+nom)
   oved=GetNumHTML("oved"+nom,parent.bd)
   prm=prm0+oved+";"
   prm=prm+GetBdVl("selhrIN"+nom)+":"+GetBdVl("selmnIN"+nom)+";"
   prm=prm+GetBdVl("selhrOU"+nom)+":"+GetBdVl("selmnOU"+nom)+";"
   prm=prm+";<m:out expr='$G(%ARG("WHO"))' />"
   //alert("prm="+prm)
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4REPAIR(PRM)' varName='PRM' varValue='prm' /> 
   a=Trim(a)
   if ( a !== '1' )
   {
     MsgA("ERRORSAVINGWORKTIME",oved)
   } 

 } //-- for


 MsgA("SAVED")
 var a=getCookie("CLICKLEV"+GetJB())
 if ( a == '1' ) { return true}

 /*
 var show=confirm(Txt4Msg("SHOWWORKERMONTHTIME?"))
 if (show)
 {
  setCookie("REPBACKIFR"+GetJB(),"1",1)
  var to="w4levtypreport.jsp?JB="+GetJB()+"&MESTRING=<m:out expr='$G(%ARG("OVED"))' />&ADSTRING=<m:out expr='$G(%ARG("OVED"))' />&MEDAT=<m:out expr='$$MEDATREP^W4REPAIR($G(%ARG("MEDAT")))' />&ADDAT=<m:out expr='$$ADDATREP^W4REPAIR($G(%ARG("ADDAT")))' />&FROMRPR=1"
  CallIfr(to,"ifr",parent.bd,10,"90%","90%","5%","5%")
  return true
 }
*/
 return true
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
 <m:exec expr='S EEFROM="W4REPAIRHD" N MSD S MSD=$$GET^%W1PRM("MSD") W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" : "_$$^%W1DICT("WORKTIMEREPAIR")' />
</m:if> 
</td>
<td width="12%"></td>
<!--
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>
-->
<td><img src="w3close.jpg" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




