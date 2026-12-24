%S1KA ;
 N %J,%J0,%J1,%J2,%CC S %J0=1
M F %J=%J0:1:$L(%S) Q:$E(%S,%J)'=" "
M1 I %J0=1 S %CC=$E(%S,1,%J-1)
 S %J1=$F(%S," ",%J)
 I '%J1!(%J1'<$L(%S)) S %S=%CC_$E(%S,%J,255) G END
 S %CC=%CC_$E(%S,%J,%J1-1) S %J0=%J1 G M
ALL F %J=1:1 Q:$E(%S,%J)'=" "
 S %S=$E(%S,%J,255) G %S1KA
END I $E(%S,$L(%S))=" " F %J2=$L(%S):-1:1 Q:$E(%S,%J2)'=" "
 I  S %S=$E(%S,1,%J2)
 Q
