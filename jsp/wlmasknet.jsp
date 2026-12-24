<html>
<!-- -------------------- wlmasknet.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ASKNET")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR")))' />

<script>

<%@ include file="w1proc.jsp" %>

function Close()
{
 ifrHide("MUST")
}

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb
 fr.src=to

 fr.style.left="210px"
 fr.style.width="450px"
 fr.style.height="560px"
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
   var to="wlmrepnet.jsp?JB="+GetJB()+"&FIRST=1&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"

   to=FrmAsk(Tbl,to)

   if (+GetVl("ADLKH")<+GetVl("MELKH") && +GetVl("ADLKH") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MELKH").select()
      document.getElementById("MELKH").focus()
      return;
    }

   PutHrf("REPBACK",parent.location.href)

   var prm="wlmask.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","CLUBCUSTOMSREPORT") W 1' varName='PRM' varValue='prm' />
   //alert("to="+to)
   
   to=to+"&SHOW=.5"
   self.location.replace(to)
} 

function Back()
{
   if ( BackHref("HRFREP")) return

} 

function OnLoad()
{
  GetId("MEDATIDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("CLUBCUSTOMSREPORT")' />

   <m:exec expr='D ^%W1FREPA("WLMASKNT")' />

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


















































































































































































