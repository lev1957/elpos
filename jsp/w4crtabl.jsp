<html>
<!-- -------------------- w4crtabl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RPR")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function Back()
{
   if ( BackHref("HRFB") ) return

   self.location.replace("w4tables.jsp?JB="+GetJB())
} 

function ShowExistTables()
{
 var to="w4showtbl.jsp?JB="+GetJB()
 CallIfr(to,"ifr",self,10)
}

function CreateTables()
{
 var fromtbl=GetVl("fromtbl")
 var totbl=GetVl("totbl")
 var sugs=GetVl("sugs")

 if ( isNaN(fromtbl) || fromtbl == "" ) 
 {
   MsgA("TABLEISWRONG")
   GetId("fromtbl").select()
   return
 }
 if ( isNaN(totbl) || totbl == "" ) 
 {
   MsgA("TABLEISWRONG")
   GetId("totbl").select()
   return
 }

 if ( totbl < fromtbl )
 {
   MsgA("INVALIDRANGE")
   GetId("totbl").select()
   return
 }

 var to="w4crtabl.jsp?JB="+GetJB()+"&FROMTBL="+fromtbl+"&TOTBL="+totbl+"&SUGS="+sugs
 self.location.replace(to)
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

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GETP^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("CREATEGROUPTABLES")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4CRTABL' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































