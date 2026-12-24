<html>
<!-- -------------------- w4levdhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",parent.location.href)
   var prm="w4levdhd.Submit;"

   var to="w4rep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&REPN=<m:out expr='$G(%ARG("REPN"))' />&REPNAME=<m:out expr='$G(%ARG("REPNAME"))' />&PROG=<m:out expr='$G(%ARG("REPN"))' />&FIRST=1&SHOW=1&NOKILLPRM=1&FLSLR="+GetVl("slr")
   //alert("w4levhd.to="+to) 
   parent.location.replace(to)
} 

function Back()
{
   //alert ("back")
  if ( BackHref("HRFW",parent) ) return
  if ( BackHref("HRFB",parent) ) return
} 

function ClickSlr(el)
{
  if ( !el.checked ) return
  var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=3"
  //alert("to="+to)
  CallIfr(to,"ifr",parent.rep)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD($G(%ARG("REPNAME")))' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>

      <m:if expr='$G(%ARG("REPN"))="W4LVDT"'>
      <td><m:exec expr='W $$^%W1DICT("SHOWSALARY")' />&nbsp;
       <input type="checkbox" id="slr" onClick="ClickSlr(this)" />
      </td>
      </m:if>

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


















































































































































































