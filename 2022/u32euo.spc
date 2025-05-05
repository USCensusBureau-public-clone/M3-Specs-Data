series{
  title = 'U32EUO - Small Arms and Ordnance Mfg, NonDef'
  period = 12
  name = U32EUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2013.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2013.mar
                ls2013.dec
                ao2014.dec
                ao2021.apr )

  savelog= ats  
}

arima{model = (1,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}



