<html>
<!-- -------------------- w4clktot.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 fr.src=to

 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="380px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   if ( DatVld("DAT11")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("DAT11IDdd").select()
     document.getElementById("DAT11IDdd").focus()
     return
    }
   if ( DatVld("DAT21")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("DAT21IDdd").select()
     document.getElementById("DAT21IDdd").focus()
     return
    }
   var dat1=Dat("DAT11")
   var dat2=Dat("DAT21")
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   if (dat2<dat1)
    {
      MsgA("RANGENOTVALID")
      document.getElementById("DAT11IDdd").focus()
      return;
    }

   var Tbl=GetId("TblPrm")

   var to="w4clktotrep.jsp?JB="+GetJB()

   var i,inner,idinner,vl
   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      if (inner.indexOf("IDdd")>-1 )
       {
         iddat=ParseTxt(inner,"IDdd",1,1)
         idinner=IdInner(iddat)
         vl=Dat(idinner) 
       }
      else
       {
        idinner=IdInner(inner)
        //alert("idinner2="+idinner) 
        vl=GetVl(idinner)
       } 
      //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
      to=to+"\&"+idinner+"="+vl
    }

   if (+GetVl("STRING2")<+GetVl("STRING1"))
    {
      MsgA("RANGENOTVALID")
      document.getElementById("STRING1").select()
      document.getElementById("STRING1").focus()
      return;
     }

   PutHrf("REPBACK",HrefWithoutFirst(self))
   self.location.replace(to)
} 

function Back()
{
  var win=parent
  <%@ include file="w4prsmnback.jsp" %>
  parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
  GetId("DAT11IDdd").select()
  GetId("DAT11IDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("CLKTOTREPORT")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA($S($$LEVDS1^W4CLKTOT:"W4CLKTO1",1:"W4CLKTOT"))' />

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


















































































































































































