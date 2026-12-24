<html>
<!-- --------------------- W4MGRCHC.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<style>
 table.mgrchc td { 
                   padding:30px;
                   <m:out expr='$$FONTFM^W3CSS'/>;
                   background-color:#eaeaea; // #ffc99e;
                   font-size:<m:out expr='$$^W3FSZ(16)' />
                  }
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Rest()
{
   var hrf=HrefWithoutFirst(self)
   PutHrf("HREFSH",hrf)
   self.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$G(@$$^W4PRM@("PSW"))' />&NEW=1")
}

function Dlv()
{
   var hrf=HrefWithoutFirst(self)
   PutHrf("HREFDLV-S",hrf)
   self.location.replace(DlvOrdSite()+"&ORDKIND=ALL&SGYOM=1")
}

function CloseDay()
{
 var hrfm=self.location.href 
 PutHrf("HRFM-S",hrfm)
 self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1")
}

function CloseCourier()
{
  var hrfback=HrefWithoutFirst(self)
  PutHrf("HRFM-S",hrfback)
  self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1&DLV=1")
}

function Send2Shva()
{
 var hrfback=HrefWithoutFirst(self)
 PutHrf("HRFS-S",hrfback)
 self.location.replace("w4crtrn.jsp?JB="+GetJB()+"&FIRST=1")
}

function Misc()
{
  PutHrf("HRFBACK-S",HrefWithoutFirst(self))
  self.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1&SGYOM=1")
}

function FindOrder()
{
 var back=HrefWithoutFirst(self)
 PutHrf("HREFLS-S",back)
 parent.location.replace("w4fnddlv.jsp?JB="+GetJB()+"&FIRST=1")
}

function Back()
{
 if ( BackHref("HREFMGC") ) return;
 var to=GoHome4()
 self.location.replace(to)
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" style="background-color:#eaeaea" >
<m:exec expr='D ^W4MGRCHC' />
</m:session>
</body>
</html>
























































































