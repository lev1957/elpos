<html>
<!-- -------------------- w3fdbhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />
<m:if expr='$L($G(MSD))' > 
 <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<%@ include file="w1proc.jsp" %>

function ShowList()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 
   var to="w3fdbbd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MEDAT="+Dt("MEDAT")+"&ADDAT="+Dt("ADDAT")+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
   //alert("to="+to)
   parent.bd.location.replace(to)
} 


function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

 <m:if expr='$L($G(MSD))' >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

    <m:exec expr='D PUT^%W3DEB("W3FDBHD","MSD=MSD")' />
    <m:if expr='+$$GET^%W1PRM("PR800")=0' >
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
     <m:out expr='$$^%W1DICT("FEEDBACK")' />
    </m:if> 

   </td>
  </tr>
  </table>
 </m:if>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
     <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("MEDAT",$H-100,$$^%W1DICT("FROMDATE"))' /> </td>
     <td dir="LTR"><m:exec expr='S %W1DAT("ALIGN")="left" D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>
     <td><m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowList()","color:green","wh,22")' /></td>
   </tr>
 </table>
</div>

</m:session>
</body>
</html>


















































































































































































