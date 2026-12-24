<html>
<!-- -------------------- w4dprate.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3DLKPASK" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='S EEFROM="W3DLKPASK" D:$G(MSD) PUT^%W1PRM("MSD",MSD)' />
<m:exec expr='S EEFROM="W3DLKPASK" D ^W3CSS D KILL^%W1PRM("DLKPCUR")' />

<script>

<%@ include file="w1proc.jsp" %>


function Submit()
{
   if ( DatVld("MEDAT")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("MEDATIDdd").focus()
     return
    }
   if ( DatVld("ADDAT")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("ADDATIDdd").focus()
     return
    }
   var dat1=Dat("MEDAT")
   var dat2=Dat("ADDAT")
   dat11=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat21=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   if (dat21<dat11)
    {
      //alert("dat2="+dat2+"  dat1="+dat1)
      MsgA("RANGENOTVALID")
      document.getElementById("MEDATIDdd").focus()
      return;
    }

   PutHrf("HRFDM",HrefWithoutFirst())
   var to="w4prate.jsp?JB="+GetJB()+"&MEDAT="+dat1+"&ADDAT="+dat2+"&FIRST=1"

   self.location.replace(to)
} 

function Back()
{
   if ( BackHref("HRFB")) return
} 

function OnLoad()
{
  GetId("MEDATIDdd").select()
  GetId("MEDATIDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("PROFITANDRATEREPORT")' />

  <m:exec expr='D ^W4PRATE' />
 
</m:session>
</body>
</html>


















































































































































































