<html>
<!-- -------------------- w4hsvhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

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

   var reg="2"
   var mreg=self.document.getElementsByName("reg")
   if ( mreg[1].checked ) reg="3"
   if ( mreg[2].checked ) reg="1"
   //alert("reg="+reg)
   if ( reg !== "1" )
   {
    PutHrf("REPBACK-S",parent.location.href)

    var to="w4hsvreport.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&REG="+reg+"&SHOW=.5"
    //alert("torep="+to)
    parent.rep.location.replace(to)

    var hrf=self.location.href
    hrf=HrefWithoutPrmS(hrf,"&REG")
    hrf=HrefWithoutPrmS(hrf,"&WAIT")
    var to=hrf+"&WAIT=1&REG="+reg+"&SHOW=.5"
    //alert("tohd="+to)
    self.location.replace(to)
   } 
} 

function ShowHsv(reg)
{
 if ( typeof reg == 'undefined' ) reg='2'
 if ( reg == '' ) reg='2'

 var to="w4hsvreport.jsp?JB="+GetJB()+"&REG="+reg+"&SHOW=0"

 if ( reg == '1' ) to="w4hsvlrep.jsp?JB="+GetJB()+"&REG="+reg // -- LAKOHOT

 parent.rep.location.replace(to)
}

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4bo.jsp?JB="+GetJB())
} 

function OnLoad()
{
  ShowHsv("<m:out expr='$G(%ARG("REG"))' />")
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("HSVREPORT")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",DTZ,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",DTZ,$$^%W1DICT("UNTILDATE"))' /> </td>

      <td>
       <m:out expr='$$^%W1DICT("TRANSFERMANYDATA")' />
       <input type="radio" name="reg"
         <m:out expr='$S($G(%ARG("REG"))=2!($G(%ARG("REG"))=""):" checked=""checked"" ",1:"")' />
         onClick="ShowHsv('2')"
       >
      </td>

      <td>
       <m:out expr='$$^%W1DICT("TRANSFERITEMDATA")' />
       <input type="radio" name="reg" onClick="ShowHsv('3')"
        <m:out expr='$S($G(%ARG("REG"))=3:" checked=""checked"" ",1:"")' />
       >
      </td>

      <td>
       <m:out expr='$$^%W1DICT("TRANSFERCUSTOMSWITHCREDIT")' />
       <input type="radio" name="reg" onClick="ShowHsv('1')"
        <m:out expr='$S($G(%ARG("REG"))=1:" checked=""checked"" ",1:"")' />
       > 
      </td>
     <!--
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
     -->
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































