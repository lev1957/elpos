<html>
<!-- -------------------- w4tkdoc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TKDOC")' />
</m:if>
<m:exec expr='D ^W3CSS D INIT^W4TKDOC' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4lkadr.jsp" %>

function NewDoc()
{
   PutHrf("HRFITK",HrefWithoutFirst(self))
   
   var cdvl=GetVl("supplcd")
   var dep=GetVl("dep")
   var arrhow=document.getElementsByName("how")
   if ( arrhow[0].checked ) { how='0' }
   else if ( arrhow[1].checked ) { how='1' }
   else { how='2' }

   if (!TestCode(cdvl,"TST","supplcd")) { ShowPage("");return false }
   if ( !CheckData("supplcd","supplnm") ) { return false }

   var dat=GetVl("DAT:D")
 
   if ( !DatVld("DAT") || dat== "" || dat==".." ) 
   {
     MsgA("DATENOTVALID")
     return false
   }

   var prm="w4tkdoc.NewDoc;"+dat
   var vlddat=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLDDAT^W4TKDOC(PRM)' varName='PRM' varValue='prm' />
   vlddat=Trim(vlddat)
   if ( vlddat == '0' )
   {
     MsgA("DATENOTVALID")
     return false
   }

   to="w4tkdocidk.jsp?JB="+GetJB()+"&SPK="+cdvl+"&DEP="+dep+"&DAT="+dat+"&HOW="+how+"&FIRST=1"
   //alert("to="+to)

   self.location.replace(to)
   return true
} 


function Back()
{
   if ( BackHref("HRFB") ) { return ; }
} 

function ShowDoc(Number)
{
 PutHrf("HRFITK",HrefWithoutFirst(self))

 var arrhow=document.getElementsByName("how")
 if ( arrhow[0].checked ) { how='0' }
 else if ( arrhow[1].checked ) { how='1' }
 else { how='2' }

 var prm="w4tkdoc.ShowDoc;"+Number
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LHBCUR",PRM) W 1' varName='PRM' varValue='prm' />
 var to="w4tkdocidk.jsp?JB="+GetJB()+"&NUMBER="+Number+"&SHOW=1"
 to=to+"&HOW="+how
 self.location.replace(to)
} 

function ShowListDocs()
{
 ShowInvoices("ITK") 
}

function OnLoad()
{
 KillChangeCd()
 <m:if expr='$G(%ARG("ER"))'>
   //alert("Load")
   FocSelID("supplcd")
   return
 </m:if>

 <m:if expr='+$G(%ARG("ER"))=0'>
  <m:if expr='$G(%ARG("CODE"))=""' >
   FocSelID("supplcd")
  </m:if>
  SetScrollY("SCRY")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("TKDOCS")' /> 

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4TKDOC' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































