W4TIKKL ; [ 14.02.19 05:34 ] [ 12.02.19 15:23 ] [ 01.01.19 17:55 ] 
 Q
1 S LK="" F  S LK=$O(^KLF(LK)) Q:LK=""  D
 .S DAT="" F  S DAT=$O(^KLF(LK,"KP",DAT)) Q:DAT=""  D
 ..S VD="" F  S VD=$O(^KLF(LK,"KP",DAT,VD)) Q:VD=""  D
 ...S NOM="" F  S NOM=$O(^KLF(LK,"KP",DAT,VD,NOM)) Q:NOM=""  D
 ....S A=$G(^(NOM))
 ....I $E(DAT,$L(DAT)-3,$L(DAT))="0099" D
 .....I $D(^KLF(LK,"KP",$E(DAT,3,8)_"0001",VD,NOM)) Q:NOM=""  D
 ......W "LK="_LK_"  DAT="_DAT_" VL="_A,!
 ......K ^KLF(LK,"KP",DAT,VD,NOM)
 ......M ^KLF(LK,"KP",$E(DAT,1,8)_"0001",VD,NOM)=^KLF(LK,"KP",$E(DAT,3,8)_"0001",VD,NOM)
 ......K ^KLF(LK,"KP",$E(DAT,3,8)_"0001",VD,NOM)
 ;
2 S LK="" F  S LK=$O(^KLF(LK)) Q:LK=""  D
 .S DAT="" F  S DAT=$O(^KLF(LK,"KP",DAT)) Q:DAT=""  D
 ..S VD="" F  S VD=$O(^KLF(LK,"KP",DAT,VD)) Q:VD=""  D
 ...S NOM="" F  S NOM=$O(^KLF(LK,"KP",DAT,VD,NOM)) Q:NOM=""  D
 ....S A=$G(^(NOM))
 ....I $E(DAT,1,2)=19 D
 .....I '$D(^KLF(LK,"KP",20_DAT,VD,NOM)) Q:NOM=""  D
 ......W "LK="_LK_"  DAT="_DAT_" VL="_A,!
 ......M ^KLF(LK,"KP",20_DAT,VD,NOM)=^KLF(LK,"KP",DAT,VD,NOM)
 ......K ^KLF(LK,"KP",DAT,VD,NOM)
 Q
 ;
99 ; 
 S LK="" F  S LK=$O(^KLF(LK)) Q:LK=""  D
 .S DAT="" F  S DAT=$O(^KLF(LK,"KP",DAT)) Q:DAT=""  D
 ..S VD="" F  S VD=$O(^KLF(LK,"KP",DAT,VD)) Q:VD=""  D
 ...S NOM="" F  S NOM=$O(^KLF(LK,"KP",DAT,VD,NOM)) Q:NOM=""  D
 ....I $E(DAT,1,4)<2019 Q
 ....I VD'="H" Q
 ....I $E(DAT,$L(DAT)-3,$L(DAT))="0099" W $R,!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
