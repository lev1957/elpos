
<html>
<!--  ----------- w4repnet.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4REPNET" S:$G(%ARG("MSD"))="" %ARG("MSD")=1000 D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4NETREP")' />
</m:if>

<m:exec expr='D ^W4BGBODY D PUT^%W1PRM("REPNET",1) D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD")) D ^W4CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function PswOK()
{
}

function ShowHead()
{
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 var to="w4repnet.jsp?JB="+GetJB() //+"&OLD=1"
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

function MrkmReport()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB-S",hrf)

 self.location.replace("w4mrkm.jsp?JB="+GetJB()+"&FIRST=1")
}

function MrkgReport()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB-S",hrf)

 self.location.replace("w4mrkg.jsp?JB="+GetJB()+"&FIRST=1")
}
function MrkZReport()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB-S",hrf)

 self.location.replace("w4zmrk.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsReports()
{
 //self.location.replace("w4dp.jsp?JB="+GetJB()+"&FIRST=1")
}

function Items()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB2M-S",hrf)
 self.location.replace("w4mitems.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />&FIRST=1")
}

function Back(opt)
{
 self.location.replace("w4repnet.jsp?JB=0&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function OnLoad()
{
 <m:if expr='+$$GET^%W1PRM("PSW")=0' > 
  GetId("pswid").focus()
 </m:if>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$NAME^W4GFUCI)' /> : </span>
    <m:out expr='$$^%W1DICT("QUERIESANDREPORTS")' />
   </td>
  </tr> 
 </table>

 <div align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >

 <m:if expr='+$$GET^%W1PRM("PSW")=0' > 
  <br>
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
 </m:if>

 <m:if expr='+$$GET^%W1PRM("PSW")' > 
  <m:exec expr='D ^%W1WEBMN("REPNET")' />
 </m:if>

</m:session>

</body> 
</html>


















































































