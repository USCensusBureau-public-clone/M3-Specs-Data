series{
  title = 'U36GUO - Aircraft Mfg, Def'
  period = 12
  name = U36GUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2014.nov
                ao2017.nov
                ao2019.oct
                ls2020.mar )
                
  savelog= ats
}

arima{model = (0,1,4)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x9 s3x9 s3x9 s3x9 s3x5 s3x9 s3x9 s3x5 s3x9 s3x5 s3x9)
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



