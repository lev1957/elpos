var oldinfo=null
var oldplgn=null
var oldplln=null
var arriwnd=new Array()
var arrplgn=new Array()
var arrplln=new Array()

<%@ include file="w4mapcr.jsp" %>

function MarkersNumber()
{
 var NMap=NomMap()
 var prm="w4map.MarkersNumber;"+NMap
 var qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$MRKQN^W4PLGN(PRM)' varName='PRM' varValue='prm' />
 return qn
}

function MapMrkLst()
{
 var NMap=NomMap()
 var prm="w4map.MarkersNumber;"+NMap
 var qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MRKLST^W4PLGN(PRM)' varName='PRM' varValue='prm' />
 qn=Trim(qn)
 return qn
}

function MarkerCrd(mrk)
{
 if ( typeof mrk == 'undefined' ) mrk="" 
 if ( isNaN(mrk) ) return ""
 if ( mrk == "" ) return ""

 var prm="w4map.MarkerCrd;"+mrk
 var coord=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$COORD^W3R(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 coord=Trim(coord)
 coord=coord.replace(/\;/g,",")
 return coord
}

function MarkerInfo(mrk)
{
 if ( typeof mrk == 'undefined' ) mrk="" 
 if ( isNaN(mrk) ) return ""
 if ( mrk == "" ) return ""

 var prm="w4map.MarkerInfo;"+mrk
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$H2U^%L1FRM($$MSDN^W3R(PRM)))' varName='PRM' varValue='prm' />
 //alert("MARKERINFO:i="+i+"  a="+a)
 a=Trim(a)
 if ( a == '<PUSTO>' ) a=""
 return unescape(a)
}

function ShowMarkers(map)
{
  var im,imqn,crd,crd1,crd2,latlng,marker,info,infowindow

  var mrklst=MapMrkLst()
  var imqn=LenDelim(mrklst,",")
  //alert("mrklst="+mrklst+"  imqn="+imqn)
  var mrk
  for ( im=1 ; im < +imqn+1 ; im++ ) 
  {
   mrk=ParseTxt(mrklst,",",im,im)
   if ( mrk == "" ) return
   crd=MarkerCrd(mrk)
   crd1=+ParseTxt(crd,",",1,1)
   crd2=+ParseTxt(crd,",",2,2)
   //alert("im="+im+"  crd="+crd+" crd1="+crd1+"  crd2="+crd2) 
   latlng=new google.maps.LatLng(crd1,crd2)
   marker = new google.maps.Marker( {position:latlng} );
   marker.setMap(map);
   arrm[i]=marker
   info=MarkerInfo(mrk)
   //alert("info="+info)
   infowindow = new google.maps.InfoWindow({
    content: info
   });

   infowindow.open(map,marker);
   arrim[i]=infowindow
  }

}

function PaintPolygon(a,map,SColor,SOpc,SWeight,FColor,FOpc)
{
  if ( typeof SColor == 'undefined' ) SColor='#ff0000'
  if ( typeof SOpc == 'undefined' ) SOpc=0.8
  if ( typeof SWeight == 'undefined' ) SWeight=2
  if ( typeof FColor == 'undefined' ) FColor='#ff0000'
  if ( typeof FOpc == 'undefined' ) FOpc=0.15

  var plgn=eval(a)

  var newplgn = new google.maps.Polygon({
     paths: plgn,
     strokeColor: SColor,
     strokeOpacity: SOpc,
     strokeWeight: SWeight,
     fillColor: FColor,
     fillOpacity: FOpc
   });

  newplgn.setMap(map)
  oldplgn=newplgn
}

function PaintPolyline(a,map,SColor,SOpc,SWeight)
{
 if ( typeof SColor == 'undefined' ) SColor='#ff0000'
 if ( typeof SOpc == 'undefined' ) SOpc=0.8
 if ( typeof SWeight == 'undefined' ) SWeight=2

 //alert("PaintPolyline.a="+a)

 var plln=eval(a)

 var newplln = new google.maps.Polyline({
   path: plln,
   geodesic:true,
   strokeColor: SColor,
   strokeOpacity: SOpc,
   strokeWeight: SWeight,
 });

 newplln.setMap(map)
 if ( SColor == "#ff0000" ) oldplln=newplln
}


