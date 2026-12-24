<html>
<!-- -------------------- wmsetup.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="wmproc.jsp" %>
<%@ include file="w4prmfind.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="wmsetup.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^WMSETUP(PRM)' varName='PRM' varValue='prm' />  
   a=Trim(a)
   //alert("a="+a)
   if ( ParseTxt(a,"\\",0) !== '0' && a.indexOf("\\")<0 )
   {
     MsgFoc(a,"CODEMUSTBEFILLED")
     return
   }
   
   if ( ParseTxt(a,"\\",0) !== '0' )
   {
     WmMsg(a)
     Sleep(2)
   }
   if ( ParseTxt(a,"\\",0) == '0' )
   {
     MsgI("DONE")
     Sleep(2)
   }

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
  <m:exec expr='D ^%W1HD("MULTYPASSPARAMETERS")' />

  <m:exec expr='D ^%W1FREPA("WMSETUP")' />

  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































