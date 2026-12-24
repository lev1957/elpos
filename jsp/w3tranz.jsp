<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<m:exec expr='D ^%W1ARG,^W3CSS S:+$G(%ARG("SUM"))=0 %ARG("SUM")=1' />
<head>
 <meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
 <title>Tranzila Test</title>
</head>
<m:exec expr='D ^%L1TS' />
<body dir="rtl">

 <form action="https://secure5.tranzila.com/cgi-bin/tranzila31.cgi" method="POST" onReset="parent.location.replace('<m:out expr='$$WEB^W3MAIN' />w3ordvw.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&COMPRVIEW=1')" >

     <input type="hidden" name="supplier" value="restaway">
     <input type="hidden" name="cc_company" value="<m:out expr='$G(%ARG("MSD"))'/>" >
     <input type="hidden" name="user_name" value="<m:out expr='$$H2U^%L1FRM($G(%ARG("MSD1")))'/>" >
     <input type="hidden" name="order_id" value="<m:out expr='$G(%ARG("JB"))' />" >
     <input type="hidden" name="cc_address" value="<m:out expr='$$H2U^%L1FRM($G(%ARG("KTV")))' />" >

     <table align="center" dir="<m:out expr='$$^%W1DIR'/>" >
      <tr>
        <th colspan="2" style="text-align:center;font-size:<m:out expr='$$^W3FSZ(14)'/>;color:red"><m:out expr='$$^%W1DICT("INPUTDATA")' /></th>
      </tr>

      <tr>
       <td><m:out expr='$$^%W1DICT("TRANSUM")'/></td>
       <td><input type="text" name="sum" value="<m:out expr='+$G(%ARG("SUM"))' />" readonly="readonly" /></td>
      </tr>

      <tr>
        <td><m:out expr='$$^%W1DICT("CRCARDNUMBER")'/></td>
        <td><input type="text" name="ccno"></td>
      </tr>

      <tr>
        <td><m:out expr='$$^%W1DICT("CRCARDPERIOD")' /></td>

        <td>
         <select name="expmonth">
           <option value="01">01</option>
           <option value="02">02</option>
           <option value="03">03</option>
           <option value="04">04</option>
           <option value="05">05</option>
           <option value="06">06</option>
           <option value="07">07</option>
           <option value="08">08</option>
           <option value="09">09</option>
           <option value="10">10</option>
           <option value="11">11</option>
           <option value="12">12</option>
          </select>

          <select name="expyear">
            <option value="09">2009</option>
            <option value="10">2010</option>
            <option value="11">2011</option>
            <option value="12">2012</option>
            <option value="13">2013</option>
            <option value="14">2014</option>
            <option value="15">2015</option>
            <option value="16">2016</option>
           </select>
        </td>
      </tr>

      <tr>
         <td><m:out expr='$$^%W1DICT("FIRSTNAME")'/></td>
         <td><input type="text" name="first_name" value="<m:out expr='$$H2U^%L1FRM($$CNWEB^%L1FRM($G(%ARG("FIRSTNAME"))))' />" ></td>
      </tr>

      <tr>
         <td><m:out expr='$$^%W1DICT("LASTNAME")' /></td>
         <td><input type="text" name="last_name" value="<m:out expr='$$H2U^%L1FRM($$CNWEB^%L1FRM($G(%ARG("LASTNAME"))))' />" ></td>
      </tr>
      
      <tr><td colspan="2">&nbsp;</td></tr>

      <tr>
         <td>&nbsp;
         </td>
         <td>
          <input type="submit" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SUBMIT")'/>" >
          <input type="reset" style="<m:out expr='$$FONTFM^W3CSS'/>;color:red" value="<m:out expr='$$^%W1DICT("BACK")'/>" >
         </td>
      </tr>
     </table>

 </form>

</m:session>

</body>
</html>

























































