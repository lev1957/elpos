<html>
<!-- -------------------- w4glist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S EEFROM="W4GLIST" D ^%W1ARG D ^W4CSS' /> 

<script>
var maxg="<m:out expr='$S($G(%ARG("MAX"))>$G(%ARG("SOAD")):$G(%ARG("SOAD")),1:$G(%ARG("MAX")))' />"

<%@ include file="w1procg.jsp" %>

function Click(nom) 
{
 var td=GetId("td"+nom)
 if ( td == null || td == undefined ) return ;
 
 var bg=td.style.backgroundColor
 var clr
 if ( bg == 'white' ) 
 {
  if (  nom == 0 && NotAll() ) return
 
  clr="yellow"
  td.style.backgroundColor=clr ;
  if ( SignGuest(maxg) == "-" ) 
  { 
   clr="white"
   td.style.backgroundColor=clr ;
  }
  if ( +nom == 0 ) SignAll(clr)
  return
 }

 td.style.backgroundColor="white"
 if ( +nom == 0 )
 {
  SignAll("white")
 }
 else GetId("td0").style.backgroundColor="white"
}

function NotAll()
{
 <m:if expr='$$GLISTALL^W4PRM'>
  return false
 </m:if>

 <m:if expr='$G(%ARG("SOAD"))=$G(%ARG("MAX"))&$G(%ARG("MAX"))' > 
  return false
 </m:if>

 return true
}

function SignAll(clr)
{
 var tbl=GetId("Tbl")
 for ( var i=1 ; i<tbl.rows.length ; i++ )
 {
  GetId("td"+i).style.backgroundColor=clr
 }
}

function SignGuest(max)
{
 //alert("SignGuest: max="+max)
 var tbl=GetId("Tbl")
 var st=""
 var col=0

 if ( GetId("td0").style.backgroundColor == 'yellow' ) return "*"

 for ( var i=1 ; i<tbl.rows.length ; i++ )
 {
  nomg=i
  clr=GetId("td"+nomg).style.backgroundColor
  if (clr == "yellow" )
  {
    st=st+nomg+";"
    col=col+1
  }
 }
 //alert("col="+col)
 if ( col > max )
 {
  MsgI("GUESTSNUMBERTOOMUCH","","","80%","40%")
  return "-"
 }

 return st
}

function Submit()
{
 var st=SignGuest(maxg)
 if (st == "-" ) return
 var stid="<m:out expr='$G(%ARG("STID"))' />"
 var prm="w4glist.Submit;"+stid+";"+st
 //alert("Submit: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4GLIST(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( +a == -1 )
 {
   MsgA("GUESTNUMBERNOTVALID")
   return
 }

 var a1=ParseTxt(a,",",1,1)
 parent.HideIfr()
 
 var tdglist=GetId(stid+"glist",parent)
 if ( tdglist !== null && tdglist !== undefined )
 {
  if ( a1 == "*" )
  {
   tdglist.innerHTML="<m:out expr='$$^%W1DICT("ALL")' />"
   return
  }

  if ( +a1 > 0 )
  {
   tdglist.innerHTML=a
  }
 }
}
</script>
</head>

<body style="background-color:white">
<div align="center">
 <m:exec expr='D ^W4GLIST' />
</div>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































