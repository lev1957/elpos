<html>
<!-- -------------------- w4repback.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("PRINTREPBACK",0)' />

<script>


<%@ include file="w3calc.jsp" %>
<%@ include file="w4search.jsp" %>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4mail.jsp" %>

function Back()
{
  var ifrback=getCookie("REPBACKIFR"+GetJB())
  if ( ifrback !== null && ifrback !== undefined )
  {
   if ( ifrback == '1' )
   {
    if ( typeof parent.parent.ifrHide == 'function' )   
    {
     parent.parent.ifrHide('MUST')
     return
    }
   }
   setCookie("REPBACKIFR"+GetJB(),"",0)
  }

  var prm="w4repscrback.Back"
  var a=<m:serverExec expr='D ^W4REPBCK W 1' varName='PRM' varValue='prm' />
  //alert("w4repback.Back") 
  var winb=sessionStorage.getItem("winback")
  var win=parent
  if ( winb !== null ) win=parent.rep

  sessionStorage.removeItem("winback")

  BackHref("REPBACK",win)
} 

function BackEdit()
{
  prm=""
  a=<m:serverExec expr='D KILL^%W1PRM("INPCMNT") W 1' varName='PRM' varValue='prm' />
  self.location.reload()
}

function Save()
{
 var i,vl,hrid,prm,a
 var arrhr=parent.rep.document.getElementsByName("inphr")
 for ( i=0 ; i<arrhr.length ; i++ )
 {
  hrid=arrhr[i].id
  vl=arrhr[i].value
  vl=ClrRkv(vl)
  prm="w4repback.Save;"+hrid+";"+vl
  //alert("prm="+prm)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("INPCMNT") D PUT^%W1PRM("HRCLOCK",1) W $$SAVE^W4LEVTYP(PRM)' varName='PRM' varValue='prm' />
 }

 parent.rep.location.reload()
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
    //var a=<m:serverExec expr='D PUT^%W1PRM("PRINTREPBACK",1) W 1' varName='PRM' varValue='prm' />

    var min='<m:out expr='$G(%ARG("MIN"))' />'
    if ( min == "" ) min='1'
    
    ChangeFontSize(-min,parent.rep)
    ClearFromButtons(parent.rep)

    parent.rep.print()
    ChangeFontSize(+min,parent.rep)
}

function CSRPrint()
{
 var prm='w4repback.CSRPrint'
 var a=<m:serverExec expr='S PROG=$$GET^%W1PRM("CSRPRINT") S:(PROG["^")=0 PROG="^"_PROG D @PROG W 1' varName='PRM' varValue='prm' />
 MsgA("PRINTOK")
}

function ABCSort()
{
 var hrf=parent.rep.location.href
 hrf=HrefWithoutPrmS(hrf,"&ABCSORT")
 hrf=hrf+"&ABCSORT="+GetVl("abcsort")
 //alert("hrf="+hrf)
 parent.rep.location.replace(hrf)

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
 var prm="w4repback.Sort;"+sortnom
 prm=prm+"~"+ascdesc
 //alert("Sort.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURSORT",PRM) W 1' varName='PRM' varValue='prm' />
 parent.rep.location.reload()
}

