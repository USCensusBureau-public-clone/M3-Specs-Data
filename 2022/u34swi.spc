series{
  title = 'U34SWI - Computers and Electronic Prods'
  period = 12
  name = U34SWI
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
  variables = (  tdstock[28]
                  ao2018.nov )
                
  savelog= ats 
}

arima{model = (4,1,0)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3 s3x5)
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
