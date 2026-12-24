<html>
<!-- -------------------- w4dlkmask.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3DLKMASK" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='D:$G(MSD) PUT^%W1PRM("MSD",MSD)' />
<m:exec expr='D ^W3CSS,^W4CSS D KILL^%W1PRM("DLKMCUR"),KILL^%W1PRM("DLKPCUR")' />

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=LKH"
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
   var to="w4dlkm.jsp?JB="+GetJB()+"&FIRST=1"

   to=FrmAsk(Tbl,to)

   if (+GetVl("ADKVZ")<+GetVl("MEKVZ") && +GetVl("ADKVZ") > 0 ) 
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEKVZ").select()
      document.getElementById("MEKVZ").focus()
      return;
     }

   if (+GetVl("ADLKH")<+GetVl("MELKH") && +GetVl("ADLKH") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MELKH").select()
      document.getElementById("MELKH").focus()
      return;
     }

   <m:if expr='+$$GET^%W1PRM("W4LKH")=0' >
   if (+GetVl("ASONLY") !==1 && +GetVl("ASONLY") !==2 )
    {
      MsgA("WRONGVALUE")
      document.getElementById("ASONLY").select()
      document.getElementById("ASONLY").focus()
      return;
     }
   </m:if>

   <m:if expr='+$$GET^%W1PRM("W4LKH")' >
    to=to+"&ASONLY=1"
   </m:if>

   var prm="w4dlkmask.Submit;"
   PutHrf("REPBACK",parent.location.href)

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","CUSTOMSCONCREPORT") W 1' varName='PRM' varValue='prm' />
   //alert("to="+to)

   MsgI("WAIT")
   setTimeout(function(){self.location.replace(to)},300)
} 

function Back()
{
 var win=parent
 <%@ include file="w4prsmnback.jsp" %>
 if ( BackHref("REFBACK") ) return
 parent.location.replace("w4custrep.jsp?JB="+GetJB())
} 

function OnLoad()
{
  //GetId("MEDATIDdd").select()
  GetId("MEDATIDdd").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("CUSTOMSCONCREPORT")' />

  <m:if expr='+$$GET^%W1PRM("W4LKH")=0' >
   <m:exec expr='D ^%W1FREPA("W4DLKM")' />
  </m:if>
  <m:if expr='+$$GET^%W1PRM("W4LKH")' >
   <m:exec expr='D ^%W1FREPA("W4DLKM1")' />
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
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