function SwitchSort(vc)
{
 if ( typeof vc == 'undefined' ) vc='1'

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

  if ( vc =='1' ) { ChangeSort() }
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

function ChangeShowComments()
{
 var prm="w4repback.ChangeShowComments;"+GetVl("showcomments")
 //alert("Sort.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HRCLOCK",PRM) W 1' varName='PRM' varValue='prm' />
 parent.rep.location.reload()
}

function ShowPsw()
{
 //alert("ShowPsw")
 if ( GetVl("inputcomments") == '0' )
 {
   parent.rep.InputComments()
   return
 }

 noIfrHide=1;
 var fr=parent.rep.document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=3&INPCMNT=1"
 fr.src=to
 fr.style.left="35%"
 fr.style.width="400px"
 fr.style.height="440px"
 fr.style.top="80px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PrintDocs()
{
 var hrf=HrefWithoutFirst(parent.rep)
 PutHrf("HRFBACK-S",hrf)
 var to="w4pcdoc.jsp?JB="+GetJB()+"&FIRST=1"
 parent.rep.location.replace(to)
}

function Calculator()
{
  parent.rep.BOCalc("","",1)
}

function SearchText()
{
  parent.rep.BOSearch("","",1)
}

function ShowProgramm()
{
 var hrf=parent.rep.location.href
 hrf=HrefWithoutPrmS(hrf,"&ACTORDS") 
 hrf=HrefWithoutPrmS(hrf,"&BIDS") 
 hrf=HrefWithoutPrmS(hrf,"&TODAY") 
 hrf=HrefWithoutPrmS(hrf,"&CONC") 

 hrf=hrf+"&ACTORDS="+GetVl("actords") 
 hrf=hrf+"&BIDS="+GetVl("bids") 
 hrf=hrf+"&TODAY="+GetVl("today") 
 hrf=hrf+"&CONC="+GetVl("conc") 
 if (GetId("show"))
 {
  GetId("show",parent.rep).style.visibility="hidden"
 }
 MsgIfr(parent.rep,"ifrmsg","WAIT")
 setTimeout(function(){parent.rep.location.replace(hrf)},500)
}

function OnLoad()
{
  //alert('<m:out expr='$$GETP^%W1PRM("REPNAME")' />')
  <m:if expr='$$GETP^%W1PRM("REPNAME")="DETAILWATCHREPORT"' >
   <m:if expr='+$$GETP^%W1PRM("CURSHOW")=0'>
   GetId("hournorm").checked=true
   </m:if>
   <m:if expr='+$$GETP^%W1PRM("CURSHOW")=1'>
   GetId("hourdec").checked=true
   </m:if>

   <m:if expr='+$$GETP^%W1PRM("HRCLOCK")=1'>
   GetId("showcomments").checked=true
   </m:if>
   <m:if expr='+$$GETP^%W1PRM("HRCLOCK")=0'>
   GetId("showcomments").checked=false
   </m:if>

   <m:if expr='+$$GETP^%W1PRM("INPCMNT")=1'>
   GetId("showcomments").style.visibility="hidden"
   GetId("inputcomments").checked=true
   GetId("saveid").style.visibility="visible"
   </m:if>

   <m:if expr='+$$GETP^%W1PRM("INPCMNT")=0'>
   GetId("inputcomments").checked=false
   GetId("showcomments").style.visibility="visible"
   GetId("saveid").style.visibility="hidden"
   </m:if>

   return
  </m:if>

  SwitchSort('0')

}

</script>
</head>

<body onLoad='OnLoad()' style="<m:out expr='$$FONTFM^W3CSS' />" >

 <div id="repback" align="center" dir="<m:out expr='$$^%W1DIR' />" >

 <m:exec expr='D ^%W1HD($$GETP^%W1PRM("REPNAME"))' />

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td width="5%"><img src="w3calc.jpg" id="calcid" alt="Calculator" onClick="Calculator()" style="cursor:pointer" /></td>
      <td width="5%">
       <m:if expr='+$$^W4TABLET=0'> 
        <img src="w4find.png" id="findd" alt="Find" onClick="SearchText()" style="cursor:pointer" />
       </m:if>
      </td> 

      <m:if expr='$$GETP^%W1PRM("REPNAME")="DETAILWATCHREPORT"' >
        
        <td width="5%"><img src="w3save.jpg" id="saveid" alt="Save" onClick="Save()" style="cursor:pointer" /></td>
        <td width="20%" >
         <m:out expr='$$^%W1DICT("HOURSSHOWDECIMAL")' />
         <input type="radio" name="hrshow" id="hourdec" onClick="ChangeShow('1')" >
        </td>
        <td width="20%" >
         <m:out expr='$$^%W1DICT("HOURSSHOWNORMAL")'/>
         <input type="radio" name="hrshow"' id="hournorm" onClick="ChangeShow('0')" />
        </td>
        <td width="15%" >
         <m:out expr='$$^%W1DICT("SHOWCOMMENTS")'/>
         <input type="checkbox" id="showcomments" onClick="ChangeShowComments()" />
        </td>
        <td width="20%" >
         <m:out expr='$$^%W1DICT("INPUTCOMMENTS")'/>
         <input type="checkbox" id="inputcomments" 
          <m:if expr='+$$NOCHKPSW^W4CHKPSW(3)=0' >
            onClick="ShowPsw()"
          </m:if>

          <m:if expr='$$NOCHKPSW^W4CHKPSW(3)' >
           onClick="parent.rep.InputComments()"
          </m:if> 
         />
        </td>
      </m:if>
      <m:if expr='($$GETP^%W1PRM("REPNAME")="DETAILWATCHREPORT")=0' >
       <m:if expr='$$VWHZMH^W4THN' >
        <m:exec expr='D CALCKIND^W4THN' />
       </m:if>
       <m:if expr='+$$VWHZMH^W4THN=0' >
        <td width="45%">&nbsp;</td>
       </m:if>
      </m:if>

      <m:if expr='$G(%ARG("SHORT"))=1' >
        <m:out expr='$$^%W1DICT("ABCSORT")' />

        <input type="checkbox" id="abcsort"
         <m:if expr='$G(%ARG("ABCSORT"))' >
          checked="checked"
         </m:if> 
         onClick="ABCSort()"
        />
      </m:if>

      <m:if expr='$G(%ARG("REPSCR"))=1' >
       <td width="20%" >&nbsp;</td>
       <td width="16%" >
        <m:if expr='$$GETP^%W1PRM("REPN")="W4HIPUS"' >
         <m:exec expr='D ROUNDBUT^%W1JS("printdoc",$$^%W1DICT("PRINTDOCS"),"PrintDocs()","color:blue","wh,22,,140")' />
        </m:if>
       </td>
       <td><m:exec expr='D SELSORT^%W1FREP' /></td>
       <td width="3%" >&nbsp;</td>
       <td><m:exec expr='D ASCDESC^%W1FREP' /></td>
       <td width="3%" >&nbsp;</td>
       <td><m:exec expr='D ROUNDBUT^%W1JS("newsort",$$^%W1DICT("NEWSORT"),"Sort()","color:blue","wh,22,,100")' /></td>
       <td width="3%" >&nbsp;</td>
      </m:if>

      <m:if expr='+$G(%ARG("REPSCR"))=0' >
       <td width="23%" >&nbsp;</td>
      </m:if>
      <%@ include file="w4btnmail.jsp" %>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")' /></td>
      <m:if expr='($$GETP^%W1PRM("CSRPRINT")="")=0'>
       <td><m:exec expr='D ROUNDBUT^%W1JS("csrprint",$$^%W1DICT("CSRPRINT"),"CSRPrint()","color:green","wh,22,,180")' /></td>
      </m:if>
      <td width="3%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































