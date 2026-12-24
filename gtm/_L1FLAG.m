%L1FLAG(GLOB) ; [ 18.04.12 16:22 ] [ 27.02.06 15:16 ] [ 27.11.05 22:08 ] [
 N %JOB S %JOB=$G(@GLOB)
 I %JOB=$J Q 0
 ;
 I %JOB="" S @GLOB=$J Q 0
 Q 1
 D ^%L1LJ
 I '$D(^listjob(%JOB)) S @GLOB=$J Q 0
 Q 1
