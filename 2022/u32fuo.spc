series{
  title = 'U32FUO - Small Arms and Ordnance Mfg, Def'
  period = 12
  name = U32FUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal
                ao2010.mar
                ao2013.dec
                tc2014.dec
                ao2015.dec )               
   
  savelog= ats
}

arima{model = (1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x9 s3x9 s3x5 s3x5 s3x5)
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



