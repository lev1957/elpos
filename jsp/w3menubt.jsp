
<html>
<!--   ------------------- w3menubt.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3MENUBT" S:+$$SFC^W3CSS=0 W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' />
<m:exec expr='S EEFROM="W3MENUHD" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<style>
 span { font-size:11pt }
 img {
  <m:out expr='$$RAD^W3CSM(0)' />
 }

<m:if expr='$$^W4DLVCSR=2&(+$$CCWEBR^W4PRM=0)&(+$$MMCC^W4PRM=0)' >
 td { color:yellow }
</m:if>

<m:if expr='($$CCWEBR^W4PRM!$$MMCC^W4PRM)&($$COLOR^W3PRM="OG")' >
 td { color:brown }
</m:if>

</style>

<script>

<m:exec expr="D FORMAT^%W1JS" />
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function Set(Vl,ID)
 { 
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.value=Format(Vl,2);
 }
 
function AskSale(mtn)
{
 var fr=parent.mnp
 if ( fr == null || fr == undefined ) return
 var frprt =fr.prt
 if ( frprt == null || frprt == undefined ) return
 frprt.AskSale(mtn)
}


var b=-1
function TermOrd()
{
 //alert("TermOrd: parent.tsf="+parent.tsf)
 if (parent.mnp.tsf !== null && parent.mnp.tsf !== undefined && b<0 )
 {
  var a=parent.mnp.tsf.Submit()
  //alert("a="+a)
  if (!a) return;
 }

 var prm=""
 var mtb=<m:serverExec expr='D KILL^%W1PRM("MEMBOPT") S A=$$MTB^W3MENUBT S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( mtb == '<PUSTO>' ) mtb = " "

 var minmh=<m:serverExec expr='W +$$MHMIN^W3SP($$CITY^W3HZMST(JB))' varName='PRM' varValue='prm' />
 minmh=Trim(minmh)

 var totord=+parent.ord.TotOrd()
 //alert("minmh="+minmh+"  totord="+totord)

 if ( ( minmh > 0 ) && (totord < minmh) )
  {
   if ( !confirm(Txt4Msg("LESSPRICEMIN",minmh+";"+mtb))) return
  }

 var totord=+parent.ord.TotOrd()
 var prm=totord+""
 //alert("prm="+prm+" jb=<m:out expr='JB' />")
 var mtn=<m:serverExec expr='W $$MVC2^W3MVC(PRM)' varName='PRM' varValue='prm' />
 //alert("mtn="+mtn)
 if ( mtn !== "<PUSTO>" && getCookie("MVC"+GetJB()) !=='1' )
 {
   AskSale(mtn)
   return
 }


 mtn=<m:serverExec expr='W $$COUP^W3MVC' varName='PRM' varValue='prm' />
 
 if ( mtn !== "0" && getCookie("MVC"+GetJB()) !=='1' )
 {
   mvc=ParseTxt(mtn,";",2,3)
   //alert("mvc="+mvc)
   AskSale(mvc)
   return
 }

 prm="TermOrd"
 var checker=<m:serverExec expr='W +$$GET^%W1PRM("CHECKER")' varName='PRM' varValue='prm' />

 var to 

 <m:if expr='$$DLVWEB^W4DLVCSR!$$CCWEBR^W4PRM' >
  prm="TermOrdDlvWeb"
  var a=<m:serverExec expr='W $$TERMORDDLVWEB^W3MENUBT' varName='PRM' varValue='prm' />

  var j5=""
  <m:if expr='$$J5^W4PRM'>
   j5="&J5=1"
  </m:if>

  parent.location.replace(PayPage()+'?JB='+GetJB()+'&COMPRVIEW=0'+j5);
  
  return
 </m:if>

 var mo=parent.hd.document.getElementById("memberopt")
 if ( mo !== undefined && mo !== null)
 {
  if (parent.hd.document.getElementById("memberopt").style.visibility=="visible")
   {to="w3orddet.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE="+GetCode();
    if ( checker > 0 )
     {
      to="w3uterm.jsp?JB=<m:out expr='+$G(JB)' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />"
     }
    parent.location.replace(to);
    return;
   }
 }

 to="w3user.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />"
 <m:if expr='$$GET^%W1PRM("CODE")&(($$GET^%W1PRM("CODE")["~")=0)' >
 to="w3orddet.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />"
 </m:if>

 parent.location.replace(to)

}

