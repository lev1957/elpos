<html>
<!-- -------------------- w5open.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='K JB,%ARG("JB")' />
<m:setSessionId expr='$$^%W1SsID("W5MSD")' />

<m:exec expr='D INIT^W5MSD,^W3CSS' />

<style>
 body {
      <m:out expr='$$BGBDSMALL^W3CSM' />;
      }

<m:if expr='$$^W4SIMUL' >
table#tbopn {
              background-image:url("w3restbg3.jpg")
            }
</m:if>

td { text-align: center ;
     color:black;
     font-weight:bold;
     padding:5px;
     padding-right:15px;
     padding-left:15px;
     font-size:<m:out expr='$$^W3FSZ(14)' />;
   }

td#congr {
          color:#d90300;
          font-size:<m:out expr='$$^W3FSZ(18)' />
         }

td#site { 
        }

span#dlv {
          color:blue;
          font-size:<m:out expr='$$^W3FSZ(14)' />
        }

span#spec {
        }

td#tomobile {  
            } 

td#lev {
       }

td#rests {
     color:green;
     font-size:<m:out expr='$$^W3FSZ(14)' />;
         }

</style>

<script>
<%@ include file="w1procg.jsp" %>

function ToRests()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&OPEN")

 PutHrf("HRFOP",hrf)

 var to="w5msd.jsp?MSDR=<m:out expr='$G(%ARG("MSDR"))' />&SIMUL=<m:out expr='$G(%ARG("SIMUL"))' />&MSD=<m:out expr='$G(%ARG("MSD"))'/>&OPEN=1"
 self.location.replace(to)
}
</script> 

</head>

<body>
 <m:exec expr='D ^W5OPEN' />

</body>
</m:session>
</html>


















































































































































































