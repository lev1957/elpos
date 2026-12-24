<html>
<!-- -------------------- w4mlmkdm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS S MSD=$$GETP^%W1PRM("MSD")'  />

<style>
 .fix { position:absolute;
        top:auto; 
        width:7em; 
        height:22px;
        background-color:<m:out expr='$$BGHD^W3CSS' />;
        color:white;
        font-weight:bold;
      }
</style>

<script type="text/javascript" >
<%@ include file="w1procg.jsp" %>
var oldi,oldj
oldi=0,oldj=0

var oldcolort
var oldcolorr
var elidold
var change=false

function OnKeyUp()
{
 change=true 
 //alert("change="+change)
}

function OnFocus(i,j,el)
{
 var tbl=GetId("Tbl")
 oldcolort=tbl.rows[0].cells[j].style.backgroundColor
 oldcolorr=tbl.rows[i].cells[0].style.backgroundColor

 el.style.backgroundColor="yellow"

 if (oldi >0 && oldj >0 )
 { 
  tbl.rows[0].cells[oldj].style.backgroundColor=oldcolort
  tbl.rows[0].cells[oldj].style.color="white"
  tbl.rows[oldi].cells[0].style.backgroundColor=oldcolorr
  tbl.rows[oldi].cells[0].style.color="white"

  GetId(elidold).style.backgroundColor="white"
 }

 tbl.rows[0].cells[j].style.backgroundColor="yellow"
 tbl.rows[0].cells[j].style.color="black"
 tbl.rows[i].cells[0].style.backgroundColor="yellow"
 tbl.rows[i].cells[0].style.color="black"

 oldi=i; oldj=j;
 
 elidold=el.id

 el.select()
}

function SaveAndBack()
{
 if ( !Save() ) return
 Back() 
} 

function Print()
{
  self.location.print()
}

function Back()
{
 if ( change )
 { 
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv)
  {
   if ( !Save() ) return
  }
 }

 BackHref("HRFBMLT")

 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  parent.ifrHide("MUST")
 </m:if>

}

function Save()
{
 var tbl = GetId("Tbl")
 var colj=tbl.rows[0].cells.length
 var i,j,mel,el,elid,em1,em2,vl
 var prm=""

 for ( i=1 ; i<tbl.rows.length ; i++ )
  for ( j=1 ; j< colj ; j++ )
  { 
    mel = tbl.rows[i].cells[j].childNodes
    elid=mel[0].id
    el=GetId(elid)
    if ( el !== null && el !== undefined )
    {
      vl=GetVl(elid)
      if ( isNaN(vl) )
       if ( vl !== "" ) { FocSel(el) ; return false }

      if ( !isNaN(vl) ) 
      { 
       if ( vl !== "" && vl !== 0 )
       {
         em1=ParseTxt(elid,"from",2,2)
         em1=ParseTxt(em1,"to",1,1)
         em2=ParseTxt(elid,"to",2,2) 
         if ( em1 !=="" && em2 !== "" )
         { 
           prm=prm+em1+"~"+em2+"~"+vl+";"
         }
       }
      }
    }
  } // for
  prm="w4mlmkdm.Save;"+prm
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4MLMKDM(PRM)' varName='PRM' varValue='prm' />
  change=false
  return true
}

</script>

</head>

<body>
 <div align="center" dir="RTL"
  style="width:100%;overflow-x:scroll;overflow-y:hidden"
 >
 
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="0">
  <tr>
   <td width="25%">&nbsp;</td>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : 
    <m:out expr='$$^%W1DICT("COEFFICIENTSTABLE")' />
   </td>
   <td width="5%"></td>
   <td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="SaveAndBack()" /></td>
   <td><img src="w3print.jpg" name="print" id="printd" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("PRINT")' />" onClick="Print()" /></td>
   <td><img src="w3close.jpg" name="back" id="back" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
 </tr> 
 </table>

                             
 <m:exec expr='D ^W4MLMKDM' />

</body>
</m:session>
</html>


















































































































































































