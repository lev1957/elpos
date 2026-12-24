<html>
<!-- -------------------- w4hsvlhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>


function ShowHsv(reg)
{
 var to="w4hsvlrep.jsp?JB="+GetJB()+"&REG="+reg
 parent.rep.location.replace(to)
}

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4bo.jsp?JB="+GetJB())
} 

function OnLoad()
{
 var reg="1"
 var mreg=self.document.getElementsByName("reg")
 if ( mreg[1].checked ) reg="2"
 ShowHsv(reg)
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("HSVLREP")' />

   </td>
  </tr>
  </table>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="50%"
  style="font-size:<m:out expr='$$^W3FSZ(12)' />"
 >
   <tr>
      <td>
       <m:out expr='$$^%W1DICT("TRANSFERCUSTOMSWITHCREDIT")' />
       <input type="radio" name="reg"
        <m:out expr='$S($G(%ARG("REG"))=1!($G(%ARG("REG"))=""):"checked=""checked"" ",1:"")' />
        onClick="ShowHsv('1')"
       > 
      </td>

      <td>
       <m:out expr='$$^%W1DICT("TRANSFERNEWCUSTOM")' />
       <input type="radio" name="reg" onClick="ShowHsv('2')" >
      </td>

      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































