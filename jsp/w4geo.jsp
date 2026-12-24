var oldinfo=null
var oldplgn=null
var oldplln=null
var arriwnd=new Array()

<m:exec expr="D FORMAT^%W1JS" />

function rad(x) {  
 return x * Math.PI / 180;
};

function getDistance(p1, p2) {
   var R = 6371302 ; // Earth s mean radius in meter
   var dLat = rad(p2.lat() - p1.lat());
   var dLong = rad(p2.lng() - p1.lng());

   var a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(rad(p1.lat())) * Math.cos(rad(p2.lat())) *
    Math.sin(dLong / 2) * Math.sin(dLong / 2);

   var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
   var d = R * c;
   return d; // returns the distance in meter
  }

 function FillDlvData(azor)
 {
   street0=GetVl("STREET")
   var cityv=ClrCity()
   var streetv=ClrStreet()
   var homev=ClrVl("HOME")
   var prm=cityv+":"+streetv+":"+homev
   prm="w4geo.FillDlvData;"+prm

   //alert("w4geo.FillDlvData.prm="+prm)

   prc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETMH^W3HZTFR(PRM) S:A?.P A="NOK" W A' varName="PRM" varValue="prm" />
   if (prc=="NOK") {prc="";}
   var prm="w4geo.FillDlvData1;"+azor
   //alert("w4geo.FillDlvData1.azor="+azor)
   var maprgn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MAPRGN^W4PLGN(PRM)' varName="PRM" varValue="prm" />
   maprgn=unescape(maprgn)  
   //alert("maprgn="+maprgn)
   prc=prc+" <span style='color:darkblue'>"+maprgn+"</span>"

   var tdmh=document.getElementById("mhmincnc")
   if (tdmh !==null && tdmh !== undefined)
   {
    tdmh.style.color="<m:out expr='$$FGODHD2^W3CSS' />"
    // ------- Insert details about delivery time, price min , dlv cnc
    if ( TakeAwayOrder() ) {tdmh.innerHTML="&nbsp;"}
    else { tdmh.innerHTML=prc;}
   }
   setCookie("ERRDET"+GetJB(),"",1)
 }

 function MinDms()
 {
  var mindms=<m:out expr='+$G(@$$^W4PRM@("OUTRNGDM"))' />

  return mindms
 }

 function DefDmsPlgn( resultsMap, city,street,home )
 {
   city=city.trim()
   street=street.trim()
   if ( street.indexOf(",")>-1 ) street=ParseTxt(street,",",1,1)

   home=home.trim()
   //alert("DefDmsPlgn.city="+city+"  street="+street+" home="+home )

   if ( city == "" ) return
   if ( street == "" ) return
   if ( home == "" ) return
    
   address= street + " " + home + " , " +city
   //alert("DefDmsPlgn. address="+address)
   var geocoder = new google.maps.Geocoder();

   geocoder.geocode({'address': address}, function(results, status) {
     //alert("DefDmsPlgn.Status="+status)
     if (status === 'OK') {
            var loc=results[0].geometry.location
            var prm=loc+""
            var aa=<m:serverExec expr='D PUT^%W1PRM("COORD",PRM) W 1' varName='PRM' varValue='prm' />
            //alert("DefDmsPlgn.loc="+loc) 
            DefGeoParameters(loc)
            return
          }  // ---------  OK
     else {
           if (status === 'ZERO-RESULTS') {
              MsgA("OUTOFRANGE!")
              setCookie("ERRDET"+GetJB(),"OUTOFRANGE",1)
              return
           } 
           else {
              MsgA("FINDERROR")
              setCookie("ERRDET"+GetJB(),"FINDERROR",1)
              return
           }  
          } // -------- NOK
   }); // -- geocoder
}

