<html>
<!--  ----------- w4lkh.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Business management system</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4LKH" I +$G(%ARG("JB"))=0!$G(%ARG("NEW"))!$G(%ARG("MSD")) K JB,%ARG("JB")' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>

<m:exec expr='S EEFROM="W4LKH" D ^%W1ARG D INIT^W4LKH' /> 

<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide

var win=new Array(1)
win[0]=null;

function ShowHead()
{
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

  OpenWindow("w4lkmn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />",0)
  GetId("pswid").value=""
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
   var pswsis='<m:out expr='$$PSW^W3PRM' />'
    
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   //alert("ok")
   setCookie("PSW"+GetJB(),'1',1)
   var a=<m:serverExec expr='D PUT^%W1PRM("PSW",1) W 1' varName='PSW' varValue='psw' />
   return 1
}

function Password()
{
 var p=document.getElementById("pswid")
 if (p===null) return null;
 if (p===undefined) return null;
 return Clear(p.value)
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
 setCookie("FOCID"+GetJB(),"",0)
 <m:if expr='+$G(%ARG("MSD"))=0'>
  MsgI("NOTUSERNUMBER")
  GetId("pswtd").innerHTML="&nbsp;"
  GetId("pswsbm").style.visibility="hidden"
  return
 </m:if>

 <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  PswFocus()
  return
 </m:if>

}

</script>

</head>

<body onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($G(%ARG("MSD"))))' /> : </span>
    <m:out expr='$$^%W1DICT("BUSINESSMANAGEMENTSYSTEM")' />
   </td>
  </tr> 
 </table>

  <div align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
  <br>
  <table dir="<m:out expr='$$^%W1DIR' />" >
   <tr>
    <td id="pswtd">
     <m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;
     <input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead();Delay();}" >
     <td>
      <m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
     </td> 
    </tr>
  </table>

   <div align="center">
    <img src="w4lkhnm.png" />
    <br>
    <img src="w3coin.jpg" height="60%" style="border:ridge 2px" />
    <br><br>
    <span dir="RTL" style="font-size:8pt"><m:out expr='$$^%W1DICT("MYSTAMP")' /></span>
   </div
  </div>


</m:session>

</body> 
</html>


















































































