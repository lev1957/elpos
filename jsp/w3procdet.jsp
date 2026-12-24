function Code()
{
 return "<m:out expr='$$GET^%W1PRM("CODE")' />"
}

function SetVl(Vl,ID)
 {
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.value=Format(Vl,2);
  sum.readOnly=true
 }


function SetCity(elv)
{
 var prm='w3orddet.SetCity;'+ClrRkv(elv)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3HZMST(JB,"CITY",$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) W 1' varName='PRM' varValue='prm' />
}

function ClickTaw(opt)
{
 //alert("vltaw="+GetVl("taw"))
 if ( GetVl("taw") == '0' )
 {
   var prm=""
   SetValue("CITY","")
   SetReadOnly("CITY",false)
   SetReadOnly("HOME",false)
   SetReadOnly("FLAT",false)
   SetReadOnly("FLOOR",false)
   SetReadOnly("ENTRANCE",false)
   SetReadOnly("STREET",false)

   var a=<m:serverExec expr='D KILL^%W1PRM("TAW") W 1' varName='PRM' varValue='prm' />

   return
 }

 if (typeof opt == 'undefined' ) { opt == '' }

 if ( opt == '0' ) return

 TakeAway()

}

function CallTfr(code , svlk )
 {
 if ( typeof svlk == 'undefined' ) svlk=false
 <m:if expr='$L($G(%ARG("PWRLNKID")))'>
  svlk=true
 </m:if>

 if ( code == undefined || code == null ) return
 if ( code == "" ) return
 if ( code.length < 4 ) return

 if ( !Small() )
 {
  var changecd=getCookie("CHANGECD"+GetJB())
  if ( changecd == '1' ) return
 }
 //alert("CallTfr.GetFldHd")
 var to=GetFldHd(code)

 //alert("CallTfr.to="+to)

 if (svlk) { to=to+"<>1" }

  //alert("CallTfr:code="+code+"  prm="+to)

  var a=<m:serverExec expr='D ^W3SETHD(PRM) W 1' varName="PRM" varValue="to" />
  
  //alert("CallTfr.a="+a)
  if ( GetId("DAT") !== null && GetId("DAT") !== undefined )
  {
   var dat=document.getElementById("DAT").value
   var day=<m:serverExec expr='W $$^W3DAY(DAT)' varName="DAT" varValue="dat" />
   var dayid=document.getElementById("DATIDday")
   if (dayid !==null && dayid !== undefined)
     {
      dayid.innerHTML=day
     }
  }
  return to;
 }

