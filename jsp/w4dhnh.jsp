<html>
<!-- -------------------- w4dhnh.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DHNH" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W4DHNH' />

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=NAME"
 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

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
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   if (dat2<dat1)
    {
      //alert("dat2="+dat2+"  dat1="+dat1)
      MsgA("RANGENOTVALID")
      document.getElementById("MEDATIDdd").focus()
      return;
    }

   var Tbl=GetId("TblPrm")
   var to="w4dhnhrep.jsp?JB="+GetJB()+"&FIRST=1&REP=<m:out expr='$G(%ARG("REP"))' />"
   <m:if expr='$G(%ARG("REP"))="H"'>
   to=to+"&SIK=0"
   </m:if>

   to=FrmAsk(Tbl,to)

   PutHrf("HRFH",HrefWithoutFirst(self))

   self.location.replace(to)
} 

function Back()
{
 if ( BackHref("REPBACK")) return
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >
  <div align="center" dir="<m:out expr='$$^%W1DIR' />" >

  <m:exec expr='D ^%W1HD($$REPNAME^W4DHNH($G(%ARG("REP"))))' />

  <m:exec expr='D ^%W1FREPA("W4DHNH"_$G(%ARG("REP")))' />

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


















































































































































































