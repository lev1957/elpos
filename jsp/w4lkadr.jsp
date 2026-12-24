noIfrHide=0

function City()
{
  var hrf=self.location.href
  if ( hrf.indexOf('w3orddet.jsp') >-1 ) 
  {
  <m:if expr='$$POLYGON^W4PRM' >
    var Str=GetVl("STREET").trim()
    //alert("Str="+Str)
    if ( Str !=="" && !isNaN(Str) ) return "TAKEAWAY"

    if ( Str.indexOf("%2C") > -1 )
    {
     var vl=ParseTxt(Str,"%2C",2,2)
     //alert("City="+vl)
     return vl.trim()
    }  

    if ( Str.indexOf("%3B") > -1 )
    {
     var vl=ParseTxt(Str,"%3B",2,2)
     //alert("City="+vl)
     return vl.trim()
    }  

    var vl=ParseTxt(Str,",",2,2)
    //alert("City="+vl)
    return vl.trim()
  </m:if>
  }

  if ( GetVl("taw") == '1' ) return 'TAKEAWAY'
  return GetVl("CITY").trim()
}

function ClrCity()
{
  return ClrRkv(City())
}

function TakeAwayOrder()
{
 if ( City() == "TAKEAWAY" ) return true
 var street=Street()
 if (street.indexOf("TAKEAWAY") > -1 ) return true
 return false
}
/*
function FindCity(el)
{
 //alert("el="+el)
 
 if (el===null) return;
 if (el===undefined) return;

 ChangeFld()

 noIfrHide=0;
 var elv=el.value
 var fr=document.getElementById("ifr")

 if ( elv.substr(0,1) == "!" )
 {
   fr.style.visibility="hidden"
   fr.src=""
   return
 }

 var to="w4city.jsp?JB=<m:out expr='$G(JB)' />+"&FIND="+ClrRkv(elv)
 //alert("FindCity: to="+to)
 fr.src=to
 //alert("src="+fr.src)

<m:if expr='$$^W4DLVCSR' >
 fr.style.left="<m:out expr='$$^W4KF(500)' />px"
 fr.style.width="<m:out expr='$$^W4KF(280)' />px"
 fr.style.height="<m:out expr='$$^W4KF(320)' />px"
 fr.style.top="260px"
 <m:if expr='$$^W4TABLET!$$^W4SMALL' >
  fr.style.top="20px"
 </m:if> 
</m:if>

<m:if expr='+$$^W4DLVCSR=0' >

 <m:if expr='+$$GET^%W1PRM("W4LKH")=0'>
  fr.style.left="<m:out expr='$$^W4KF(500)' />px"
  fr.style.width="<m:out expr='$$^W4KF(240)' />px"
  fr.style.height="<m:out expr='$$^W4KF(280)' />px"
  fr.style.top="200px"
 </m:if>

 <m:if expr='+$$GET^%W1PRM("W4LKH")'>
  fr.style.left="<m:out expr='$$^W4KF(500)' />px"
  fr.style.width="<m:out expr='$$^W4KF(240)' />px"
  fr.style.height="<m:out expr='$$^W4KF(280)' />px"
  fr.style.top="200px"
 </m:if>

 <m:if expr='$$^W4SMALL'>
  fr.style.left="200px"
  fr.style.width="300px"
  fr.style.height="340px"
  fr.style.top="250px"
 </m:if>

</m:if>

 <m:if expr='$$^%W1DIR="LTR"' >
  fr.style.left="65%"
 </m:if>

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}
*/

function Street()
{
  var hrf=self.location.href
  if ( hrf.indexOf('w3orddet.jsp') >-1 ) 
  {
  <m:if expr='$$POLYGON^W4PRM' >
    var Str=GetVl("STREET")
    if ( Str.indexOf("%2C") > -1 )
    {
     var vl=ParseTxt(Str,"%2C",1,1)
     return vl.trim()
    }

    if ( Str.indexOf("%3B") > -1 )
    {
     var vl=ParseTxt(Str,"%3B",1,1)
     return vl.trim()
    }

    var vl=ParseTxt(Str,",",1,1)
    //alert("Street="+vl)
    return vl.trim()
  </m:if>
  }

  return GetVl("STREET").trim()
}

function ClrStreet()
{
  return ClrRkv(Street())
}

function Dlv()
{
 var hrf=self.location.href
 if ( hrf.indexOf("w3orddet") > -1 ) { return true }
 if ( hrf.indexOf("w5orddt") > -1 ) { return true }
 return false
}

function OnKeyPress(ev)
{
 ChangeFld()
}

function ClickStreet(ir)
{
 if ( typeof ir == 'undefined' ) ir=0
 //alert("ir="+ir)
 if (+ir==0) { noIfrHide=1;return;} 

 ChangeCity()
}

