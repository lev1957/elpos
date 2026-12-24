<html>
<!-- -------------------- w4lhbnew.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4LHBVW' />

<%@ include file="w4tdpad.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function ChangeSum(i,pr)
{
  var bftid="bft"+i
  var aftid="aft"+i

  var bftvl=ClearNum(GetVl(bftid))
  var aftvl=ClearNum(GetVl(aftid))

  var bft=GetId(bftid)
  var aft=GetId(aftid)

  if ( bft !== null && bft !== undefined )
  {
   bft.value=bftvl
  }
  if ( aft !== null && aft !== undefined ) 
  {
   aft.value=aftvl
  }

  var mam=<m:out expr='+$$MAMD^W4L($$^%L1DC(%ARG("DAT"),3))' /> 

  if ( pr == '1' && !(isNaN(bftvl)) ) 
  {
   aftvl=bftvl*(100+mam)*.01
   if ( aft !== null && aft !== undefined )
   {
    aft.value=Format(aftvl,2)
   }
  }

  if ( pr == '2' && !(isNaN(aftvl)) ) 
  {
   bftvl=aftvl*100/(100+mam)
   if ( bft !== null && bft !== undefined )
   {
    bft.value=Format(bftvl,2)
   }
  }

  var Tbl=GetId("TblInvcBd")
  var bftinvc=Tbl.rows[1].cells[1].innerHTML
  if (isNaN(bftinvc)) { bftinvc=0 } 

  var sumbft=0 
  if ( !isNaN(bftvl) )
  {
    sumbft= +bftinvc+(+bftvl)
  }
 
  var k,vl
  for ( k=1 ; k < 4 ; k++ )
  {
    if ( +k !== +i)
     {
      
       vl=GetVl("bft"+k)
       if ( isNaN(vl) ) vl=0;
       sumbft=+sumbft+(+vl)

     }
  }
  sumaft=sumbft*(100+mam)*.01
  GetId("bftot").innerHTML="<b>"+Format(sumbft,2)+"</b>"
  var aftot=GetId("aftot")
  if ( aftot !== null && aftot !== undefined ) 
  {
   aftot.innerHTML="<b>"+Format(sumaft,2)+"</b>"
  }
  GetId("tax").innerHTML="<b>"+Format(+sumaft-sumbft,2)+"</b>"
  GetId("tot").innerHTML="<b>"+Format(sumaft,2)+"</b>"

}

function SetSt(i)
{
  var prm="w4lhbnew.SetSt;"+i+";"+ClrVl("cmnt"+i)+";"+ClrVl("bft"+i)+";"+ClrVl("aft"+i)
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTST^W4LHBNEW(PRM) W 1' varName='PRM' varValue='prm' />
}

function Back1()
{
 BackHref("HRFHB")
}

function Back()
{
  <m:if expr='+$G(%ARG("GROUP"))=0'>
   Back1()
   return
  </m:if>

  NextInvoice('<m:out expr='$G(%ARG("LKH"))' />') //--- Skip customer
} 

function Submit(cust,csr)
{
 if ( typeof csr == 'undefined' ) csr=0

 if (cust.indexOf(";") > -1 ) cust=ParseTxt(cust,";",1,1) 

 var tz=GetVl("TZ")
 var prm="w4lhbnew.Submit;"+tz
 var errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
 errtz=Trim(errtz)
 if ( errtz == '0' || tz == '' ) 
 { 
   MsgA("ERRTZ")
   GetId("TZ").focus()
   return
 } 


 var prm="w4lhbnew.Submit;"+cust+";"+tz+";<m:out expr='$G(%ARG("GROUP"))' />"

 //alert("w4lhbnew.Submit:prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NEW^W4LHBNEW(PRM)' varName='PRM' varValue='prm' />
 //alert("w4lhbnew.Submit:Nom="+Nom)

 if (isNaN(Math.abs(Nom)) )
 {
  <m:if expr='+$G(%ARG("GROUP"))=0' > // --- lo hafakat heshbonit kvuzatit
   MsgA(Nom)
   //Back()
   if ( Nom == 'ERRTZ' )
   { 
     var tzel=GetId("TZ")
     if ( tzel !== null && tzel !== undefined )
     {
       tzel.style.backgroundColor="lightyellow"
       tzel.focus()
     }
   }
   return 
  </m:if> // --- end lo heshbonit kvuzatit

  NextInvoice(cust) //--- Skip customer
  return;
 }

 if ( Math.abs(Nom) < 1)
 {
  <m:if expr='+$G(%ARG("GROUP"))=0' > // -- lo hafakat heshbonit kvuzatit
   Back()
   return
  </m:if>

  NextInvoice(cust) // ---- Skip Customer
  return;
 }

 var prn=1
 if ( csr == 1 ) prn=2 // -- CSR PRINTER

 <m:if expr='$G(%ARG("PRINT"))?1N.N' >
  prn="<m:out expr='%ARG("PRINT")' />"
 </m:if> 

 var group="<m:out expr='$G(%ARG("GROUP"))' />"
 var dat="<m:out expr='$G(%ARG("DAT"))' />"
 
 ShowInvoice(Nom,cust,prn,group,dat)
}

