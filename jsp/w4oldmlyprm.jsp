<html>
<!-- -------------------- w4oldmlyprm.jsp ---------------- -->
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
   var prm="w4oldmlyprm.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4MLOPRM(PRM)' varName='PRM' varValue='prm' />  
   a=Trim(a)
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
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("OLDMLYPRM")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4MLOPRM")' />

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


















































































































































