function FindStreet(el)
{
 //alert("el="+el)
 
 if (el===null) return;
 if (el===undefined) return;

 ChangeFld()

 cityv=City()
 if (cityv.length<2) return;
 cityv=cityv.trim()

 noIfrHide=0;
 var elv=el.value
 var fr=document.getElementById("ifr")

 if ( elv.substr(0,1) == "!" )
 {
   fr.style.visibility="hidden"
   fr.src=""
   return
 }

 var to="w3street.jsp?JB=<m:out expr='$G(JB)' />&CITY="+ClrRkv(cityv)+"&FIND="+ClrRkv(elv)
 //alert("FindStreet: to="+to)
 fr.src=to
 //alert("src="+fr.src)

<m:if expr='$$^W4DLVCSR' >
 fr.style.left="<m:out expr='$$^W4KF(110)' />px"
 fr.style.width="<m:out expr='$$^W4KF(280)' />px"
 fr.style.height="<m:out expr='$$^W4KF(320)' />px"
 fr.style.top="260px"
 <m:if expr='$$^W4TABLET!$$^W4SMALL' >
  fr.style.top="20px"
 </m:if> 
</m:if>

<m:if expr='+$$^W4DLVCSR=0' >

 <m:if expr='+$$GET^%W1PRM("W4LKH")=0'>
  fr.style.left="<m:out expr='$$^W4KF(210)' />px"
  fr.style.width="<m:out expr='$$^W4KF(240)' />px"
  fr.style.height="<m:out expr='$$^W4KF(280)' />px"
  fr.style.top="200px"
 </m:if>

 <m:if expr='+$$GET^%W1PRM("W4LKH")'>
  fr.style.left="<m:out expr='$$^W4KF(110)' />px"
  fr.style.width="<m:out expr='$$^W4KF(240)' />px"
  fr.style.height="<m:out expr='$$^W4KF(280)' />px"
  fr.style.top="200px"
 </m:if>

 <m:if expr='$$^W4SMALL'>
  fr.style.left="30px"
  fr.style.width="300px"
  fr.style.height="340px"
  fr.style.top="250px"
 </m:if>

</m:if>

 <m:if expr='$$^%W1DIR="LTR"' >
  fr.style.left="65%"
 </m:if>

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function HideStreet(who)
{
 if ( getCookie("PSW"+GetJB()) =='1' ) return

 if ( GetId("CITY") == null || GetId("CITY") == undefined ) return

 if ( GetId("STREET") == null || GetId("STREET") == undefined ) return

 var city=City()
 if (city=="")
  {
   GetId("STREET").value=""
   return;
  }
 
 var prm="w4lkadr.HideStreet;"+ClrRkv(city)
 var must=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$MUSTSTREET^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
 //alert("must="+must)

 var fr=document.getElementById("ifr")
 if (fr == null || fr == undefined ) return ;
 
 var str=Street()

 if ( must == '1' && Dlv() && fr.style.visibility=="visible" && str.substr(0,1) !=="!" )
  {
   GetId("STREET").value="WRITE-IN-THE-NOTE"
  }
 ifrHide('MUST')
}

function CheckHome()
{
 if ( !Dlv() ) { return true  }

 var cityvl=City()
 var prm=cityvl
 var must=<m:serverExec expr='W +$$MUSTSTREET^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
 //alert("CheckHome:must="+must)
 var streetvl=Street()
 var homevl=GetVl("HOME")

 prm=ClWeb(U2L(cityvl))+":"+ClWeb(U2L(streetvl))+":"+ClWeb(homevl)

 var chk=1

 if ( must == '1' )
  {
   chk=<m:serverExec expr='W $$CHKHOME^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
  }
  //alert("chk="+chk)
  var mehome=ParseTxt(chk,":",2,2)
  var adhome=ParseTxt(chk,":",3,3)
  chk=ParseTxt(chk,":",1,1)
  if ( chk == 0 )
   {
    GetId("HOME").value=""
    Msg("HOMERANGE",mehome+";"+adhome)
    //document.getElementById("HOME").select()
    return false
   }
   //alert("CheckHome")
   LoadBt('1') // --> change Dms
   return true
}

function UpdDmsh(vl)
{
 var dmsh=GetId("DMSH")
 if ( dmsh !== null && dmsh !== undefined )
 {
  var dmsho=GetVl("DMSH")
  dmsh.value=vl
  var idsum=GetId("idsum")
  if ( idsum !== null && idsum !== undefined )
  {
   idsum.value=GetVl("idsum")-dmsho+vl
  }
 } 
}

function TakeAway()
{
   ChangeFld()

   cityv=ClWeb(City())
   //alert("w4lkadr.TakeAway.city0.value="+cityv)
   var IDC="tdstreet"
   var street=document.getElementById(IDC);
   var streetvl=Street()

   var i,sel,SEL;
   sel="",SEL=""

   <m:if expr='$$ONLINE^W4DLVCSR'>
    SEL=<m:serverExec expr='S A=$$GETSNIF^W3SNIF S:A="" A="NOK" W A' varName="SEL" varValue="sel" />
   </m:if>

   <m:if expr='$$DLVWEB^W4DLVCSR'>
    SEL=GetVl("STREET")
    SEL=<m:serverExec expr='N NOMAIN S NOMAIN="" S A=$$MRKLST^W3R($$MSDR^W4PRM) S:A="" A="NOK" W A' varName="SEL" varValue="sel" />
   </m:if>

   //alert("SEL="+SEL)
   if (SEL=="NOK") {SEL=""; }

   if ( SEL !== "" )
   {
    var sn,nomsn,nmsn
    for (i=1;i<=LenDlm(SEL,"~");i++)
    {
      sn=ParseTxt(SEL,"~",i,i)
      nomsn=ParseTxt(sn,"^",1,1)

/*
      <m:if expr='$G(%ARG("MSDR0"))=8005'>
      if ( nomsn == 8002 ) continue
      </m:if>
*/

      nmsn=ParseTxt(sn,"^",2,2)
      sel=sel+"<option value='"+nomsn+"'"

      <m:if expr='+$$ONESNIF^W4PLGN(+$$GETP^%W1PRM("MSDR"))=0'> 
      if (+nomsn == +streetvl)
        { sel=sel+" selected='selected'" }
      </m:if> 

      <m:if expr='+$$ONESNIF^W4PLGN(+$$GETP^%W1PRM("MSDR"))'> 
      if ( i == 2 )
        { sel=sel+" selected='selected'" }
      </m:if> 

      sel=sel+">"+nmsn+"</option>";
    }

    var ID='STREET'

    sel="<select id='"+ID+"' name='"+ID+"' onChange='ChangeTaw()'>"+sel+"</select>"

    //alert("sel="+sel)
   
    GetId("hdstreet").innerHTML='<m:out expr='$$^%W1DICT("FROMSNIF")' />'

    street.innerHTML=sel
   }

   var taw=false
   if ( GetId("taw") !== null && GetId("taw") !== undefined )
   {
     if ( GetId("taw").checked ) taw=true
   }

   var cityel=GetId("CITY")

   if ( cityel !== null && cityel !==undefined )
   {
    <m:if expr='$$CITIESTABLE^W3ORDDET&(+$$CITYINPUT^W4PRM=0)'>
     document.getElementById("CITY").selectedIndex=1
    </m:if>
    <m:if expr='+$$CITIESTABLE^W3ORDDET=0!$$CITYINPUT^W4PRM'>
     GetId("CITY").value="TAKEAWAY"
    </m:if>

    document.getElementById("CITY").readOnly=true

    document.getElementById("STREET").value=""
    document.getElementById("STREET").readOnly=true
   } 

   if (( cityel == null || cityel ==undefined ) && taw )
   { GetId("STREET").value="TAKEAWAY,TAKEAWAY" }

   if (( cityel == null || cityel ==undefined ) && !taw )
   { GetId("STREET").value="" }
   
   //alert("city="+GetVl("CITY") )
   SetValue("HOME","")
   SetValue("FLAT","")
   SetValue("FLOOR","")
   SetValue("ENTRANCE","")

   //alert("TakeAway.taw="+taw)
   if ( taw )
   {
    /*
    SetValue("CITY","")
    SetValue("STREET","")
    */

    SetReadOnly("HOME",true)
    SetReadOnly("FLAT",true)
    SetReadOnly("FLOOR",true)
    SetReadOnly("ENTRANCE",true)
    SetReadOnly("STREET",true)
   }

   if ( !taw )
   {
    SetReadOnly("HOME",false)
    SetReadOnly("FLAT",false)
    SetReadOnly("FLOOR",false)
    SetReadOnly("ENTRANCE",false)
    SetReadOnly("STREET",false)
   }

   UpdDmsh(0)

   ChangeTime() // TAW

   CallTfr("<m:out expr='$G(%ARG("CODE"))' />")
}

function ChangeCity()
{
 ChangeFld()

 //alert("ChangeCity")
 cityv=ClWeb(City())
 //alert("ChangeCity.city.value="+cityv)

 var IDC="tdstreet"
 var street=document.getElementById(IDC);
 var streetvl=Street()
 
 var taw=GetId("taw")

 if ( Dlv() )
 {

   if ( cityv == 'TAKEAWAY' )
   {
    if ( taw !== null && taw !== undefined )
    { taw.checked = true } 

    TakeAway()
    return;
   }
   
   var strin='<m:out expr='$$INPUT^W3ORDDET("STREET","70%",40,$$^%W1DIR,"",1)' />'
   <m:if expr='$$POLYGON^W4PRM'>
    strin=strin+'&nbsp;<m:out expr='$$CHKTAW^W3ORDDET(0)' />'
   </m:if>

   //alert("strin="+strin) 
   street.innerHTML=strin 

   var hdstreet = GetId("hdstreet")

   if ( hdstreet !== null && hdstreet !== undefined )
   {
    hdstreet.innerHTML='<m:out expr='$$ZW^W3ORDDET_$$^%W1DICT("STREET")' />'
   }
   var cityel = GetId("CITY")
   if ( cityel !== null && cityel !== undefined )
   {
    cityel.readOnly=false
   }
   GetId("HOME").readOnly=false
   GetId("FLAT").readOnly=false
   GetId("FLOOR").readOnly=false
   GetId("ENTRANCE").readOnly=false

   GetId("STREET").value=""
   GetId("STREET").readOnly=false
   
  var prm="w4lkadr.ChangeCity0"
  var a=<m:serverExec expr='D:($$DMSH^W3HZMST(JB)="")=0 PUT^W3HZMST(JB,"DMSH",""),PUT^W3HZMST(JB,"DMSAH","") W 1' varName='PRM' varValue='prm' />
  //alert("a="+a)
  //alert("todaty="+ToDay())

  if (ToDay()) ChangeTime()

  //alert("ChangeCity:CallTfr")
  CallTfr("<m:out expr='$G(%ARG("CODE"))' />")
  LoadBt('1')

  if ( taw !== null && taw !== undefined )
  {
   taw.checked=false
  }

 }  // --- Dlv()
}

function ChangeTime()
{
 //alert("ChangeTime.today="+ToDay())
 if ( !ToDay() ) return

 <m:if expr='$$NOCHNTM^W4PRM'>
  return
 </m:if>

 var datv=GetVl("DAT")
 var prm="w4lkadr.ChangeCity;"+datv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FILLTM^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("ChangeTime.a="+a)
 GetId("SHAATD").innerHTML=a
 var cityv=ClWeb(U2L(City()))

 var hr=document.getElementById("SHAAhrid")
 var mn=document.getElementById("SHAAmnid")

 if (hr !== null && hr !== undefined && mn !== null && mn !== undefined)
 {
   //alert("ChangeTime.CITY="+cityv)
   a=<m:serverExec expr='S CITY=$$INVH^%L1FRM($$CNWEB^%L1FRM(CITY)) W $$TM^W3TIME($H,CITY)' varName="CITY" varValue="cityv" />
   a=Trim(a)
   //alert("ChangeTime.a1="+a)
   var hrvl=+ParseTxt(a,":",1,1)
   var mnvl=+ParseTxt(a,":",2,2)
   var hrvlad=+ParseTxt(a,":",3,3)
   var mnvlad=+ParseTxt(a,":",4,4)

   var hrmin=0
   
   if ( hr.options[0] !== null && hr.options[0] !== undefined )
   {
    hrmin=hr.options[0].value
   }
   //alert("hrmin="+hrmin+"  hrvl="+hrvl)
   if ( hrvl > ( hrmin-1) || hrvl < 5 )
   {
    hr.value=hrvl
    mn.value=mnvl
   }
   else
   {
    hr.value=hrmin
    mn.value=0
   }

   if ( parseInt(hrvlad) >0 || parseInt(mnvlad) > 0 )
   {
     var hrad=GetId("ADSHAAhrid")
     var mnad=GetId("ADSHAAmnid")
     if ( hrad !== null && hrad !== undefined ) hrad.value=hrvlad
     if ( mnad !== null && mnad !== undefined ) mnad.value=mnvlad
   }
 } 

 //alert("End ChangeTime")
}

function ChangeTaw()
{
  var snifvl=GetVl("SNIF")

  var prm="w4lkadr.ChangeSnif;"+snifvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM_"!") W 1' varName='PRM' varValue='prm' />

  var snif=GetId("SNIF")
  var street=GetId("STREET")
  if ( snif !== null && snif !== undefined && street !==null && street !== undefined )
  {
    street.value=snifvl
  }
}

function clearMenu()
{
}

function ChangeFld()
{
  setCookie("CHANGEFLD"+GetJB(),'1',1)
} 

function KillChangeFld()
{
  setCookie("CHANGEFLD"+GetJB(),'',0)
} 

function FldWasChanged()
{
  var a=getCookie("CHANGEFLD"+GetJB())
  if ( a== null ) return false
  if ( a== undefined ) return false
  if ( a== '1' ) return true 
  return false 
} 
