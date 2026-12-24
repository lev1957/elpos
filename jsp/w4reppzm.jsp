<html>
<!-- -------------------- w4reppzm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   if ( !DatVld("METRH"))
    {
     MsgA("INVALIDDATE")
     return
    }
   if ( !DatVld("ADTRH"))
    {
     MsgA("INVALIDDATE")
     return
    }
   var dat1=Dat("METRH")
   var dat2=Dat("ADTRH")
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   //alert("DAT2="+dat2+"  DAT1="+dat1)
   if (dat2<dat1)
    {
      MsgA("RANGENOTVALID")
      FocSel(document.getElementById("METRHIDdd"))
      return;
    }

   if ( GetVl("VD") !== '1' && GetVl("VD") !== '2' ) 
    {
      MsgA("DATAINVALID")
      FocSel(GetId("VD"))
      return;
    }
 
   var Tbl=GetId("TblPrm")
   var to=CrTblPrm(Tbl)
   to="w4reppzm1.jsp?JB="+GetJB()+"&"+to.replace(/\;/g,"\&")
  
   <m:if expr='+$$DLVWEB^W4DLVCSR=0'>
   PutHrf("REPBACK",parent.location.href)
   </m:if>

   var prm="w4reppzm.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","REPPZM") W 1' varName='PRM' varValue='prm' />
   //alert("to="+to)

   self.location.replace(to)
} 

function Back()
{
  if ( BackHref("REPBACK") ) return ;

  parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
  GetId("DAT1IDdd").select()
  GetId("DAT1IDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("REPPZM")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4REPPZM")' />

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


















































































































































