function GetCode()
{
 return parent.hd.GetUserValue()
}

function Back2Enter()
{
 if (parent.ord !== null && parent.ord !== undefined)
  { var ordtb=parent.ord.document.getElementById("TblOrd")
   if (ordtb !== null && ordtb !== undefined)
     {
      <m:if expr='$$DLVWEB^W4DLVCSR'>
         var hrf=HrefWithoutFirst(parent)
         PutHrf("DLVEDIT",hrf)
         setCookie("DLVEDIT"+GetJB(),"1")
         var hrf=GetHrf("HRFDET")
         //alert("hrf="+hrf)
         if ( hrf.indexOf("?JB=0") > -1 ) 
         {
          hrf=ParseTxt(hrf,"?JB=0",1,1)+"?JB="+GetJB()+ParseTxt(hrf,"?JB=0",2,20)
          hrf=HrefWithoutPrmS(HRF,"&NEWPAGE")
          parent.location.replace(hrf)
          return
         }

         parent.location.replace("w3orddet.jsp?JB="+GetJB()+"&W4LKH=1")
         return
      </m:if>

      if ( ordtb.rows.length > 1 )
        {
          var back=confirm(Txt4Msg("SURECANCEL"))
          if (!back) return;
          ShowRcn()
        }
      }
   }
  ShowRcn()
 //parent.close()
}

function Misc()
{
 parent.mnp.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POP3&FIRST=1")

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SOPT")
 hrf=hrf+"&SOPT=POP3"
 self.location.replace(hrf) 
} 

function Back()
{
 var hrf=parent.location.href
 hrf=HrefWithoutPrmS(hrf,"&SOPT")
 parent.location.replace(hrf)
}

function ShowRcn()
{
  parent.location.replace("w3rcn.jsp?JB=<m:out expr='$G(JB)' />")
}

function Exit()
{
  var yes=confirm(Txt4Msg("ORDBECANCELLED") )
  if (!yes) return

  <m:if expr='$$MMCC^W4PRM' >
   var prm="w3menubt.Exit"
   var a=<m:serverExec expr='D KILLCC^W3ORDDET W 1' varName='PRM' varValue='prm' />
   parent.close()
   return
  </m:if>

  var to=GoHome4()
  <m:if expr='$$DLVWEB^W4DLVCSR'> 
   to=OrdDetFirst()
  </m:if>

  parent.location.replace(to)
}

function OnLoad()
{
 var btnterm=document.getElementById("termid");
 var tblord=parent.ord.document.getElementById("TblOrd");
 //alert("tblord="+tblord)
 if (tblord === null) return;
 if (tblord === undefined) return;
 //alert("tblord.length="+tblord.rows.length)
 if (btnterm===null) return;
 if (btnterm===undefined) return;
 btnterm.style.visibility="hidden";
 if (tblord.rows.length>1)
  {
    btnterm.style.visibility="visible";
    parent.ord.ShowSum()
  }
 var discont=document.getElementById("iddiscont")
 if (discont !== undefined && discont !== null )
 {
   discont.readOnly=true
 }
 var sum=document.getElementById("idsum")
 if (sum !== undefined && sum !== null )
 {
  sum.readOnly=true
 }

 var err=getCookie("ERRDET"+GetJB())
 if ( err !== null && err !== undefined && err !=="" )
 {
   var res=confirm(Txt4Msg("WASDATAERRORS"))
   if ( !res )
   { 
     Exit()
     return
   }
   setCookie("ERRDET"+GetJB(),"",0)
 }
}

</script>
</head>

<body class="bodybt" onLoad="OnLoad()" >
<m:exec expr='D ^W3MENUBT' />
</m:session>

</body>
</html>























