<html>
<!-- -------------------- w4pic4gr1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

function ClickOnPicture(gr,pic)
{
 var prm="w4pic4gr1.ClickOnPicture;"+gr+";"+pic
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICK^W4PIC4GR(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 Res(a)
}

function Delete(gr)
{
 var prm="w4pic4gr1.Delete;"+gr
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DEL^W4PIC4GR(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 Res(a) 
}

function Res(a)
{
 if ( isNaN(a) )
 {
  MsgI(a)
  return
 }

 if ( a !== '0' )
 {
   MsgI("ERROR "+a )
   return
 } 

 parent.location.reload()
}  


function Close()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("PICTURES4GROUPS")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D SHOWPIC^W4PIC4GR' />


 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>

