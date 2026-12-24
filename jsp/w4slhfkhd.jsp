<html>
<!-- -------------------- w4hfkhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN' />

<script>

<%@ include file="w1proc.jsp" %>

function Show()
{
 var to="w4slhfkbd.jsp?JB="+GetJB()+"&JB="+GetJB()+"&DAT="+GetVl("DAT")
 parent.bd.location.replace(to)
}

function Back()
{
 if ( BackHref("HRB",parent) ) return ;
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&DLVCSR=1"
 parent.location.replace(to)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SLHFKMZM")' />

   </td>
  </tr>
  </table>

  <br>
  <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="50%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td width="20%" dir="LTR"><m:exec expr='S %W1DAT("CLND")="2;181;180" D ^%W1DAT("DAT",$$^W4DZ,$$^%W1DICT("TODATE"))' /> </td>
      <td width="10%">&nbsp;</td>

      <td><m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOW"),"Show()","color:green","wh,22")' /></td>
      <td>&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
      <td>&nbsp;</td>
      <td><img id="calcid" src="w3calc.jpg" alt="Calculator" onClick="parent.bd.BOCalc('','','1')" style="cursor:pointer" /></td>
 
   </tr> 

  </table>

 </div>
</m:session>
</body>
</html>


















































































































































































