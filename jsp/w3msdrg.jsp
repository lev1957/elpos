
<html>
<!-- ------------------ w3msdrg.jsp ------------------- -->

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<%@ include file="w800.jsp" %>

<head>
<title>Registry</title>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3MSDRG")' />
</m:if>

<m:exec expr='D ^W3CSS D COUNTRY^W3MSDRG D PUT^%W1PRM("LNG",%W1LNG)' />

<style>
<m:if expr='+$G(%ARG("PR800"))=0' >
td { padding:0.2cm }
</m:if>
<m:if expr='+$G(%ARG("PR800"))' >
td { padding:0.1cm }
</m:if>
</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;
<%@ include file="w1proc.jsp" %>

<m:exec expr="D ^W3VLDRGM" />
<m:exec expr="D ^W3VLDMSD" />
<m:exec expr="D READONLY^%W1JS" />

function GetCode()
{
  return document.getElementById("CODE")
}

function GetCodeVl()
{
  var code=GetCode()
  if (code===undefined || code=== null) return ""
  return code.value
}

function TestCode()
{
 noIfrHide=0
 if (GetCodeVl()==="")  {GetCode().focus() }
}

function CodeFocus()
{
  //alert("CodeFocus")
  var code=GetCode()
  if ( code == null || code == undefined ) return
  var name=document.getElementById("NAME")
  var psw=document.getElementById("PSW")
  //if (!CheckCode(code)) return;
  
  if (code.value.length>0)
   {name.focus();return;}
  else
   {code.focus();return;}

}

function TestName(el)
{
 var nm=U2L(el.value)
 var prm="<m:out expr='$G(%ARG("MSDR"))' />;"+GetCodeVl()+";"+nm
 var a=<m:serverExec expr='W $$TESTNAME^W3MSDRG(PRM)' varName='PRM' varValue='prm' />
 if (a > 0) { MsgA("NAMEEXIST",a); el.focus(); return false; }
 return true
}

function KeyPress(el,e,msdr)
{
 if (e.keyCode===13) { FindRest(el.id,msdr) ; return ;}
 if (e.which===13) { FindRest(el.id,msdr) ; return ;}
}

function ViewData(Code)
{
 //alert("ViewData")
 self.location.replace(BasicTo()+"&CODE="+Code)
}

function CheckCode(CodeEl)
{
 var Code=CodeEl.value+""
 //alert("Code="+Code+" arg=<m:out expr='$G(%ARG("CODE"))'/>" )
 Code=Code+"";
 if (Code=="") {return false};

 var prm="<m:out expr='$G(%ARG("MSDR"))' />;"+Code
 //alert("prm="+prm)
 var a=<m:serverExec expr='N A S A=$$STAT^W3MSDR(+$P(PRM,";"),+$P(PRM,";",2)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert(a)
 if (a=='2') { MsgA("NOPERMISSION");ReLoad();return false;}

 if ( a>0 && Code =='<m:out expr='$G(%ARG("CODE"))' />') return true; 
 ;
 if ( Code =='<m:out expr='$P($G(%ARG("CODE")),"!")' />') return true ; // new -> fill
 ;
  a=<m:serverExec expr='W $$D^W3R(CODE)' varName='CODE' varValue='Code' />
 //alert("a="+a)

 ViewData(Code)

 return true;
}

function BasicTo()
{
 var to="w3msdrg.jsp?JB=<m:out expr='$G(JB)' />&PR800=<m:out expr='$G(%ARG("PR800"))' />&NET=<m:out expr='$G(%ARG("NET"))' />"
 <m:if expr='$L($G(%ARG("MSDR")))' >
  to=to+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 </m:if>
 <m:if expr='$L($G(%ARG("MSDR")))=0&$L($G(%ARG("COUNTRY")))' >
  to=to+"&COUNTRY=<m:out expr='$G(%ARG("COUNTRY"))' />"
 </m:if>
 return to 
}

function ChangeAddress()
{
}

function ReLoad()
{
 <m:if expr='$$CALLCENTER^W4PRM' >
  //alert("Reload")
  self.location.replace(BasicTo())
  return
 </m:if>

 var phd=parent.hd
 if ( phd !== null && phd !== undefined )
 {
  phd.location.replace("w3bohdr.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />")
 }

 //alert("Reload1")
 self.location.replace(BasicTo())
}

function Back()
{
 //ReLoad()

 <m:if expr='$$DLVWEB^W4DLVCSR!$$ONLINE^W4DLVCSR'>
  var to="w3stam.jsp?JB="+GetJB()
  self.location.replace(to)
  return
 </m:if>

 BackHref("HRFB")
}

