<html>
<!-- -------------------- w4kaka4.jsp -------------    --- -->
<!--  FOR REPORT YOU NEED CREATE ^SCR(COD) & ^SHP(COD_"s")  -->
<!--  ALL REKVIZITS TO BE ASKED MUST BE DECLARED OUTPUT="NO"-->
<!--  ^SHP(COD_"s") ":" -> "|"                              -->
<!--  ^W4REPSCR(COD)- REPNAME;PROC FOR CHECK PARMS;SCR;PROG -->
<!--  GLOBAL FOR SHOW/PRINT - @$$^W4MAIN("TMPREP")@("P" & ("G"
<!-- ------------------------------------------------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS,KILL^W4LKH,KILL^%W1PRM("CURSORT"),PUT^%W1PRM("REPN",$G(%ARG("REPN")))'/>

<script>

<%@ include file="w1proc.jsp" %>

function OnLoad()
{
}

function OnUnload()
{
}

</script>
</head>

<body onLoad='OnLoad()' onUnload='OnUnload()' onMouseDown='ifrHide()' >

 <div align="center">
  <m:exec expr='D ^%W1HD($G(%ARG("REPN")),1)' />

  <m:exec expr='D ^%W1FREPA($$SCR^W4REPSCR($G(%ARG("REPN"))))' />

  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































