<html>
<!-- -------------------- w4dspmask.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D:$G(MSD) PUT^%W1PRM("MSD",MSD)' />
<m:exec expr='D ^W3CSS D KILL^%W1PRM("DSPMCUR"),KILL^%W1PRM("DSPPCUR")' />

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,glb)
{
 noIfrHide=0;
 var elv=GetVl(idel)

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=W4SPK"
 fr.src=to

 fr.style.left="210px"
 fr.style.width="250px"
 fr.style.height="280px"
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
   var to="w4dspm.jsp?JB="+GetJB()+"&FIRST=1"

   to=FrmAsk(Tbl,to)

   if (+GetVl("ADSPK")<+GetVl("MESPK") && +GetVl("ADSPK") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MESPK").select()
      document.getElementById("MESPK").focus()
      return;
     }

   var prm="w4dspmask.Submit;"
   PutHrf("REPBACK",parent.location.href)

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","SUPPLIERCONCREPORT") W 1' varName='PRM' varValue='prm' />
   //alert("to="+to)
   self.location.replace(to)
} 

function Back()
{
   parent.location.replace("w4suppl.jsp?JB="+GetJB())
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
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SUPPLIERCONCREPORT")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4DSPM")' />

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


















































































































































