function PaintInfoWindow(map)
{
  CloseInfoWindow('ALL')
  //alert("PAINTiNFOwINDOW")
  var prm
  var infowindow2 
  var i=0
  var next=-1

  while ( next !=="" )
  {
    prm="w4infownd;"+i
    next=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$NEXT^W4PLGN(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    //alert("next="+next)
    if ( next == "<PUSTO>" ) { next="" ; break }
    if ( next == "NOK" ) continue
    i=i+1
    infowindow2 = new google.maps.InfoWindow({
      content: "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+i
    });

    eval("infowindow2.setPosition("+next+")")
    infowindow2.open(map)
    arriwnd[i-1]=infowindow2
    google.maps.event.addListener(infowindow2, "closeclick", function(event) {
      var niw=this.getContent()
      DelPointPlgn(map,niw,this)
    } )

  }
}

function CloseInfoWindow(pr)
{
 var i
 if ( typeof pr == 'undefined' ) pr = 'ALL'
 
 if ( pr == 'ALL' )
 {
  var ln=arriwnd.length
  //alert("ln="+ln)
  for ( i=0 ; i< ln ; i++ )
  {
   //alert("i="+i)
   arriwnd[i].close()
   arriwnd[i].setMap(null)
  }
  return
 } 

 if ( isNaN(pr) ) return

 pr=+pr-1

 if ( arriwnd[pr] !== null && arriwnd[pr] !== undefined )
 {
   arriwnd[pr].setMap(null)
 }
}

function InitPlgn(New)
{
  var NMap=NomMap()
  if ( typeof New == 'undefined' ) New=0
  var prm="w4map.InitPlgn;"+NMap+";"+New
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMAP S NMAP=$P(PRM,";") S PRM=$P(PRM,";",2) D INITPLGN^W4PLGN(NMAP,PRM) W 1' varName='PRM' varValue='prm' />
}

function DelPointPlgn(map,npoint,el)
{
  if ( oldplln !== null )
  {
   oldplln.setMap(null);
  }

  var prm="w4crpolygon;"+npoint
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELPOINT^W4PLGN(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("DelPointPlgn. a="+a)
  if ( a !== "NOK" )
  {
   PaintPolyline(a,map)
   PaintInfoWindow(map)
  }
}


function ClearHrefPlgn()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&FUNC")
 hrf=HrefWithoutPrmS(hrf,"&FUNC1")
 hrf=HrefWithoutPrmS(hrf,"&NP")
 hrf=HrefWithoutPrmS(hrf,"&CURRENT")
 hrf=HrefWithoutPrmS(hrf,"&FIRST")
 return hrf
}

function BgRed()
{
 GetId("tdsel").style.backgroundColor="red"
}

function Edit()
{
  setCookie("MAPFUNC"+GetJB(),"EDIT",1)
  BgRed()
  GetId("selplgn").style.visibility="visible"
}

function ChangePolygon()
{
 var func=getCookie("MAPFUNC"+GetJB())
 if ( func == null || func == undefined ) return 
 var np=GetVl("selplgn")
 if ( isNaN(np) ) return
 if ( +np < 1 ) return

 //alert("ChangePolygon.np="+np+" func="+func)

 if ( func == "EDIT" ) 
 {
  setCookie("MAPFUNC"+GetJB(),"",0)
  AddPointPlgn(np)
  return
 }

 if ( func == "DEL" ) 
 {
  ReView("&CURRENT="+np+"&FUNC1=DEL")
  return
 }
}

function AddPointPlgn(np)
{
 if ( typeof np == 'undefined' ) np=NpPlgn()

 var hrf=ClearHrefPlgn()
 hrf=hrf+"&FUNC=ADD&NP="+np

 self.location.replace(hrf)
}


function CreateNewPlgn()
{
 InitPlgn('1')
 var hrf=ClearHrefPlgn()
 hrf=hrf+"&FUNC=CREATE" 
 self.location.replace(hrf)
} 

function ShowPlgn(np)
{
 if ( typeof np == 'undefined' ) np=0
 
 var hrf=ClearHrefPlgn()
 //alert("hrf="+hrf)

 hrf=hrf+"&FUNC=SHOW&NP="+np

 self.location.replace(hrf)
}

function Del()
{
  setCookie("MAPFUNC"+GetJB(),"DEL",1)
  BgRed()
  GetId("selplgn").style.visibility="visible"
}

function DelPlgn(np)
{
 var prm="w4crpolygon.DelPlgn;"+np
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$KILL^W4PLGN($$NMAP^W4PLGN,PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 

 ReView()
}

function SavePlgn()
{
 var np=NpPlgn()
 //alert("SavePlgn.np="+np)
 var prm="Saveplgn;"+np
 var VL=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$NM^W3AZRIDK($$NMAP^W4PLGN,PRM) S:A="" A="<PUSTO>" W $$CLWEB^%L1FRM(A)' varName='PRM' varValue='prm' />
 VL=Trim(VL)
 if ( VL == "<PUSTO>" ) VL=""
 VL=unescape(VL)
 VL=Txt4Inp(VL)
 var Name=prompt(Txt4Msg("DISTRICTNAME"),VL) 
 Name=ClrRkv(Name)
 var prm="w4crpolygon.SavePlgn;"+np+";"+Name
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVEPLGN^W4PLGN(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 if ( a !== '1' )
 {
   MsgA(a)
   return
 }
 ReView()
}

function ReView(dop)
{
 if ( typeof dop == 'undefined' ) dop=""

 hrf=ClearHrefPlgn()
 hrf=hrf+"&FUNC=SHOW"+dop

 self.location.replace(hrf)
}

function NpPlgn()
{
 cur='<m:out expr='$S($G(%ARG("CURRENT")):+%ARG("CURRENT"),$G(%ARG("NP")):+%ARG("NP"),1:0)' />'
 var prm="w4map.NpPlgn;"+cur
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$NPLGN^W4PLGN(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function CurPlgn()
{
 return NpPlgn()
}

function Paint(a,map,pr, nom, cur)
{
  //alert("Paint.a="+a+" map="+map+" pr="+pr+" nom="+nom+" cur="+cur)

  if ( +nom == +cur )
  {
    SC="#FF0000"
    SO=0.8
       SW=2
       FC="#FF0000"
       FO=0.25
  }
     
  if ( +nom !== +cur )
  {
    SC="#0000FF"
    SO=0.8
    SW=2
    FC="#0000FF"
    FO=0.25
  }

  if ( pr !== 'L' )
  {
   //alert("PaintPolygon.a="+a+" pr="+pr )
   PaintPolygon(a,map,SC,SO,SW,FC,FO)
   arrplgn[nom]=oldplgn

   if ( pr == 'N' )
   {
    
     var infwin = new google.maps.InfoWindow;
     var pos=ParseTxt(a,"}",1,1)
     pos=ParseTxt(pos,"{",2,2)
     //alert("infwin.a="+a+" nom="+nom+" pos="+pos)

     infwin.setContent(nom+"")
     eval("infwin.setPosition({"+pos+"})")
     infwin.open(map)
   }
  }
  else
  {
   
   PaintPolyline(a,map,SC,SO,SW)
   arrplln[nom]=oldplln
  }

}

function ShowPolygons(map,np,pr)
{
  if ( typeof np =='undefined') np='ALL'
  if ( typeof pr =='undefined') pr=''

  var i,arrlen
  arrlen=arrplgn.length
  //alert ( "arrlen="+arrlen)
  if ( arrlen > 0 )
  { 
   for ( i=1 ; i < ( arrlen + 1) ; i++ ) 
   {
     if ( arrplgn[i] !== null && arrplgn[i] !== undefined )
     {
      arrplgn[i].setMap(null)
     }
   } 
  }
  var cur=CurPlgn()

  //alert("ShowPolygons.np="+np+"  pr="+pr+" cur="+cur )

  if ( np == 'ALL' || np== 'NOCUR' )
  { 
    var plqn=PlgnQn()
    //alert("ShowPolygons.plqn="+plqn)

    for ( ip=1 ; ip < +plqn+1 ; ip++ )
    {
     //alert("ip="+ip)
     if ( np.indexOf('NOCUR') > -1 && ip==cur ) continue ;
     var prm="w4crplgn.GetPlgn;"+ip
     if ( pr =='L' ) prm=prm+";CLOSE"
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N DOP S DOP=$P(PRM,";",2),PRM=$P(PRM,";") K @$$GLTMP^W4PLGN W $$GET^W4PLGN($$GLPLGNBG^W4PLGN($$NMAP^W4PLGN)_PRM_")",DOP)' varName='PRM' varValue='prm' />
     a=Trim(a)
     if ( a == "NOK" ) continue 
     //alert("a1="+a+"  map="+map+"  pr="+pr+"  ip="+ip+"  cur="+cur)
     Paint(a,map,pr, ip , cur )
    } 
    return
  }

  if ( +np > 0 )
  {
   var prm="w4crplgn.GetPlgn;"+np
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$GLTMP^W4PLGN W $$GET^W4PLGN($$GLPLGNBG^W4PLGN($$NMAP^W4PLGN)_PRM_")")' varName='PRM' varValue='prm' />
   //alert("a2="+a)
   a=Trim(a)
  }

  if ( np == 0 )
  {
   var prm="w4crplgn.GetPlgn;0"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GET^W4PLGN($$GLTMP^W4PLGN)' varName='PRM' varValue='prm' />
   //alert("a3="+a)
   a=Trim(a)
  }
  if ( a !== "NOK" )
  {
   Paint(a,map,pr, np , cur )
  }
  return
}






