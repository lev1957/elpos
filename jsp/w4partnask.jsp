<html>
<!-- -------------------- w4partnask.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PARTNASK" D ^%W1ARG' />
<m:exec expr='S EEFROM="W3DLKPASK" D:$G(MSD) PUT^%W1PRM("MSD",MSD)' />
<m:exec expr='S EEFROM="W4PARTNASK" D ^W3CSS D KILL^%W1PRM("PARTNCUR")' />

<script>

<%@ include file="w1proc.jsp" %>


function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=MLPAR"
 fr.src=to

 fr.style.left="100px"
 fr.style.width="320px"
 fr.style.height="480px"
 fr.style.top="120px"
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
   var to="w4partn.jsp?JB="+GetJB()+"&FIRST=1"

   to=FrmAsk(Tbl,to)


   PutHrf("HRFPT",HrefWithoutFirst(self))

   self.location.replace(to)
} 

function Back()
{
   if ( BackHref("REFBACK")) return
} 

function OnLoad()
{
  GetId("PAR").select()
  GetId("PAR").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("PARTNHZG")'/>

  <m:exec expr='D ^%W1FREPA("W4PARTN")' />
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


















































































































































































