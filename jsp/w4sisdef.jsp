<html>
<!-- -------------------- w4sisdef.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4sisdef.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4SISDEF(PRM) W 1' varName='PRM' varValue='prm' />  
   Back()
} 

function Back()
{
   if ( BackHref("HRFB") ) return
   self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("PASSWORDSDEFINITION")' /> 

  <m:if expr='+$$PSWDRG^W4PRM=0'>
   <m:exec expr='D ^%W1FREPA("W4SISDEF")' />
  </m:if>
  <m:if expr='+$$PSWDRG^W4PRM'>
   <m:exec expr='D ^%W1FREPA("W4SISDF")' />
  </m:if>

  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































