<html>
<!-- -------------------- w4ordlist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:exec expr='D ^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function Choice(ord)
{
 var sso=getCookie("SSO"+GetJB())
 if ( sso !== null && sso !== undefined )
 {
   if ( sso=='1' ) return
 }

 <m:if expr='$G(%ARG("DOC"))="HZ"' > 
  GetId("order",parent).value=ord
 </m:if>

 <m:if expr='$G(%ARG("DOC"))="HZMH"' > 
  GetId("hzmh",parent).value=ord
 </m:if>

 Back()
}

var oldn=""

function ShowCustOrd(org,ord,doc)
{
 if ( typeof doc == "undefined" ) doc=""
 setCookie("SSO"+GetJB(),1,1)
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFHB-S",hrf)
 //alert("ShowCustOrd")
 var to="w4docvw.jsp?JB="+GetJB()+"&LKH="+org+"&NUMBER="+ord+doc+"&DOC=HBW&VIEWONLY=1&FIRST=1"
 //alert("ShowCustOrd.to="+to)
 self.location.replace(to)
}

function Back()
{
  setCookie("SSO"+GetJB(),"",0)
  parent.ifrHide('MUST','ifrord')
}

function OnLoad()
{
  setCookie("SSO"+GetJB(),"",0)
}
</script>
</head>

<body onLoad="OnLoad()" >
  <m:exec expr='D ^W4ORLS($G(%ARG("DOC")),$G(%ARG("ORG")),$G(%ARG("DAT")))' />
  <br />
 </div>

</m:session>
</body>
</html>




