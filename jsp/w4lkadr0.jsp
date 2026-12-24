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

    var vl=ParseTxt(GetVl("STREET"),",",2,2)
    //alert("City="+vl)
    return vl.trim()
  </m:if>
  }

  return GetVl("CITY").trim()
}

function ClrCity()
{
  return ClrRkv(City())
}

function Street()
{
  var hrf=self.location.href
  if ( hrf.indexOf('w3orddet.jsp') >-1 ) 
  {
  <m:if expr='$$POLYGON^W4PRM' >
    var vl=ParseTxt(GetVl("STREET"),",",1,1)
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
 //alert("ir="+ir)
 if (ir==0) { noIfrHide=1;return;} 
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
 <m:if expr='$$^W4TABLET' >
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

 <m:if expr='+$$SMALL^W4SMALL'>
  fr.style.left="30px"
  fr.style.width="500px"
  fr.style.height="380px"
  fr.style.top="200px"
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
   //alert("w4lkadr.TakeAway.city.value="+cityv)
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

   var sn,nomsn,nmsn
   for (i=1;i<=LenDlm(SEL,"~");i++)
    {
      sn=ParseTxt(SEL,"~",i,i)
      nomsn=ParseTxt(sn,"^",1,1)
      nmsn=ParseTxt(sn,"^",2,2)
      sel=sel+"<option value='"+nomsn+"'"
      if (+nomsn == +streetvl)
        { sel=sel+" selected='selected'" }
      sel=sel+">"+nmsn+"</option>";
    }

   var ID='STREET'

   sel="<select id='"+ID+"' name='"+ID+"' onChange='ChangeTaw()'>"+sel+"</select>"

   //alert("sel="+sel)

   GetId("hdstreet").innerHTML='<m:out expr='$$^%W1DICT("FROMSNIF")' />'

   street.innerHTML=sel

   var cityel=GetId("CITY")

   if ( cityel !== null && cityel!==undefined )
   {
    <m:if expr='$$CITIESTABLE^W3ORDDET&(+$$CITYINPUT^W4PRM=0)'>
     document.getElementById("CITY").selectedIndex=1
    </m:if>
    <m:if expr='+$$CITIESTABLE^W3ORDDET=0!$$CITYINPUT^W4PRM'>
     GetId("CITY").value="TAKEAWAY"
    </m:if>

    document.getElementById("CITY").readOnly=true
   } 

   document.getElementById("HOME").value=""
   document.getElementById("HOME").readOnly=true
   document.getElementById("FLAT").value=""
   document.getElementById("FLAT").readOnly=true
   document.getElementById("FLOOR").value=""
   document.getElementById("FLOOR").readOnly=true
   document.getElementById("ENTRANCE").value=""
   document.getElementById("ENTRANCE").readOnly=true
   //document.getElementById("STREET").readOnly=true

   UpdDmsh(0)

}


function ChangeCity()
{
 ChangeFld()

 //alert("ChangeCity")
 cityv=ClWeb(City())
 //alert("city.value="+cityv)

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
   
   var strin=""
   strin=strin+'<input type="text" maxlength="40" style="width:70%"'
   strin=strin+' dir="<m:out expr='$$^%W1DIR' />" name="STREET" id="STREET"'
   strin=strin+' onKeyPress="OnKeyPress(event)" '

   <m:if expr='+$$GET^%W1PRM("W4LKH")=0&$$GET^%W1PRM("CODE")' >
    strin=strin+' onChange="CallTfr(\'<m:out expr='$$GET^%W1PRM("CODE")' />\')"'
   </m:if>

   strin=strin+' tabindex="<m:out expr='$$TABIND^W3ORDDET("STREET")' />"'

   strin=strin+' value="<m:out expr='$$RPL^%L1FRM($$RKV^W3ORDHD("STREET"),$C(39),$C(92,39))' />"'
   strin=strin+' onChange="ChangeStreet()" '
   strin=strin+' onFocus="noIfrHide=1" onKeyUp="FindStreet(this)" />'
  
   <m:if expr='$$POLYGON^W4PRM'>
    strin=strin+'<m:out expr='$$CHKTAW^W3ORDDET(0)' />'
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
 //alert("ChangeTime")
 var datv=GetVl("DAT")
 var prm="w4lkadr.ChangeCity;"+datv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FILLTM^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("ChangeTime.a="+a)
 GetId("SHAATD").innerHTML=a
 var cityv=ClWeb(City())

 var hr=document.getElementById("SHAAhrid")
 var mn=document.getElementById("SHAAmnid")

 if (hr !== null && hr !== undefined && mn !== null && mn !== undefined)
 {
   a=<m:serverExec expr='W $$TM^W3TIME($H,CITY)' varName="CITY" varValue="cityv" />
   a=Trim(a)
   //alert("ChangeTime.a1="+a)
   var hrvl=+ParseTxt(a,":",1,1)
   var mnvl=+ParseTxt(a,":",2,2)
   var hrmin=0
   
   if ( hr.options[0] !== null && hr.options[0] !== undefined )
   {
    hrmin=hr.options[0].value
   }
    //alert("hrmin="+hrmin)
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