function ShowInvoice(Nom,cust,prn,group,dat,notz)
{
 if ( typeof notz == "undefined" ) notz="0"

 var prm="w4lhbnew-Submit-hbmas;"+Nom+";H"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ERHBMAS^W4LHBNEW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 //alert("w4lhbnew.ShowInvoice;.a="+a)

 var ermas=ParseTxt(a,"*",1,1)  
 var ermasmsg=ParseTxt(a,"*",2,2)  
 if ( !isNaN(ermas) )
 {
    if (( ermas == 422 || ermas == 432 ) && notz == "0" ) // -- HOSER TZ SHEL LAKUAH
    {
     var to="w4vvtz.jsp?JB="+GetJB()+"&FIRST=1&CODDOC=H&HB="+Nom+"&CUST="+cust+"&PRN="+prn+"&GROUP="+group+"&DAT="+dat
     CallIfr(to,"ifr",self,100,"40%","70%","30%","15%")
     return 
    }

    if (+ermas > 0 && +ermas !==200 )
    {
      MsgA("HBMASERROR",ermas+"<>"+ermasmsg)
    }
 }

 var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+cust+"&PRINT="+prn
 to=to+"&ORDLIST="+GetVl("ordlist")
 to=to+"&ORDCONT="+GetVl("ordcont")

 if ( +group > 0 )
 {
  to=to+"&DAT="+dat+"&GROUP="+group
 }
 
 self.location.replace(to)

}


function NextInvoice(cust) // --- if Invoice wasn't printed
{
  if ( cust.indexOf(";") > -1 ) cust=ParseTxt(nextcust,";",1,1)

  prm="w4lhbnew.NextInvoice;"+cust+";<m:out expr='$G(%ARG("DAT"))' />;<m:out expr='$G(%ARG("GROUP"))' />"
  //alert("w4lhbnew.NextInvoice. prm="+prm)
  var nextcust=<m:serverExec expr='N CUST S CUST=$$^W4PRMSRV(PRM) S A=$$GETNEXT^W4LHBG(CUST) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
  //alert("w4lhbnew.NextInvoice. nextcust="+nextcust)
  nextcust=Trim(nextcust)
  nextcust=nextcust.replace(/ /g,"")

  if ( nextcust == '<PUSTO>' ) nextcust=""

  if ( nextcust.indexOf(";") > -1 ) nextcust=ParseTxt(nextcust,";",1,1)

  if ( nextcust !=='' && nextcust !==' ')
   {
    var hrf=self.location.href
    hrf=HrefWithoutPrmS(hrf,"&LKH")+"&LKH="+nextcust
    //alert("newhrf="+hrf)
    self.location.replace(hrf)
    return
   }

  <m:if expr='$G(%ARG("GROUP"))=1'>
   self.location.replace("w4lhbg.jsp?JB="+GetJB())
   return
  </m:if>

  Back1()
}

function OnLoad()
{
 <m:if expr='$$GRNONOW^W4LHBNEW' >
   Submit('<m:out expr='$G(%ARG("LKH"))' />')
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LHBNEW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































