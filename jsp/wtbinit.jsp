<html>
<!-- -------------------- wtbinit.jsp ---------------- -->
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
   var prm="wtbinit.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^WTBINIT(PRM)' varName='PRM' varValue='prm' />  
   //alert("a="+a)
   if ( a !== "OK" )
   {
    MsgA("DATAINVALID")
    GetId(a).select()
    GetId(a).focus()
    return
   }

   MsgA("DONE")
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
  <m:exec expr='D ^%W1HD("TENBISPARAMETERS")' />

  <m:exec expr='D ^%W1FREPA("WTBINIT")' />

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


















































































































































































