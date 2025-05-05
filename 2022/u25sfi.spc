series{
  title = 'U25SFI - Basic Chemicals'
  period = 12
  name = U25SFI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2012.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr 
}
regression{
  variables = ( tdstock[28] 
               seasonal
               ls2017.oct
               ao2018.sep
 )
              

  savelog= ats
}

arima{model = (0,1,4) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5 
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
