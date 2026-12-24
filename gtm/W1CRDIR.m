W1CRDIR ; [ 11.10.26 02:25 ] [ 09.11.08 20:28 ] [
 S N="" F  S N=$O(^W3MSDR(1,N)) Q:N=""  I $G(^(N))'=0  D
 .I N<1005 Q
 .I '$D(^UCI(N)) Q
 .S DIR=$G(^(N)) Q:DIR=""
 .S NMDIR=$P(DIR,"/",5) Q:NMDIR=""
 .S PATH="/var/www/localhost/htdocs/"
 .I $$^%L1ZOS(10,PATH_NMDIR)>-1 Q
 .S $ZDIR=PATH
 .ZSY "mkdir "_NMDIR
 .ZSY "cd "_NMDIR
 .S FL="/usr/local/mumps/crdir"
 .O FL:(NEWVERSION:REWIND:WRITE) U FL
 .W "<html>",!
 .W "<script>",!
 .W "self.location.replace('"_$$SITE^W3MAIN_"/mumps-examples/jsp/w3menu.jsp?MSD="_N_"&COLOR=RW&NEWPAGE=1&FULLWIN=1&PR800=0')",!
 .W " </script>",!
 .W "</html>",!
 .C FL
 .ZSY "cp "_FL_" /var/www/localhost/htdocs/"_NMDIR_"/index.html"
 Q
 
