W4SHOWPZ(QN,SZ) ; [ 11.01.23 05:48 ] [ 28.06.22 12:00 ] [ 02.06.22 07:37 ] 
 N QN2,ST S ST=""
 S SZ=$G(SZ)
 ;
 I QN[":"!($L(QN)=4),QN["+" D
 .S QN2=QN I QN[":" S QN2=$P(QN,":",2)
 .S ST="<span dir=""LTR"">"
 .N J F J=1:1:4 D
 ..S ST=ST_"<img src=""w3pizza"_J_$S($E(QN2,J)="+":"c",1:"")_".jpg"" "_$$STL(SZ)_"/>"
 .S ST=ST_"</span>"
 ;
 I QN["|"!($L(QN)=2),QN["+" D
 .S QN2=QN I QN["|" S QN2=$P(QN,"|",2)
 .S ST="<span dir=""LTR"">"
 .N J F J=1:1:2 D
 ..S ST=ST_"<img src=""w3pizzah"_J_$S($E(QN2,J)="+":"c",1:"")_".jpg"" "_$$STL(SZ)_"/>"
 .S ST=ST_"</span>"
 ;
 Q ST
 ;
 ;
STL(SZ) ;
 I '$G(SZ),$$^W4TABLET=2 S SZ=10
 I '$G(SZ) Q ""
 Q " style=""width:"_$$^W4KF(SZ)_"px;height:"_$$^W4KF(SZ)_"px"" "
 ;
BON(QN,SZ) 
 N QN2,ST S ST=""
 I QN["|"!($L(QN)=2),QN["+" D
 .S QN2=QN I QN["|" S QN2=$P(QN,"|",2)
 .S ST="<span dir=""LTR""><img src="""
 .D
 ..I QN2="++" S ST=ST_"w4pizzaf.png" Q
 ..I $E(QN2)="+" S ST=ST_"w4pizzal.png" Q
 ..I $E(QN2,2)="+" S ST=ST_"w4pizzar.png" Q
 .S ST=ST_""" "
 .I $G(SZ) D
 ..S ST=ST_" width="_SZ_"px height="_SZ_"px "
 .S ST=ST_"/></span>"
 ;
 Q ST
 
 
 
 
 
 
 
 
