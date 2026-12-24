<html>
<!-- -------------------- w4waitersask.jsp ---------------- -->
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
 fr.style.width="200px"
 fr.style.height="280px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   if ( !DatVld("DAT1"))
    {
     MsgA("INVALIDDATE")
     //document.getElementById("DAT1IDdd").focus()
     return
    }
   if ( !DatVld("DAT2"))
    {
     MsgA("INVALIDDATE")
     //document.getElementById("DAT2IDdd").focus()
     return
    }
   var dat1=Dat("DAT1")
   var dat2=Dat("DAT2")
   dat1=ParseTxt(dat1,".",3,3)+ParseTxt(dat1,".",2,2)+ParseTxt(dat1,".",1,1)
   dat2=ParseTxt(dat2,".",3,3)+ParseTxt(dat2,".",2,2)+ParseTxt(dat2,".",1,1)
   //alert("DAT2="+dat2+"  DAT1="+dat1)
   if (dat2<dat1)
    {
      MsgA("RANGENOTVALID")
      FocSel(document.getElementById("DAT1IDdd"))
      return;
    }

   var tm1=Time("MESHAA")
   var tm2=Time("ADSHAA")
   //alert("tm2="+tm2+"  tm1="+tm1)
   var tm11=ParseTxt(tm1,":",1,1)+ParseTxt(tm1,":",2,2)
   var tm12=ParseTxt(tm2,":",1,1)+ParseTxt(tm2,":",2,2)
   //alert ("tm12="+tm12+"  tm11="+tm11 +"  tm12.hr="+tm12.substr(0,2))
   if (tm12<tm11 && tm12.substr(0,2)>6 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MESHAAhr").focus()
      return;
    }

   if ( GetVl("SGR") !== '1' && GetVl("SGR") !== '2' )
    {
      MsgA("DATAINVALID")
      FocSel(GetId("SGR"))
      return;
    }
 
   var Tbl=GetId("TblPrm")
   var to=CrTblPrm(Tbl)
   to="w4waitersrep.jsp?JB="+GetJB()+"&"+to.replace(/\;/g,"\&")
   /*
   var i,inner,idinner,vl,iddat,idtm

   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      if (inner.indexOf("IDdd")>-1 )
       {
         iddat=ParseTxt(inner,"IDdd",1,1)
         idinner=ParseTxt(iddat,'id=',2,2)
         if (idinner.substr(0,1) == '\"' ) 
         { idinner=idinner.substr(1) }
         vl=Dat(idinner) 
       }
      else if (inner.indexOf("hr")>-1 && inner.indexOf("mn")>-1 )
       {
        idtm=ParseTxt(inner,"hr",1,1)
        idinner=ParseTxt(idtm,'id=',2,2)
        if (idinner.substr(0,1) == '\"' ) 
         { idinner=ParseTxt(idinner,'\"',2,2) }
        vl=Time(idinner) 
       }
      else
       {
        idinner=ParseTxt(inner,"id=",2,2)
        idinner=ParseTxt(idinner," ",1,1)
        if (idinner.substr(0,1) == '\"' ) 
         { idinner=ParseTxt(idinner,'\"',2,2) }
        vl=GetVl(idinner)
       } 
      //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
      to=to+"\&"+idinner+"="+vl
    }
   */
   //alert(" MESUGS="+GetVl("MESUGS")+"  ADSUGS="+GetVl("ADSUGS") )

   if (GetVl("ADSUGS")<GetVl("MESUGS"))
     {
      MsgA("RANGENOTVALID")
      document.getElementById("MESUGS").focus()
      return;
     }

   PutHrf("REPBACK",parent.location.href)
   var prm="w4waitersask.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","ITEMSREPORT") W 1' varName='PRM' varValue='prm' />
   //alert("to="+to)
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

     <m:out expr='$$^%W1DICT("WAITERSREPORT")' />

   </td>
  </tr>
  </table>

  <m:if expr='+$$^W4MTAW=0'>
   <m:exec expr='D ^%W1FREPA("W4DMLZ")' />
  </m:if>
  <m:if expr='+$$^W4MTAW'>
   <m:exec expr='D ^%W1FREPA("W4DCSR")' />
  </m:if>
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


















































































































































