function GetTmp(ii)
{
  var prm="w3procdet.GetTmp;"+ii
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$P($G(@$$^W4TMPORD),"~",PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
  a=Trim(a)
  if ( a == "<PUSTO>" ) a=""
  return a
}

function GetFldHd(code) 
 {
   var mkt="<m:out expr='$$T^W3HZHD' />"
   //alert("GetFldHd.mkt="+mkt) 
   //alert("GetFldHd:code="+code)
   var i,j,ln,bg,fn,to,nm,vl;
   to="~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
   ln=LenDlm(mkt,";")
   var prm="w3procdet.GetFldHd"
   var tmpord=<m:serverExec expr='N A S A=$G(@$$^W4TMPORD) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
   tmpord=Trim(tmpord)
   if ( tmpord == "<PUSTO>" ) tmpord=""
   //alert("tmpord="+tmpord)
   //alert("ln="+ln)
   for (ii=2; ii<ln+1; ii++)
    {
     nm=ParseTxt(mkt,";",ii)
     if (nm.length>0) 
     {
       vl=ClrVl(nm)
       if ( nm == "CITY" ) { vl=ClrCity() }
       if ( nm == "STREET" )
       { 
        vl=ClrStreet()
        if ( vl.indexOf("%3B") ) vl=ParseTxt(vl,"%3B",1,1)
        if ( vl.indexOf("%2C") ) vl=ParseTxt(vl,"%2C",1,1)
        if ( vl.indexOf(",") ) vl=ParseTxt(vl,",",1,1)
        //alert("street="+vl)
       }
       if ( vl == "" && ( GetId(nm) == null || GetId(nm) == undefined ) )
       { 
         vl=ParseTxt(tmpord,"~",ii,ii)
       }
       vl=vl.replace(/~/g,"")
       bg=Parse(to,"~",1,ii-1)
       fn=Parse(to,"~",ii+1,ln)
       if (ii>1&&ii<ln) { to=bg+"~"+vl+"~"+fn; }
       if (ii==1)  { to=vl+"~"+fn; }
       if (ii==ln) { to=bg+"~"+vl; }
     }
    }
    var lk=Parse(code,"~",1,1)
    to=lk+"~"+Parse(to,"~",2,26)+"~"+lk+"~"+Parse(to,"~",28,ln)
    //alert("to="+to)
    return to;
 }


function Fill(nmb)
{
 var a=<m:serverExec expr='D FILL^W3ORDHD(NMB) W 1' varName='NMB' varValue='nmb' />
}

function ChangeAdShaa(shaaid,doit)
{
  if ( typeof doit == 'undefined' ) doit=false
  var shaa=GetVl(shaaid+":T")
  var adshaahr=GetId("ADSHAAhrid")
  var adshaamn=GetId("ADSHAAmnid")
  if ( adshaahr == null || adshaahr == undefined ) return
  if ( adshaamn == null || adshaamn == undefined ) return
  adshaa=adshaahr.value+":"+adshaamn.value 

  //alert("shaa="+shaa+" adshaa="+adshaa) 

  if ( adshaa == "00:00" || adshaa == "0:0" || doit )
  {
   var prm="w3orddet.BodyLoad;"+shaa
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SHIFTSHAA^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("ChangeAdShaa.a="+a)
   var a1=ParseTxt(a,":",1,1)
   var a2=ParseTxt(a,":",2,2)
   //alert("a1="+a1+"  a2="+a2) 

   adshaahr.value=+a1
   adshaamn.value=+a2
  } 
}

function OnChangeHouer(code)
{
 var hr=GetVl("SHAAhrid")
 var mn=GetVl("SHAAmnid")
 var todat=GetVl("DAT")

 setCookie("CHNTM"+GetJB(),"1",1)
 var hzm=GetPrmOrd()

 if ( !timold ) timold=""
 if ( +hzm > 0 )
 {
   var prm="w3procdet.jsp.OnChangeHouer;"+hzm
   timold=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$SHAA^W4HZMST(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   timold=Trim(timold)
   console.log("OnChangeHouer.timold="+timold)
 }

 if ( timold == "<PUSTO>" ) timold=""

 var prm="w3procdet.OnChangeHouer;"+todat+";"+hr+":"+mn
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NEWDAT^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 if ( GetId("DAT") )
 { GetId("DAT").value=a}

 <m:if expr='$$ADSHAA^W4PRM'>
  ChangeAdShaa("SHAA",true)
 </m:if> 

 //CallTfr(code) 
}


function dtfocus()
{
 var dt=document.getElementById("DAT")
 if (dt !==null && dt !== undefined)
   {dt.focus();}
}


function hrfocus()
{
 return;
 var hr=document.getElementById("SHAAhrid")
 if (hr !==null && hr !== undefined)
   {hr.focus();}
}

function mnfocus()
{
 return;
 var mn=document.getElementById("SHAAmnid")
 if (mn !==null && mn !== undefined)
   {mn.focus();}
}

function ExistAdrAzor(city,street,home)
{
   var azor=""
   var prm="ExistAdrAzor;"+city+"^"+street+"^"+home
   //alert("ExistAdrAzor.prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N AZ S AZ=$$EXAZ^W3AZR(PRM) S:AZ="" AZ="<PUSTO>" W AZ' varName='PRM' varValue='prm' />
   //alert("ExistAdrAzor.a="+a)

   a=Trim(a)
   if ( a == "<PUSTO>" ) a=""
   if ( a == "NOACT" ) return a
   if ( a !=="" ) azor="1;"+a
   //alert("ExistAdrAzor.azor="+azor)
   return azor
}

function Dms(sum,noplgn)
{
 if (sum === undefined) return 0;
 if (typeof sum === 'undefined') return 0;
 if ( TakeAwayOrder() ) return 0;

 var dmsvl=GetId("DMSH").value 
 if ( dmsvl.indexOf("!") > -1 ) return dmsvl // -- 20/10/23

 if (typeof noplgn === 'undefined')
 {
   <m:if expr='$$POLYGON^W4PRM'>
    noplgn='0'
   </m:if>
   <m:if expr='+$$POLYGON^W4PRM=0'>
    noplgn='1'
   </m:if>
 }

 //alert("Dms.noplgn="+noplgn)

 //alert("code=<m:out expr='$G(%ARG("LKH"))' />")
 /*
 <m:if expr='$G(%ARG("LKH"))'>
  <m:if expr='$D(@$$^W4GL("W4DMSPEC")@(%ARG("LKH")))'>
   var dms='<m:out expr='$G(@$$^W4GL("W4DMSPEC")@(%ARG("LKH")))' />'
   return +dms
  </m:if>
  <m:if expr='$D(@$$^W4GL("P1LKDM")@(%ARG("LKH")))'>
   var dms=0
   return +dms
  </m:if>
 </m:if>
*/

 <m:if expr='$$MUSTREGISTRY^W3PRM' >
  var cityv="<m:out expr='$$IR^W3L($G(%ARG("LKH")))' />"
  var streetv="<m:out expr='$$KTV^W3L($G(%ARG("LKH")))' />"
  var homev="<m:out expr='$$BAIT^W3L($G(%ARG("LKH")))' />"
 </m:if>

 <m:if expr='+$$MUSTREGISTRY^W3PRM=0' >
  var cityv=ClrCity()
  //alert("cityv="+cityv)
  if (cityv==="") return 0;
  var code='<m:out expr='$G(%ARG("LKH"))' />'
  var streetv=ClrStreet()
  var homev=ClrVl("HOME")
 </m:if>

 //alert("Dms: sum="+sum+" noplgn="+noplgn) 
 if ( parseInt(noplgn) == 0 )
 {
  <m:if expr='$$POLYGON^W4PRM&(+$$CLOSE^W4HZMST($$GETP^%W1PRM("HZM"))=0)'>

  var address=Street()+" "+GetVl("HOME")
  if ( City() !== "TAKEAWAY") address=address+","+City() 

  var prm="w3procdet.Dms;"+ClWeb(cityv)
  //alert("prm="+prm)
  var mrkto=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("NMAP"),KILL^%W1PRM("AZRPLGN"),KILL^%W1PRM("MRKTO") D PUT^W3HZMST(JB,"DMSH","") N A S A=$$MSDTO^W3CTYIDK(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
  mrkto=Trim(mrkto) 

  <m:if expr='$$^W4ELPOS&(+$$MSDR^W4PRM=0)'>
   mrkto="M1" 
  </m:if>

  //alert("Dms.address="+address+"  mrkto="+mrkto)
  //if ( mrkto == '<PUSTO>') return 0

  if ( mrkto == '<PUSTO>') return MinDms()

  if ( mrkto.substr(0,1) == "M" ) // -- mapa
  {
   var nmap=mrkto.substr(1,mrkto.length)
   //alert("address="+address+"  nmap="+nmap )

   if ( !isNaN(nmap) )
   {
    if ( +nmap > 0 )
    {
     var prm="w3procdet.Dms;"+nmap
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("NMAP",PRM) W 1' varName='PRM' varValue='prm' />
     map=getCookie("MAP<m:out expr='$$^W4MYDVN' />")

     if ( map !== null && map !== undefined ) 
     {
       var azor=ExistAdrAzor(City(),Street(), GetVl("HOME"))
       //alert("azor="+azor)
       if ( azor == "NOACT" )
       {
         MsgA("OUTOFRANGE!")
         return MinDms()
       }

       if ( azor !== "" )
       {
        var dms=DmsAzor(azor)
        //alert("Exist.dms="+dms)
        GetId("DMSH").value=dms
        FillDlvData(azor)
        //alert("afterFillDlvDataExist.dms="+dms)
        return dms
       }

       var prm=GetJB()+""
       var Coord=<m:serverExec expr='N A S A=$TR($$COORD^W3HZMST(PRM),";",",") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
       Coord=Trim(Coord)
       if ( Coord !=="" && Coord !== "<PUSTO>" )
       {
         setTimeout('DefGeoParameters("'+Coord+'")',300)
         return ""
       }

       DefDmsPlgn(map,City(),Street(),GetVl("HOME"))
       return ""
     } 
    }
   }
  }

  //alert("mrkto="+mrkto)
  if ( !isNaN(mrkto) )
  {
    if ( +mrkto>0 )
    {
      var prm="w3procdet.Dms;"+mrkto
      var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM) W 1' varName='PRM' varValue='prm' />
      ChangeTime()  
      //alert("mrkto="+a+" -- writed !")
    }
  }
  </m:if> // --- end polygon

 } // -- noplgn=0

 prm=code+"^"+cityv+"^"+streetv+"^"+homev+"^"+sum+"^"+noplgn
 var dms=<m:serverExec expr='W +$$^W4COMPDM(JB,"",$$GETP^%W1PRM("HZM"),PRM)' varName="PRM" varValue="prm" />
 //alert("Dms: dms="+dms)

 if ( parseInt(noplgn) !== 0 ) ChangeTime() // NE POLYGON

 if (isNaN(dms)) return 0
 if (dms=="") return 0
 return +dms
}

function MinDms()
{
  var mindms=<m:out expr='+$G(@$$^W4PRM@("OUTRNGDM"))' />

  if ( mindms>0 )
  {
    var yes=confirm(Txt4Msg('OUTRNGDM',mindms))
    if ( yes ) return mindms
    return 0
  }
  return 0
}

function Hnh(sum)
{
 <m:if expr='$$^W4DLVCSR'>
  var prm="w3orddet.Hnh-0"
  var hnh=<m:serverExec expr='W $$TOTORD^W3HZMST(JB)+$$DMSH^W3HZMST(JB)-$$TSHL^W3HZMST(JB)' varName="PRM" varValue="prm" />
  hnh=Trim(hnh)
  return Format(hnh,2)
 </m:if>

 if (sum === undefined) return 0;
 if (typeof sum === 'undefined') return 0;
 if (+sum===0) return 0;
 var prm="w3orddet.Hnh"
 var ahuz=<m:serverExec expr='W +$$AHUZ^W3MENUBT' varName="PRM" varValue="prm" />
 if (isNaN(ahuz)) return 0
 if (ahuz=="") return 0
 return (ahuz*sum*.01)
}

function TotOrd(param)
{
 if ( typeof param == 'undefined' ) param=""
 var prm="w3orddet.TotOrd;"+param
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$TOTORD^W4GETSUM(JB,PRM)' varName='PRM' varValue='prm' /> 
 //alert("TotOrd="+a)
 return a
}

function OrdDetDisable()
 {
         //  1 ; 2  ;  3   ;; 5   6     7           13    14   15     16
   var mkt="<m:out expr='$$T^W3HZHD' />"

   var i,ii,j,ln,bg,fn,to,nm,vl;
   to="~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
   ln=LenDlm(mkt,";")
   //alert("mkt="+mkt)
   for (ii=0; ii<ln; ii++)
    {
     nm=ParseTxt(mkt,";",ii)
     if (nm.length>0) 
     {
       el=GetId(nm)
       if ( el !== null && el !== undefined )
       {
        el.readOnly=true
        el.disabled=true
       }
     }
    }
 }


function Correspondence()
{
  var hrf=self.location.href
  PutHrf("HREF-S",hrf)

  var lk='<m:out expr='$G(%ARG("LKH"))'/>'
  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=L"+lk
  self.location.replace(to)
}




































































































































