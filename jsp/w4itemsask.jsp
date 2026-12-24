<html>
<!-- -------------------- w4itemsask.jsp ---------------- -->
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
 if ( glb == "PAR" )
  {
   var to="w4finditem.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel
  }
 //alert("w4itemsask.FindItem:to="+to)

 fr.src=to

 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="450px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   if ( DatVld("DAT1")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("DAT1IDdd").select()
     document.getElementById("DAT1IDdd").focus()
     return
    }
   if ( DatVld("DAT2")===false )
    {
     MsgA("INVALIDDATE")
     document.getElementById("DAT2IDdd").select()
     document.getElementById("DAT2IDdd").focus()
     return
    }
   var dat1=Dat("DAT1")
   var dat2=Dat("DAT2")
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   if (dat2<dat1)
    {
      MsgA("RANGENOTVALID")
      document.getElementById("DAT1IDdd").focus()
      return;
    }

   var Tbl=GetId("TblPrm")
   var to=CrTblPrm (Tbl)
   
   to="w4itemsrep.jsp?JB="+GetJB()+"&"+to.replace(/\;/g,"\&")
   /*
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
   */

   if (+GetVl("ADPAR")<+GetVl("MEPAR"))
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEPAR").select()
      document.getElementById("MEPAR").focus()
      return;
     }

   PutHrf("REFBACK",HrefWithoutFirst(parent) )
   //alert("to="+to)
   self.location.replace(to)
} 

function Back()
{
   parent.location.replace("w4dp.jsp?JB="+GetJB())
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
     <m:out expr='$$^%W1DICT("ITEMSREPORT")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4DP1")' />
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


















































































































































































