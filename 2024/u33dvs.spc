series{
  title = 'U33DVS - Mining, Oil, and Gas Field Machinery Mfg'
  period = 12
  name = U33DVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2016.jan,)  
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
                ao2019.sep
                ao2021.jun
                ao2023.feb )
                
   savelog= ats
}


arima{model = (2,1,0)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x9 s3x9 s3x5 s3x9 s3x9 s3x9 s3x9 s3x5 s3x9 s3x9 s3x9)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}



