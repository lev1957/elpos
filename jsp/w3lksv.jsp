<html>
<!-- --------------------- w3lksv.jsp ----- -->
<head>
<title>Save customer data</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^W3CSS" />
</head>
<body>
<br><br>
<div align="center">

<table width="30%" border="0" style="font-size:<m:out expr='$$^W3FSZ' />" dir=<m:out expr="$$^%W1DIR" /> id="TblPsw" >
<tr>
  <td class="psw" width="40%"><m:exec expr='W $$^%W1DICT("USERCODE")' /></td>
  <td class="psw" dir="LTR"><input type="text" name="user" id="userid" style="width:100%"></td>
</tr>

<tr>
  <td class="psw"><m:exec expr='W $$^%W1DICT("PASSWORD")' /></td>
  <td class="psw" dir="LTR" ><input type="password" name="psw" id="pswid" style="width:100%" ></td>
</tr>
<tr>
  <td>&nbsp;</td>
  <td>
     <table border="0" width="100%" >
        <tr>
          <td align="center"><input type="button" value=<m:out expr='$$^%W1DICT("REGISTRY")' /> style="width:94%" onClick="Registry()" /></td>
        </tr>
        <tr>
           <td align="center"><input type="button" style="width:94%; color:red" value=<m:out expr='$$RPL^%L1FRM($$^%W1DICT("BACK2RSTRN")," ","&nbsp;")' /> onClick="window.location.replace('w3msd.jsp?JB=<m:out expr='+$G(%ARG("JB"))' />&FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />')" /></td>
        </tr>
     </table>
   </td>
</tr>

</table>
</m:session>
</body>
</html>





















