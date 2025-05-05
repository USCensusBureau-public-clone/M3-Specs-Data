series{
  title = 'U33ETI - Industrial Machinery Mfg' 
  period = 12
  name = U33ETI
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
  variables = ( ao2013.dec )      

  savelog= ats
}

arima{model = (1,1,0) (1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x5 s3x5 s3x5
			s3x5 s3x5 s3x3 s3x5 s3x5 s3x5)
  sigmalim= (1.5 2.5)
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
