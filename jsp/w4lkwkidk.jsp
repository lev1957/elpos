<html>
<head>
<!-- ---------------- W4LKWKIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function Show()
{
 MsgI("WAIT")
 setTimeout("Show1()",600)
} 

function Show1()
{
 var arrdays=document.getElementsByName("days")
 var days=""
 var len=arrdays.length
 //alert("len="+len)
 for ( var i=0 ; i< len ; i++ )
 {
  //console.log("arrdays["+i+"]="+arrdays[i].checked)
  var nday=i+1
  <m:if expr='$$GIMA^W4LKWK'>
  nday=i+6
  </m:if>
  if ( arrdays[i].checked ) days=days+nday+""
 }
 if ( days == "" )  
 {
   MsgA("FILLDAYS")
   return
 }

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DAYS")
 hrf=hrf+"&DAYS="+days
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ChangeNewDat(lk)
{
  var el=GetId("newday"+lk)
  if ( !el ) return
  var eldat=GetVl("newdat"+lk)
  if ( eldat == "" ) { el.innerText="" ; return}
  var prm="w4lkidk.ChangeNewDat;"+eldat
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$H2U^%L1FRM($$^%L1DC(PRM,9)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //console.log("a="+a)
  if ( a !=="" && a !=="<PUSTO>" ) el.innerHTML=a
} 

function ClearV()
{
 var i,lcell,nomlast,tri,chk

 var vl=GetVl("clr")
 var t=GetId("Tbl")
 if( !t ) return

 var rows=t.rows
 for ( i=1 ; i<t.rows.length ; i++ )
 {
  tri=t.rows[i]
  nomlast=tri.cells.length-1
  lcell=t.rows[i].cells[nomlast]
  chk=lcell.querySelector("input[type='checkbox']")
  if (chk )
  {
   if ( +vl > 0 ) chk.checked=true
   else chk.checked=false
  }
 }
}

function ShowOrd(Nom)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Submit()
{
 var i,Id,lk,chk,prm,ord,elord,newdat,newshaa,newmin
 var listlk=""

 var t=GetId("Tbl")
 
 for ( i=1 ; i< t.rows.length ; i++ )
 {
   Id=t.rows[i].id
   lk=Id.substr(2)
   
   chk=GetId("chk"+lk)
   elord=GetId("ord"+lk)
   newdat=GetVl("newdat"+lk)
   newshaa=GetVl("newshaa"+lk)
   newmin=GetVl("newmin"+lk)
   //alert("lk="+lk+" elord="+elord)
   if ( elord )
   {
    if (chk) {
     if (chk.checked) {
      ord=elord.innerText
      prm="w4lkwkidk.Submit;"+lk+";"+ord+";"+newdat+";"+newshaa+";"+newmin
      //alert("prm="+prm)
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4LKWK(PRM)' varName='PRM' varValue='prm' />
      //alert("a="+a)
     }
    }
   }
 }// -- for

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&CREATE")
 self.location.replace(hrf)
}

function SubmitOrds()
{
  var elqn,prm
  prm="w4lkwkidk.SubmitOrds;"
  var mqn = document.querySelectorAll('input[id^="qn"]');
  for ( elqn of mqn ) {
    prm=prm+elqn.id+"^"+elqn.value+"~"
  }
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$UPDATE^W4LKWK(PRM)' varName='PRM' varValue='prm' />
  MsgA("DONE")
  parent.hd.Back()
}










function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onMouseUp="ifrHide('MUST')" >
<m:exec expr='D ^W4LKWK' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>




