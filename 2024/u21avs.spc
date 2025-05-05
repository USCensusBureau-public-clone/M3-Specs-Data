series{
  title = 'U21AVS - Wood Building and Mobile Home Mfg'
  period = 12
  name = U21AVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2013.jan,)
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tc2013.dec
                ls2019.jan
                tc2020.apr  
                ao2021.jan )                                               

   savelog= ats
}
arima{model = (0,1,3)(1,1,0) }  




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x3 s3x5 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5 s3x9 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    critical = 4.0
    span = ( 2023.DEC, )
}






