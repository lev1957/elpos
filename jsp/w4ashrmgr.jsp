<html>
<!-- -------------------- w4ashrmgr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4ashrmgr.Submit;"
   var i,inner,idinner,vl

   prm=prm+CrTblPrm(Tbl)
   //alert("prm="+prm)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4ASHMGR(PRM)' varName='PRM' varValue='prm' />  
   Back()
} 

function Back()
{
  var prm="w4ashrmgr.Back"
  var a=<m:serverExec expr='D KILL^%W1PRM("PSWMGR") W 1' varName='PRM' varValue='prm' />  
  BackHref("HRFB")
} 

function ShowMgr()
{
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 var to="w4ashrmgr.jsp?JB="+GetJB()
 parent.location.replace(to)
}

function Password()
{
 var p=document.getElementById("pswid")
 if (p===null) return null;
 if (p===undefined) return null;
 return Clear(p.value)
}

function CheckPassword()
{
   var psw=Password()
   if ( psw === null || psw === undefined) { return 0;}
   if ( psw === '') return 0.1
   var pswsis='<m:out expr='$$PSWADM^W3PRM' />'
    
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   //alert("ok")
   var a=<m:serverExec expr='D PUT^%W1PRM("PSWMGR",1) W 1' varName='PSW' varValue='psw' />
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function OnLoad()
{
 <m:if expr='+$$GET^%W1PRM("PSWMGR")=0' >
  PswFocus()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

 <m:if expr='+$$GET^%W1PRM("PSWMGR")=0' > 
  <div align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
  <br>
  <table dir="<m:out expr='$$^%W1DIR' />" >
   <tr>
    <td>
     <m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;
     <input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowMgr();Delay()}" >
     <td>
      <m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowMgr()","color:green","wh,22")' /></td>
     </td> 
     <td>
      <m:exec expr='D ROUNDBUT^%W1JS("pswback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
     </td> 
    </tr>
  </table>
  </div>
 </m:if>


 <m:if expr='+$$GET^%W1PRM("PSWMGR")' > 
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("SYSTEMMANAGER")' />

   </td>
  </tr>
  </table>

   <m:exec expr='D ^%W1FREPA("W4ASHMGR")' />
   <br />
   <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
    </tr> 
   </table>


 </m:if>

 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































