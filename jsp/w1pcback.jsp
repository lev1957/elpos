<html>
<!-- -------------------- w1pcback.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4mail.jsp" %>

function Hide()
{
 var ifr=GetId("ifr",parent.rep)
 if ( ifr == null || ifr == undefined ) return
 ifr.style.visibility="hidden"
 ifr.src=""
}

function ShowNetto()
{
 var netto=GetVl("shownetto")
 if ( netto == '1' )
 {
  var prm="w1pcback"
  var a=<m:serverExec expr='D PUT^%W1PRM("NOSHOWDELZIC",1) W 1' varName='PRM' varValue='prm' />
  parent.rep.location.reload()
 }
}

function ShowDmsHnTip()
{
 var netto=GetVl("showdmshntip")
  var prm="w1pcback;"+netto
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("W4DPMHTIP",PRM) W 1' varName='PRM' varValue='prm' />
  parent.rep.location.reload()
 
}

function Back()
{
  var hrf=getCookie("QRHRF"+GetJB())
  setCookie("QRHRF"+GetJB(),'',0)
  parent.location.replace(unescape(hrf))
} 

function Print()
{
 var win=parent.rep
 GetId("excel",win).innerHTML="<m:out expr='$$^W4PRESEK' /><hr>"
 ChangeFontSize(-2,win)
 
 /*
 var trth=parent.rep.document.getElementsByName("trth")
 var i,k
 for ( k=0 ; k<trth.length ; k++ )
 {
  for ( i=0 ; i< trth[k].cells.length ; i++)
  {
   trth[k].cells[i].style.backgroundColor="white"
   trth[k].cells[i].style.color="black"
  }
 }
 */
 win.print()
 Sleep(1)
 ChangeFontSize(2,win)
}

function Sort()
{
 var sortnom=document.getElementById("sort").selectedIndex
 var ascdesc=document.getElementById("ascdesc").selectedIndex
 if  ( +sortnom == 0 )
  { ascdesc = 0 ;
   document.getElementById("ascdesc").selectedIndex=0
   document.getElementById("ascdesc").disabled=true
  }
 else
 {
  document.getElementById("ascdesc").disabled=false
 }
 var prm="w1pcback.Sort;"+sortnom
 prm=prm+"~"+ascdesc

 <m:if expr='$G(@$$^%W1GLPRM@("REPN"))="W4LEVD"!($G(@$$^%W1GLPRM@("REPN"))="W4LVDT")'>
  prm=prm+"~"+GetVl("hour")
 </m:if>

 //alert("Sort.prm="+prm)

 GetId("mrq").style.visibility="visible"

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURSORT",PRM) D SORT^%W1PC1(PRM) W 1' varName='PRM' varValue='prm' />
 parent.rep.location.reload()
}

function SwitchSort()
{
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
}

function ChangeSort()
{
 var newsort=GetId("newsort")
 if ( newsort == null || newsort == undefined ) return 
 newsort.style.backgroundColor="red"
 newsort.style.color="yellow"
}

function ShowConc()
{
 var href=HrefWithoutFirst(parent,"&SIK=0")
 parent.location.replace(href+"&SIK=1")
}

function ShowDet()
{
 var href=HrefWithoutFirst(parent,"&SIK=1")
 parent.location.replace(href+"&SIK=0")
}

function OnLoad()
{
  SwitchSort()
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='Hide()' >

 <div align="center">

  <marquee id="mrq" style="visibility:hidden" direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <span style="color:green;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITREPORTCREATING")' /></span> 
  </marquee>

 <m:exec expr='D ^%W1HD($$GETP^%W1PRM("REPNAME"))' />

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
     <m:if expr='($$^W4TABLET=2)=0'>
      <td width="6%" align="center"><img id="calcid" src="w3calc.jpg" alt="Calculator" onClick="parent.rep.BOCalc('','','1')" style="cursor:pointer" /></td>
      <td width="6%" align="center">
       <m:if expr='($$^W4TABLET=1)=0'>
        <img id="findid" src="w4find.png" alt="Find" onClick="parent.rep.BOSearch('','','1')" style="cursor:pointer" />
       </m:if>
      </td>
     </m:if>
      <td
       width="10%"
      ><m:out expr='$$^%W1DICT("DETAILED")' /><input type="radio" name="sik" <m:out expr='$S($G(%ARG("SIK")):"",1:" checked=""checked""")' /> onClick='ShowDet()' /></td>
      <!--
      <td width="3%">&nbsp;</td>
      -->
      <td width="10%"
       ><m:out expr='$$^%W1DICT("CONCENTRATED")' /><input type="radio" name="sik" <m:out expr='$S($G(%ARG("SIK")):"checked=""checked""",1:"")' /> onClick='ShowConc()' /></td>
     
     <m:if expr='$G(@$$^%W1GLPRM@("REPN"))="W4LEVD"!($G(@$$^%W1GLPRM@("REPN"))="W4LVDT")' >
      <td width="25%" align="center">
       <m:out expr='$$^%W1DICT("SHOWHOURDECIMAL")' /> 
       <input id="hour" type="checkbox" onClick="Sort()"
        <m:if expr='$$GETP^%W1PRM("DECHOUR")' >
         checked="checked"  
        </m:if>
       />
      </td> 
     </m:if>

     <m:if expr='$G(@$$^%W1GLPRM@("REPN"))="HZH"!($G(@$$^%W1GLPRM@("REPN"))="HZH1")' >
      <td width="28%" align="center">
       <m:out expr='$$^%W1DICT("NOSHOWDELZICORDS")' /> 
       <input id="shownetto" type="checkbox" onClick="ShowNetto()"
        <m:if expr='$$GETP^%W1PRM("NOSHOWDELZIC")' >
         checked="checked"  
        </m:if>
       />
      </td> 
     </m:if>
     <m:if expr='$$^W4TABLET=2'>
      </tr></table>
      <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
      <tr>  
     </m:if>

      <td width="8%" >&nbsp;</td>
      <td><m:exec expr='D SELSORT^%W1PC1' /></td>
      <td width="2%" >&nbsp;</td>
      <td><m:exec expr='D ASCDESC^%W1FREP' /></td>
      <td width="2%" >&nbsp;</td>
      <td><m:exec expr='D ^W4BUTTON("newsort",$$^%W1DICT("NEWSORT"),"Sort()","color:blue")' /></td>
      <td width="2%" >&nbsp;</td>
      <m:if expr='+$$PAPJ^W4PRM=0'>
      <%@ include file="w4btnmail.jsp" %>
      </m:if>
      <td width="2%" >&nbsp;</td>
      <td><m:exec expr='D ^W4BUTTON("print",$$^%W1DICT("PRINT"),"Print()","color:green")' /></td>
      <td width="2%" >&nbsp;</td>
      <m:if expr='($$GETP^%W1PRM("P1PCBACK")="NOBACK")=0'>
       <td><m:exec expr='D ^W4BUTTON("backid",$$^%W1DICT("BACK"),"Back()","color:red;padding-left:5px;padding-right:5px")' /></td>
      </m:if>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