function PlgnContain(Dot) // --> azor ( polygon ) , mrkto
{
 //alert("PlgnContain.Dot="+Dot)
 var i
 var mapqn=MapQn()
 //alert("PlgnContain.mapqn="+mapqn)
 if ( isNaN(mapqn ) ) return 0
 if ( mapqn < 1 ) return 0

 var ok=false

 for ( i=1 ; i < (+ mapqn+1 ) ; i++ ) 
 {
  var plgnqn=PlgnQn(i) 
  if ( isNaN(plgnqn) ) continue 
  if ( +plgnqn < 1 ) continue 

  for ( ii=plgnqn ; ii >0 ;  ii--)
  {   
    prm="ContainPlgn;"+i+";"+ii
    //alert("Plgn.Contain.prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETAZ^W4PLGN(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a)
    //alert("PlgnContain.a="+a)
    if ( a == "NOK" ) continue

    if ( PolygonContainDot(Dot,a) )
    {
     //alert("i="+i+"   ii="+ii+"  found!" )
     var prm="w4geo.PlgnContain;"+i+";"+ii // -- Map number + Polygon number
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMAP,AZR S NMAP=$P(PRM,";"),AZR=$P(PRM,";",2) S A=$$SNIFIM^W3AZRIDK(NMAP,AZR) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
     a=Trim(a)
     //alert("SNIFIM.a="+a)
     if ( a == "<PUSTO>" ) continue

     if ( a.indexOf(",") < 0 ) { mrkto=a }

     if ( a.indexOf(",") > -1 )
     { 
       var k,k1,locmrk,mrk,mrkqn,mrklat,mrklng,prm
       var arrdist = new Array
       var mrkto=""
       k1=0
       var dist
       var maxdist=999999
       var len=LenDelim(a,",")   

       for ( k=1 ; k < len+1 ; k++ )
       {
         mrk=ParseTxt(a,",",k,k) 
         prm="w4geo.PlgnContain;"+mrk
         //alert("PlgnContain.DEFSNIF.prm="+prm) 
         locmrk=<m:serverExec expr='S PRM=+$$^W4PRMSRV(PRM) S A=$$COORD^W3R(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
         locmrk=Trim(locmrk)
         //alert("PlgnContain.locmrk="+locmrk)
         if ( locmrk == '<PUSTO>' || locmrk.indexOf(",")<0 ) continue ;
         mrklat=ParseTxt(locmrk,",",1,1)
         mrklng=ParseTxt(locmrk,",",2,2)
         var mrkloc=new google.maps.LatLng(mrklat,mrklng)
         dist=getDistance(Dot,mrkloc)
         //alert("PlgnContain.dist"+k+"="+dist)  
         if ( dist < maxdist ) { mrkto=mrk ; maxdist=dist }
       }
     }

     //alert("PlgnContain.mrkto="+mrkto)
     if ( mrkto == "" ) mrkto=0
     var prm="w4geo.PlgnContain;"+mrkto
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM) W 1' varName='PRM' varValue='prm' />
     if ( mrkto == 0 ) continue
     ok=true
     return i+";"+ii
    }
    //alert("PlgnContain.i="+i+"   ii="+ii+"  not found")
  } // ---- end for ii 
 } // ---- end for i

 //alert("ok="+ok) 
 if ( !ok ) 
 {
  var prm="w4geo.PlgnContain;0"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM) W 1' varName='PRM' varValue='prm' />
  return 0
 }
}


function DmsAzor(azor)
{
 var prm="w4geo.DmsAzor;"+azor
 //alert("DmsAzor.azor="+azor)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("AZRPLGN",PRM) N NMAP S NMAP=$P(PRM,";"),PRM=$P(PRM,";",2) W +$$DLVPAY^W3AZRIDK(NMAP,PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("DmsAzor.a="+a)
 return Fmt(a,2)
}

function MrkQn()
{
 var prm="w4geo.MrkQn"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMAP S NMAP=$$NMAP^W4PLGN W $$MRKQN^W4PLGN(NMAP)' varName='PRM' varValue='prm' />
}

