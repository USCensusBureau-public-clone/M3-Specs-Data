series{
  title = 'U15AVS - Apparel Mfg'
  period = 12
  name = U15AVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
   modelspan=(2012.jan,) 

  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                ao2014.aug
                tc2020.apr
                tc2020.aug )
                           
   savelog= ats
}


arima{model = (0,1,3)(0,1,1) }  




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5 s3x5 s3x3)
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



