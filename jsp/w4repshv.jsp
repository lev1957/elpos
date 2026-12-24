<html>
<!-- -------------------- w4repshv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPSHV")' />
</m:if>
<m:exec expr='S EEFROM="W4SHVREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4search.jsp" %>
<%@ include file="w3calc.jsp" %>

function Print()
{
   var divbut=GetId("divbut")

   if ( divbut !== null && divbut !== undefined ) 
    { divbut.style.visibility = "hidden" }

   self.print()
   setTimeout(function(){Back()},PRINTDELAY)
} 

function CSRPrint(asm,dat)
{
 var prm='w4shvrep.CSRPrint;'+asm+';'+dat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4DUMP(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 var er=ParseTxt(a,";",1,1)
 var er1=ParseTxt(a,";",2,2)
 if ( er == '0' ) { MsgIfr(self,"ifrmsg","PRINTED");return }
 if (er1 !== "" ) { MsgIfr(self,"ifrmsg",er1,er);return }
 MsgIfr(self,"ifrmsg",er)
}

function Back()
{
  parent.ifrHide('MUST')
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' style="background-color:white;user-select:none" >

 <div align="center" style="background-color:white" >

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($G(MSD)))' /> : </span>
     <m:out expr='$$^%W1DICT("SHVADETAILS")' />

   </td>
  </tr>
  </table>
  <br />

  <m:exec expr='D ^W4REPSHV($G(%ARG("ASM")))' />

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