function PolygonContainDot(Dot,a)
{ 
 
 var expr="plgn=new google.maps.Polygon({paths:"+a+"})"
 eval(expr) // --- coordinats of Polygon
 //alert("expr="+expr+"  plgn="+plgn+"  Dot="+Dot )

 return google.maps.geometry.poly.containsLocation(Dot,plgn)


 //alert("a="+a+"  Dot="+Dot)
 var dot=new Array(2)
 var x1=ParseTxt(Dot,",",1,1)
 x1=ParseTxt(x1,"(",2,2)
 x1=x1.trim()
 x1=Format(x1,5)
 var y1=ParseTxt(Dot,",",2,2)
 y1=ParseTxt(y1,")",1,1)
 y1=y1.trim()
 y1=Format(y1,5)

 dot[0]=x1
 dot[1]=y1 
 var qn=LenDelim(a,"}")

 var i,coupl
 var arr=new Array(80,80)
 var lat,lng
 var j=0
 
 for ( i=1 ; i<( qn+1 ) ; i++ ) 
 {
   coupl=ParseTxt(a,"}",i,i)
   lat=ParseTxt(coupl,"lat:",2,2)
   lat=ParseTxt(lat,",",1,1) 
   lat=lat.trim()
   lat=Format(lat,5)
   lng=ParseTxt(coupl,"lng:",2,2)
   lng=ParseTxt(lng,"}",1,1) 
   lng=lng.trim()
   lng=Format(lng,5)

   if ( lat !=="" && lng !=="" && +lng !==0 && +lat !==0 && !isNaN(lat) &&  !isNaN(lng) )
   {
    arr[j,0]=lat
    arr[j,1]=lng
    j=j+1 
   }
 }
 
 return PointInPolygon(dot , arr)
}

function PointInPolygon(point , vs) {
    // ray-casting algorithm based on
    // http://www.ecse.rpi.edu/Homepages/wrf/Research/Short_Notes/pnpoly.html
    //alert("point="+point+"  vs="+vs )
    
    //alert("point="+point+"  vs="+vs)
    var x = point[0], y = point[1];
    var inside = false;

    for (var i = 0, j = vs.length - 1; i < vs.length; j = i++) {
        var xi = vs[i,0], yi = vs[i,1];
        var xj = vs[j,0], yj = vs[j,1];
        if ( +xi==0 || +yi==0 || +xj==0 || +yj == 0 ) continue;
        //alert("i="+i+"  xi="+xi+"  yi="+yi+"  xj="+xj+" yj="+yj+" x="+x+"  y="+y)  

        var intersect = ((yi > y) != (yj > y))
            && (x < (xj - xi) * (y - yi) / (yj - yi) + xi);

        //alert("i="+i+"  intersect="+intersect)
        if (intersect) inside = !inside;
    }
    //alert("inside="+inside)
    return inside;
};

function DefGeoParameters(loc)
{
  var azor=PlgnContain(loc)
   //alert("DefDmsPlgn.azor="+azor)

   if ( +parseInt(azor) == 0 )
   { 
    <m:if expr='$$^W4ELPOS&(+$$MSDR^W4PRM=0)&$G(@$$^W4PRM("OUTRNGAR"))' >
      var cityv=ClrCity()
      var code='<m:out expr='$G(%ARG("LKH"))' />'
      var streetv=ClrStreet()
      var homev=ClrVl("HOME").trim()
      var sum=TotOrd()
      var prm=code+"^"+cityv+"^"+streetv+"^"+homev+"^"+sum+"^1"
      //alert("prm="+prm)
      var dms=<m:serverExec expr='W +$$^W4COMPDM(JB,"",$$GETP^%W1PRM("HZM"),PRM)' varName="PRM" varValue="prm" />
      //alert("Dms: dms="+dms)
      GetId("DMSH").value=Format(dms,2)
      ChangeTime()
      FillDlvData("0")
      return
    </m:if>

     MsgA("OUTOFRANGE!")
     dms=MinDms()
     GetId("DMSH").value=Format(dms,2)
     setCookie("ERRDET"+GetJB(),"OUTOFRANGE",1)
     return
   }

   var cityv=ClrCity()
   var streetv=ClrStreet()
   var homev=ClrVl("HOME")

   var prm="w4geo.DefDmsPlgn;"+cityv+"^"+streetv+"^"+homev+"^"+azor
   //alert("prm="+prm+" azor="+azor)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETAZ^W3AZR(PRM)' varName='PRM' varValue='prm' />

   var dms=DmsAzor(azor)
   //alert("DefDmsPlgn.dms="+dms)

   GetId("DMSH").value=dms //+"!" // 18/11/17 -- LEV COMMENT

   FillDlvData(azor)
   return
 }