function Back2Psw(msd)
 {
  self.close()
  return;
 }

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function SetCity(elv)
{
 var prm='w3orddet.SetCity;'+ClrRkv(elv)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3HZMST(JB,"CITY",$$INVH^%L1FRM($$CNWEB^%L1FRM(PRM))) W 1' varName='PRM' varValue='prm' />
}

function FindStreet(el)
{
 if (el===null) return;
 if (el===undefined) return;
 cityv=GetVl("CITY")
 if (cityv.length<2) return;
 noIfrHide=0;
 var elv=el.value
 var fr=GetId("ifr")
 if (fr ===null || fr === undefined) return;
 fr.src="w3street.jsp?JB=<m:out expr='$G(JB)' />&CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(290)' />px"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 fr.style.height="<m:out expr='$$^W4KF(520)' />px"
 fr.style.top="<m:out expr='$$^W4KF(180)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function FindRest(elid,main)
{
 var elv=GetVl(elid)
 if ( !isNaN(elv) && elv !=="" )
 {
   CheckCode(GetId(elid))
   return
 }

 var fr=GetId("ifr")
 if (fr ===null || fr === undefined) return;
 var find=U2L(elv)
 fr.src="w3rest.jsp?JB=<m:out expr='$G(JB)' />&MSDR="+U2L(main)+"&FIND="+find
 //alert("src="+fr.src)
 fr.style.left="580px"
 fr.style.width="360px"
 fr.style.height="620px"
 fr.style.top="120px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function CopyND()
{
 var ndfrom,ndto
 for (var i=1; i< 8; i++ )
 {
  ndfrom=GetId("fromnd"+i)
  if (ndfrom !== undefined && ndfrom !== null )
    if (ndfrom.checked)
     {
      for ( var j=1; j<8 ;j++ )
        {
          ndto=GetId("tond"+j)
          if (ndto !== undefined && ndto !== null )
            if (ndto.checked)
             {
               ndf=GetId("DAY"+j+"Fhr")
               if (ndf !== undefined && ndf !== null )
                 {
                   ndf.value=GetVl("DAY"+i+"Fhr")
                 }
               ndu=GetId("DAY"+j+"Uhr")
               if (ndu !== undefined && ndu !== null )
                 {
                   ndu.value=GetVl("DAY"+i+"Uhr")
                 }
             }
            
        }
     }  
 }
} 

function Vl(idname,lng)
{
  var vl=GetVl(idname)
  if (lng ==="H") return Clvl(U2L(vl)) ;
  return Clvl(vl) ;
} 

function Submit(prcity,msd)
{
 //alert("Submit")
 if (!TestName(GetId("NAME"))) { return; }

 var code=GetCodeVl()
 var psw=GetId("PSW")
 var pswv1=GetVl("PSW1")
 var pswv=GetVl("PSW")
  
 if ( psw !== null && psw !== undefined )
 { 
  if (pswv.length<4) { MsgA("PSWMIN",4);psw.focus();psw.select();return; }
  if (pswv !==pswv1)
   { MsgA("PSWINVALID"); psw.focus();psw.select(); return; } 
 }
 
 if (ValidateRG()==false) return;

 <m:if expr='$$TELEPHONE^W4PRM'>
 if ( +GetVl("MAP") < 1 )
 { 
   var yes=confirm (Txt4Msg("DONTFORGOTFILLMAP"))
   if ( !yes ) { GetId("MAP").focus(); return }
 }
 </m:if>

 prm=Clvl(GetCodeVl());
 <m:if expr='$G(%ARG("MSDR"))' >
 prm=prm+";<m:out expr='%ARG("MSDR")' />"
 </m:if>
 prm=prm+"~"+Vl("PSW","H")
 prm=prm+"~"+Vl("NAME","H")
 prm=prm+"~"+Vl("ENGLISHNAME")
 prm=prm+"~"+Vl("NMB")
 prm=prm+"~"+Vl("PELE")
 prm=prm+"~"+Vl("EMAIL")
 prm=prm+"~"+Vl("FAX")
 prm=prm+"~"+Vl("SITE")
 prm=prm+"~"+Vl("MAP")
 prm=prm+"~"+Vl("COORD")
 prm=prm+"~"+Vl("CITY","H")
 prm=prm+"~"+Vl("STREET","H")
 prm=prm+"~"+Vl("HOME")
 prm=prm+"~"+Vl("KASHER","H")
 prm=prm+"~"+Vl("PRICE")
 prm=prm+"~"+Vl("MHMIN","H")
 prm=prm+"~"+Vl("GOOGLE")
 prm=prm+"~"+Vl("FAXALW")
 prm=prm+"~"+Vl("HACHANA")
 prm=prm+"~"+Vl("ZIC")
 prm=prm+"~"+Vl("FAXCOPY")
 prm=prm+"~"+Vl("AMALA")
 prm=prm+"~"+Vl("AMALACA")
 prm=prm+"~"+Vl("FAXKIND")
 prm=prm+"~"+Vl("MAKOR")
 prm=prm+"~"+Vl("CODUSA")
 //alert("prm="+prm)
 var a=<m:serverExec expr="D ^W3MSDSET(PRM) W 1" varName="PRM" varValue="prm" />;

 var i,j
 prm=GetCodeVl()+""
 for (i=1;i<8;i++)
 {
  prm=prm+"~"+Vl("DAY"+i+"Fhr")+":00" //+Vl("DAY"+i+"Fmn");
  prm=prm+"-"+Vl("DAY"+i+"Uhr")+":00" //+Vl("DAY"+i+"Umn")
 }
 a=<m:serverExec expr="W $$TVDAY^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;


 prm=GetCodeVl()+""
 
 var TblKitch=GetId("TblKitch")

 if ( TblKitch !== null && TblKitch !== undefined )
 {
  for (i=0; i<TblKitch.rows.length ; i++ )
  {
   chk=document.getElementById("CHKITCH"+(i+1))
   if (chk.checked)
   { 
    txt=document.getElementById("TXKITCH"+(i+1)).innerHTML
    prm=prm+";"+U2L(txt)
   }
  }
  a=<m:serverExec expr="W $$TVKK^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;
 }

 //alert("kk: prm="+prm+"  a="+a)

 prm=GetCodeVl()
 var TblCond=GetId("TblCond")
 if ( TblCond !==null && TblCond !== undefined )
 { 
  for (i=0; i<TblCond.rows.length ; i++ )
  {
   chk=GetId("CHCOND"+i)
   if (chk.checked)
   { 
    txt=GetId("TXCOND"+i).innerHTML
    prm=prm+";"+U2L(txt)
   }
  }
  a=<m:serverExec expr="W $$TVCOND^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;
  //alert("cond: prm="+prm+"  a="+a)
 }

 prm=GetCodeVl()
 prm=prm+";"+U2L(GetVl("descrid"))
 //alert("descr: prm="+prm)
 a=<m:serverExec expr="W $$DESCR^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;
 
 prm=GetCodeVl()
 prm=prm+";"+U2L(GetVl("msgid"))
 //alert("Msg: prm="+prm)
 a=<m:serverExec expr="W $$MSG^W3MSDSET(PRM)" varName="PRM" varValue="prm" />;
 
 //ReLoad()
 //alert(self.location.href)


 <m:if expr='$G(%ARG("NET"))'>
  //var to="w3stam.jsp?JB="+GetJB()
  var to=self.location.href
  to=HrefWithoutPrmS(to,"&CODE")
  self.location.replace(to)
  return
 </m:if>


 <m:if expr='$G(%ARG("BACK"))'>
  Back()
  return
 </m:if>

 if (prcity == '0' ) { ReLoad() }
 if (prcity == '1') 
  { self.location.replace("w3ctr.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetCodeVl()) }

}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}

</script>
</head>

<body class="bodynext" onLoad="CodeFocus()" >
<div id="map" height="10px" width="10px">
</div>

<m:exec expr='D ^W3MSDRG("IN",$G(CODE))' />

<m:if expr='$$POLYGON^W3MSDRG' >
<script>
 function initMap()
 {
   var map = new google.maps.Map(document.getElementById('map'), {
    zoom: 15,
    center: {lat: 32.0853 , lng: 34.7812 }
   });
   
   var geocoder = new google.maps.Geocoder();
   var street=GetId("STREET")
   //alert("street="+street)

   document.getElementById('STREET').addEventListener('change', function() {
     geocodeAddress(geocoder, map);
   });
   document.getElementById('HOME').addEventListener('change', function() {
     geocodeAddress(geocoder, map);
   });
   
 }


 function geocodeAddress(geocoder, resultsMap)
 {
   var address = GetVl("STREET")+" "+GetVl("HOME")+" "+GetVl("CITY")
   //alert("address="+address)

   geocoder.geocode({'address': address}, function(results, status) {
          //alert("status="+status)
      if (status === 'OK') {
        var loc=results[0].geometry.location
        GetId("COORD").value=loc.lat()+","+loc.lng()
      }
   });
 }
</script>

<script async defer
  src="<m:out expr='$$^W4GGLKEY' />"
>
</script>
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>



