<!-- ------------------- w4msga.jsp --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<head>
<style>
 <%@ include file="w3.css" %>
 <m:out expr='$$FONTFM^W4CSS1' />
</style>

<meta name="viewport" content="width=device-width, initial-scale=1">

<m:exec expr='S %ARG("TXT")=$G(%ARG("TXT")) I %ARG("TXT")="",$L($G(%ARG("MSG"))) S %ARG("TXT")=%ARG("MSG")' />

<script>
function OK()
{
 var prm=""
 parent.MsgOK()
 Close()
} 

function Cancel()
{
 var prm=""
 if ( typeof parent.MsgCancel == 'function' )
 {
  parent.MsgCancel()
 }
 Close()
}

function Close()
{
 <m:if expr='$L($G(%ARG("CLOSE")))' >
  eval('<m:out expr='%ARG("CLOSE")' />')
 </m:if>

 if ( typeof parent.MsgClose == 'function' )
 {
  parent.MsgClose()
 }

 //document.getElementById('id01').style.display='none'
}

function OnLoad()
{
 document.getElementById('id01').style.display='block'
}

</script>
</head>


<m:exec expr='I $G(%ARG("STYLE"))="" S %ARG("STYLE")="font-size:"_$$^W3FSZ(18)_";background-color:yellow"' /> 

<body onLoad="OnLoad()" style="<m:out expr='$TR($G(%ARG("STYLE")),"#","")' />"  >

 <div id="id01" class="w3-modal" >
   <div class="w3-modal-content" style="position:absolute;top:0;left:0;width:100%;height:100%" >

     <div class="w3-container" align="center" dir=<m:out expr='$$^%W1DIR' /> >
        <br />
         <m:out expr='$$^%W1DICT($G(%ARG("TXT")),$G(%ARG("PRM")))' />
        <br />

        <m:if expr='$G(%ARG("KIND"))=1!($G(%ARG("KIND"))="")'>
         <div align="center" >
          <br />
          <input type="button" style="width:80px;height:50px" value=" Close " onClick="Close()" />
          </div>
        </m:if>

        <m:if expr='$G(%ARG("KIND"))=2'>
         <div align="center" >
          <br />
          <input type="button" style="width:80px;height:50px" value=" OK " onClick="OK()" />&nbsp;
          <input type="button" style="width:80px;height:50px" value=" Cancel " onClick="Cancel()" />
         </div>
        </m:if>
        <br />
     </div> 

   </div>
  </div>

</m:session>
</body>

</html>



























