series{
  title = 'U12AVS - Beverage Mfg'
  period = 12
  name = U12AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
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
                tc2020.apr
                ao2020.may
                ls2010.jul
              )               
  savelog= ats
}



arima{model = (1,1,0)(0,1,1)}



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x3 s3x3 s3x3 s3x9 s3x5 s3x3 s3x3 s3x5 s3x3 s3x9)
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
    span = (2021.dec, )
}



