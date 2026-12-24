<html>
<!--  ----------- w4hzmc.jsp ------------- -->      
<head>
<title>Price offer</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4HZMC" I $G(%ARG("NEW"))!$G(%ARG("MSD")) K JB,%ARG("JB")' /> 
<m:exec expr='S EEFROM="W4HZMC" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4HZMC")' />
</m:if>
<m:exec expr='D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4HZMC" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4HZMC" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function ShowDoc(Nom)
{
 SaveBack(Nom)
 self.location.replace("w4hzmhcvw.jsp?JB="+GetJB()+"&NOM="+Nom)
}

function NewDocument()
{
 SaveBack()
 self.location.replace("w4hzmhc.jsp?JB="+GetJB())
}

function SaveBack(nom)
{
 var hrf=HrefWithoutFirst(self)
 if ( typeof nom == 'undefined' ) { nom="0" }
 hrf=HrefWithoutPrmS(hrf,"&CURLINE")

 if ( +nom>0 ) { hrf=hrf+"&CURLINE="+nom }

 PutHrf("HRFBC",hrf)
}

function Back()
{
  BackHref("HRFB")
} 

function ShowHead()
{
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 var to="w4hzmc.jsp?JB="+GetJB()+"&OLD=1"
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
   var pswsis='<m:out expr='$$PSW^W3PRM' />'
    
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   //alert("ok")
   var a=<m:serverExec expr='D PUT^%W1PRM("PSW",1) W 1' varName='PSW' varValue='psw' />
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
 <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  PswFocus()
  return
 </m:if>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$GET^%W1PRM("PSW")=0' > 
  <div align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
  <table dir="<m:out expr='$$^%W1DIR' />" >
   <tr>
    <td>
     <m:out expr='$$^%W1DICT("PASSWORD")' />&nbsp;
     <input type="password" id="pswid" name="psw" size="8" onKeyPress="if (event.keyCode ===13 ) {ShowHead();Delay()}" >
     <td>
      <m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"ShowHead()","color:green","wh,22")' /></td>
     </td> 
    </tr>
  </table>
  </div>
 </m:if>

 <m:if expr='+$$GET^%W1PRM("PSW")' > 

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("HZMH")' />
   </td>
  </tr> 
 </table>

  <m:exec expr='D ^W4HZMC' />
 </m:if>

</m:session>

</body> 
</html>


















































































