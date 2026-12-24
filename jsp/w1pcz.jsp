<html>
<!-- -------------------- w1pcz.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W1PCZ")' />
</m:if>

<m:exec expr='D INIT^W4DMANY' /> 
<style>
table { cellpadding: 1px }
td { text-align:center } 

body, div, p {
  user-select: text;
}

</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ShowPrepProg()
{
 var prog=GetVl("prepprog")
 var to="w1ed1ed.jsp?JB="+GetJB()+"&PROG="+prog
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function CopyLine(i)
{
 //console.log("i="+i)
 for ( j=1 ; j<6 ; j++ )  
 { 
   var id="ind"+i+"_"+j
   var id0="ind"+(i-1)+"_"+j
   var el=GetId(id)
   var el0=GetId(id0)
   console.log("type="+(typeof el0) )
   if (el && el0 ) 
   {
     if ( el.type  == "checkbox" )
     {
       if ( el0.checked ) el.checked=true
       else el.checked=false
     } 
     else el.value=el0.value
   }
 }
}

function CopyRep()
{
 var from=GetVl("copyfrom")
 if ( from == "" ) return
 var prm="w1pcz.CopyRep;"+from+"~<m:out expr='$G(%ARG("REPN"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COPY^W1PCZ(PRM)' varName='PRM' varValue='prm' />
 if ( a == "1" )
 {
  self.location.reload()
  return
 }

 MsgA(a)
}

function SubmitRep()
{
 var hrf=self.location.href
 if (hrf.indexOf("?")<0)
 {
  hrf=hrf+"?JB="+GetJB()
 }

 var repn=GetVl("repn")
 repn=repn.toUpperCase()
 GetId("repn").value=repn

 hrf=HrefWithoutPrmS(hrf,"&REPN=")
 hrf=HrefWithoutPrmS(hrf,"&STAGE=")
 hrf=hrf+"&REPN="+GetVl("repn")+"&STAGE=1"
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function BackRep()
{
 var hrf=self.location.href
 if (hrf.indexOf("?")<0)
 {
  hrf=hrf+"?JB="+GetJB()
 }

 hrf=HrefWithoutPrmS(hrf,"&REPN=")
 hrf=HrefWithoutPrmS(hrf,"&STAGE=")
 hrf=HrefWithoutPrmS(hrf,"&QUERY=")
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST=")

 self.location.replace(hrf)
}

function OnKeyPress(ev)
{
 <m:if expr='+$G(%ARG("STAGE"))=0'>
 if ( ev.keyCode == 13 ) { SubmitRep(); return }
 if ( ev.which == 13 ) { SubmitRep(); return }
 </m:if>
}

function ClickCommand(txtid)
{
 var fld=GetId(txtid)
 if (!fld) return
 var fldtx=fld.value 

 var start=fld.selectionStart
 var end=fld.selectionEnd
 var sel=fld.value.substring(start,end)

 if ( sel == "" )
 { 
   sel= ParseTxt(fldtx,"^",2,2) 
   sel=ParseTxt(sel," ",1,1)
 }
 if ( sel == "" ) return
 if ( sel.substr(0,1) == "^" ) sel=sel.substr(1)

 var lbl=""
 var p=fldtx.indexOf("^")
 if ( p > -1 ) 
 {
  var s=fldtx.lastIndexOf(" ",p)
  var e=fldtx.indexOf(" ",p)
  if ( e <0 ) e=fldtx.length
  var lbl=fldtx.substring(s+1,e) 
 }
 if (lbl.indexOf("^") > -1 ) lbl=ParseTxt(lbl,"^",1,1)

 //alert("lbl="+lbl+" sel0="+sel)
 if ( lbl !== "") sel=lbl+"^"+sel
 //alert("sel="+sel)
 //console.log("sel="+sel)
 var to="w1ed1ed.jsp?JB="+GetJB()+"&PROG="+sel
 CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function DelQuery()
{
 var yes=confirm(Txt4Msg("AREYOUSURE"))
 if ( !yes ) return
 var prm="w1pcz.DelQuery;"
 var a=<m:serverExec expr='W $$DELQUERY^W1PCZQRY' varName='PRM' varValue='prm' />
 MsgA("DONE")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&QUERY")
 self.location.replace(hrf)
}

function Back()
{
 var hrf=self.location.href
 if (hrf.indexOf("?")<0)
 {
  hrf=hrf+"?JB="+GetJB()
 }

 <m:if expr='$G(%ARG("STAGE"))=5&$G(%ARG("FLDLIST"))'> 
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 self.location.replace(hrf)
 return
 </m:if>

 hrf=HrefWithoutPrmS(hrf,"&STAGE")
 hrf=HrefWithoutPrmS(hrf,"&QUERY")
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 hrf=hrf+"&STAGE=0"

 self.location.replace(hrf)
} 

function TbOpt(opt)
{
 <m:if expr='$L($G(%ARG("REPN")))'>
  var repn='<m:out expr='%ARG("REPN")' />'
  var prm=GetVl("glstart")+"~"+GetVl("glfin")+"~"+GetVl("varlist")+"~"+GetVl("prepprog")+"~"+ClrVl("repname")
  //alert("prm="+prm)
  var a=<m:serverExec expr='W $$SETHD^W1PCZ(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
</m:if>

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&STAGE")
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 if ( hrf.indexOf("?") < 0 ) hrf=hrf+"?JB="+GetJB()
 hrf=hrf+"&STAGE="+opt
 self.location.replace(hrf)
}

function ShowQuery()
{
 var qry=GetId("qry").value
 //alert("qry="+qry)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&QUERY")
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 hrf=hrf+"&QUERY="+escape(qry)
 self.location.replace(hrf)
}

function ChangeFieldList()
{
 var qry=GetVl("qry")
 var qryname=InvH(ClrVl("QUERY"))
 //alert("qry="+qry+" qryname="+qryname)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 hrf=HrefWithoutPrmS(hrf,"&QUERY")
 hrf=hrf+"&QUERY="+qryname
 hrf=hrf+"&FLDLIST=1"
 self.location.replace(hrf)
}

function Submit()
{
 var i,j
 var prm="w1pcz.Submit;<m:out expr='$G(%ARG("REPN"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W PRM_";"_+$$GET^%W1PRM("W1PCZSTG")' varName='PRM' varValue='prm' />

 var repn=ParseTxt(a,";",1,1)
 var stg=ParseTxt(a,";",2,2)

 //alert("repn="+repn)

 MsgI("WAIT")
 setTimeout(function(){Submit1(repn,stg)},1000)
}

function Submit1(repn,stg)
{
 var st=repn+"<>"+stg+"<>"

 var repname=ClrVl("repname")
 var glstart=GetVl("glstart")
 var glfin=GetVl("glfin")
 var varlist=GetVl("varlist")

 st=st+glstart+"<>"+glfin+"<>"+varlist+"<>"+repname+"<>"
 
 if ( stg == "1" || stg=="2" ) 
 {
  var tbid
  if ( stg == "1" ) { tbid="TbCode" }
  else { tbid="TbNum" }

  var Tb=GetId(tbid)
  var indj=2
  if ( stg == "2" ) indj=1

  if ( (stg == "1" || stg == "2")  && Tb !== null)
  {
    for ( i=1 ; i< Tb.rows.length ; i++ ) 
    {
      vl=GetVl("ind"+i+"_"+indj)
      if ( vl == "" )
      {
        MsgA("FILL DATA")
        GetId("ind"+i+"_"+indj).focus()
        return
      }
    }
  }

  if ( Tb )
  {
    for ( i=1 ; i< Tb.rows.length ; i++ ) 
    {
     for ( j=0 ; j < Tb.rows[i].cells.length ; j++ )
     {
      vl=GetVl("ind"+i+"_"+(j+1))
      st=st+vl+"~"
     }
     st=st.substr(0,st.length-1)+"<>"
    }
    st=st.substr(0,st.length-2)

    prm="w1pcz.Submit1-1;"+st
  }
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1PCZ(PRM)' varName='PRM' varValue='prm' />
 } // -- stg="1"|| stg="2"


 if ( stg == "4" ) 
 {

  for ( i=1 ; i<999 ; i++ ) 
  {
    if ( !GetId("ind"+i ) ) break;
    vl=GetVl("ind"+i)
    st=st+vl+"<>"
  }
  st=st.substr(0,st.length-2)

  prm="w1pcz.Submit-4;"+st
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1PCZ(PRM)' varName='PRM' varValue='prm' />
 } // -- stg="4"
 
 if ( stg == "5" )
 {
  var i,st=GetVl("QUERY")+"<>"
  
  <m:if expr='$G(%ARG("FLDLIST"))'>
   var tb=GetId("fldlist")
   //console.log("tb="+tb+" tbrows="+tb.rows.length )
   if ( !tb ) return

   for ( i=0 ; i < tb.rows.length ; i++ )
   {
     vl=GetVl("ind"+(+i+1))
     if ( vl == '1' ) vl=""
     else vl="-"
     st=st+vl+"*"
   }
   st=st.substr(0,st.length-1)
   //alert("st="+st)

   var prm="w1pcz.Submit-5;"+st
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVFLDLST^W1PCZQRY(PRM)' varName='PRM' varValue='prm' />

   if ( a == 'NOTQRY' )
   {
    MsgA("FILLQUERYNAME")
    Focus("QUERY")
    return
   }

   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
   self.location.replace(hrf)
   return
  </m:if>

  <m:if expr='+$G(%ARG("FLDLIST"))=0'>
   var tb=GetId("TbPrm")
   //console.log("tb="+tb+" tbrows="+tb.rows.length )
   if ( !tb ) return

   for ( i=1 ; i < tb.rows.length ; i++ )
   {
     vl=GetVl("SORT"+i)
     st=st+vl+"*"
   }
   st=st.substr(0,st.length-1)+"^"

   for ( i=1 ; i < tb.rows.length ; i++ )
   {
     vl=GetVl("SIK"+i)
     st=st+vl+"*"
   }
   st=st.substr(0,st.length-1)+"^"

   for ( i=1 ; i < tb.rows.length ; i++ )
   {
     vl=GetVl("CT"+i)
     st=st+vl+"*"
   }
   st=st.substr(0,st.length-1)

   //alert("st="+st)

   var prm="w1pcz.Submit-51;"+st
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W1PCZQRY(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)

   if ( a == 'NOTQRY' )
   {
    MsgA("FILLQUERYNAME")
    Focus("QUERY")
    return
   }

   if ( a == 'SAMESORT' )
   {
    MsgA("SAMESORT")
    return
   }
  </m:if>

 }

 var hrf=self.location.href 

 hrf=HrefWithoutPrmS(hrf,"&FLDLIST")
 hrf=HrefWithoutPrmS(hrf,"&QUERY")
 hrf=HrefWithoutPrmS(hrf,"&STAGE")+"&STAGE=1" 

 self.location.replace(hrf)
}

function Exit()
{
 <m:if expr='$G(%ARG("STAGE"))'>
 self.location.replace("w1pcz.jsp?JB="+GetJB())
 return
 </m:if>

 if ( BackHref("HRFB") ) return
}

function OnLoad()
{
 <m:if expr='$G(%ARG("STAGE"))'>
 GetId("repn").readOnly=true
 return
 </m:if>

 var repn=GetId("repn")
 if ( repn ) repn.focus()
}

</script>
</head>

<body onLoad='OnLoad()' onKeyPress='OnKeyPress(event)' >

 <m:exec expr='D ^W1PCZ' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































