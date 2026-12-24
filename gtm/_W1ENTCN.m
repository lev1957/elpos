%W1ENTCN(SITE,HRF) ; [ 02.01.08 10:29 ] [
 I $G(SITE)="" Q
 I $G(HRF)="" Q
 N GL S GL="^[$$^W3MAIN]W1ENTCN("""_SITE_""")"
 S @GL=$G(@GL)+1
 S @GL@(HRF)=$G(@GL@(HRF))+1
 S @GL@(HRF,$P($H,",")_$TR($J($P($H,",",2),5)," ",0))=$ZD($H,"DD/MM/YY  24:60")
 Q
