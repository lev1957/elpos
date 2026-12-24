<html>
<!-- -------------------- w4depback.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("PRINTREPBACK",0)' />

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4mail.jsp" %>

function Back()
{
  BackHref("REPBACK",parent)
} 

function Print()
{
    var divexc=parent.rep.document.getElementById("excel")
    if (divexc !== null && divexc !== undefined )
    { 
     divexc.innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
     divexc.style.testAlign="center"
    }
    var prm="w4repback.Print"
    var a=<m:serverExec expr='D PUT^%W1PRM("PRINTREPBACK",1) W 1' varName='PRM' varValue='prm' />
    var hrf=parent.rep.location.href

    hrf=HrefWithoutPrmS(hrf,"&PRINT")
    hrf=hrf+"&PRINT=1"
    parent.rep.location.replace(hrf)
}

function Sort()
{
 var elsort=GetId("sort")
 var elascdesc=GetId("askdesc")

 if ( elsort == null || elsort == undefined ) return
 if ( elascdesc == null || elascdesc == undefined ) return

 var sortnom=elsort.selectedIndex
 var ascdesc=elascdesc.selectedIndex
 
 if  ( +sortnom == 0 )
  { ascdesc = 0 ;
   document.getElementById("ascdesc").selectedIndex=0
   document.getElementById("ascdesc").disabled=true
  }
 else
 {
  document.getElementById("ascdesc").disabled=false
 }
 var prm="w4repback.Sort;"+sortnom
 prm=prm+"~"+ascdesc
 //alert("Sort.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURSORT",PRM) W 1' varName='PRM' varValue='prm' />
 parent.rep.location.reload()
}

function SwitchSort(vs)
{
 if ( typeof vs !== null && typeof vs !== undefined ) vs='1'

 var sort=document.getElementById("sort")
 if ( sort == null || sort == undefined ) return

 if ( sort.selectedIndex == 0 )
  {
   document.getElementById("ascdesc").selectedIndex=0
   document.getElementById("ascdesc").disabled=true
  }
 else
  {
   document.getElementById("ascdesc").disabled=false
  } 

if ( vs == '1' ) ChangeSort()
}

function ChangeSort()
{
 var newsort=GetId("newsort")
 if ( newsort == null || newsort == undefined ) return
 newsort.style.backgroundColor="red"
 newsort.style.color="yellow"
}

function ChangeShow(sug)
{
 var prm="w4repback.ChangeShow;"+sug
 //alert("Sort.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURSHOW",PRM) W 1' varName='PRM' varValue='prm' />
 parent.rep.location.reload()
}

function Calculator()
{
  parent.rep.BOCalc("","",1)
}

function OnLoad()
{
  SwitchSort('0')
}

</script>
</head>

<body onLoad='OnLoad()' style="<m:out expr='$$FONTFM^W3CSS' />" >

 <div id="repback" align="center" dir="<m:out expr='$$^%W1DIR' />" >
  <m:exec expr='D ^%W1HD($$GET^%W1PRM("REPNAME"))' />

  <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td width="23%"><img src="w3calc.jpg" id="calcid" alt="Calculator" onClick="Calculator()" style="cursor:pointer" /></td>

       <td width="5%">&nbsp;</td>
       <td width="20%"><m:exec expr='D DIVEXC^W4DEPREP($G(%ARG("REPN")))' /></td>
       <td width="25%" >&nbsp;</td>
       <td width="16%" >
       </td>
       <m:if expr='+$G(%ARG("NOSORT"))=0'> 
       <td><m:exec expr='D SELSORT^%W1FREP' /></td>
       <td width="3%" >&nbsp;</td>
       <td><m:exec expr='D ASCDESC^%W1FREP' /></td>
       <td width="3%" >&nbsp;</td>
       <td><m:exec expr='D ROUNDBUT^%W1JS("newsort",$$^%W1DICT("NEWSORT"),"Sort()","color:blue","wh,22,,100")' /></td>
</m:if>
      <m:if expr='$$^W4TABLET=2'>
       </tr></table>
       <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
       <tr>
      </m:if>

      <td width="3%" >&nbsp;</td>

      <%@ include file="w4btnmail.jsp" %>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")' /></td>
      <td width="3%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































