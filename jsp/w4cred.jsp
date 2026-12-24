function IssueInvoice()
{
 PutHrf("HRFB-S",HrefWithoutFirst())
 var to="w4lhb.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function Pay4Credit()
{
 PutHrf("HRFB-S",HrefWithoutFirst())
 var to="w4lhb.jsp?JB="+GetJB()+"&FIRST=1&CB=1"
 self.location.replace(to)
}

function ShippingRecord()
{
 PutHrf("HRFB-S",HrefWithoutFirst())
 var to="w4hsby.jsp?JB="+GetJB()+"&FIRST=1&VD=TM"
 self.location.replace(to)
}

function Back2Mly()
{
 var spk="<m:out expr='$G(@$$^W4PRM@("SPKKUP"))' />"
 if ( spk == "" ) return
 PutHrf("HRFHBY",HrefWithoutFirst())

 var to="w4doc.jsp?JB="+GetJB()+"&VD=ITM&DOC=ITM&SPK="+spk+"&NUMBER=KUP"
 to=to+"&DAT=<m:out expr='$ZD($$^W4DZ,"DD.MM.YY")' />&FIRST=1"
 self.location.replace(to)
}

