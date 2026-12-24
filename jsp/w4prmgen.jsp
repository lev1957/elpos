<html>
<!-- -------------------- w4prmgen.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PRMGEN" D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4PRMGEN" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,idto,glb,k)
{
 //alert("idel="+idel)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")
 if ( glb == "PAR" )
  {
   var to="w4finditem.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel
  }
 else
  {
   var to="w4spfind.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idel+"&IDTO="+idto+"&GLB="+glb+"&K="+k
  }
  
 //alert("to="+to)

 fr.src=to

 fr.style.left="20px"
 fr.style.width="280px"
 fr.style.height="440px"
 fr.style.top="100px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4prmgen.Submit;"
   var i,inner,idinner,vl,iddat,idtm

   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      idinner=ParseTxt(inner,"id=",2,2)
      idinner=ParseTxt(idinner,'\"',2,2)
      vl=GetVl(idinner)
      //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
      prm=prm+idinner+"="+vl+";"
     }
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4PRMGEN(PRM) W 1' varName='PRM' varValue='prm' />  
   Back()
} 

function Back()
{
   self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("MANYREPORTPARAMETERSDEFINITION")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4PRMGEN")' />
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


















































































































































































