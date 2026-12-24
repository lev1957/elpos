<html>
<!-- -------------------- w3sndhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS I $G(MSD) D PUT^%W1PRM("MSD",MSD)' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide=0;
var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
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
   var pswsis='<m:out expr="$$PSW^W3PRM" />'
   if ( psw !== pswsis ) return 0.2
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function GetOrder()
{ 
 var ord=document.getElementById("orderid");
 if (ord==null || ord == undefined) return ""; 
 return ord.value
}

function GetRest()
{ 
 return "<m:out expr='$G(%ARG("MSD"))' />"
}

var tOut 
function ShowList()
{
 SbmRadio()
 clearTimeout(tOut)
 tOut=setTimeout(function(){ShowList()},180000)
}

var tmload,a,to
tmload=0
delay=60000

function SbmRadio()
{
  <m:if expr='+$G(%ARG("MSDR"))=0' >
   if ( CheckPassword() === 0) return ;
   if ( CheckPassword() <1 )
    { MsgA("PSWINVALID") ; PswFocus(); return ;}
  </m:if>

   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   var prm="&OKPSW=1" 
   var to="w3sndord.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MEDAT="+Dt("MEDAT")+"&ADDAT="+Dt("ADDAT")+"&ORDER="+GetOrder()+"&MSD="+GetRest()+"&MSDR="+<m:out expr='$G(%ARG("MSDR"))' />+prm
   parent.ord.location.replace(to)

} 


function OnLoad()
{
 //alert("JB=<m:out expr='$G(JB)' />")
 PswFocus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

 <m:if expr='$G(%ARG("MSDR"))' >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <m:exec expr='D PUT^%W3DEB("W3SNDHD","MSDR=MSDR")' />
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$NAME^W3MSDR(MSDR))' /> : </span>
     <m:out expr='$$^%W1DICT("SENDORDERSPROTOCOL")' />
     <m:if expr='$G(%ARG("MSD"))' >
      <m:out expr='" - "_$$^%W1DICT("RESTAURANT")_" """_$$H2U^%L1FRM($$NAME^W3MSD(%ARG("MSD")))_""""' />
     </m:if>

   </td>
  </tr>
  </table>
 </m:if>

 <m:if expr='+$G(%ARG("MSDR"))=0&$G(%ARG("MSD"))' >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$NAME^W3MSD(%ARG("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SENDORDERSPROTOCOL")' />

   </td>
  </tr>
  </table>
 </m:if>


 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" >
   <tr>
    <m:if expr='+$G(%ARG("MSDR"))=0'>
     <td><m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;<input type="password" id="pswid" name="psw" style="width:100" onKeyPress="if (event.keyCode ===13 ) {ShowList()}" >
     <input type="button" id="pswsbm" name="pswsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" style="color:green" onClick="clearTimeout(tOut);ShowList()" /></td>
    </m:if>

     <td>&nbsp;&nbsp;<m:out expr='$$^%W1DICT("ORDER")' />&nbsp;<input type="text" id="orderid" size="10" maxlength="7" /></td>
     <!--
     <m:if expr='$G(%ARG("MSDR"))' >
      <td><m:exec expr='D SELREST^W3SNDORD' /></td>
     </m:if>
     -->
     <td dir="LTR"><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
     <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",+$H+30,$$^%W1DICT("UNTILDATE"))' /> </td>
    <m:if expr='$G(%ARG("MSDR"))'>
     <td><input type="button" id="pswsbm" name="pswsbm" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" style="color:green" onClick="clearTimeout(tOut);ShowList()" /></td>
     <td><input type="button" id="back" name="back" value="<m:out expr='$$^%W1DICT("BACK")' />" style="color:red" onClick="parent.parent.hd.Stam()" /></td>
    </m:if>
   </tr> 
  </table>

 </div>
</m:session>
</body>
</html>


















































































































































































