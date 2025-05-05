series{
  title = 'U33SMI - Machinery' 
  period = 12
  name = U33SMI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2010.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (  
                 tdstock[28]
                 ao2013.nov 
                 TC2014.OCT
 		     ao2020.apr 
                 tc2020.may 
                 ao2021.nov 
                 ls2021.oct
                
)

  savelog= ats

}

arima{model = (4,1,0)(1,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x9 s3x9 s3x9 s3x9 s3x5 s3x3 s3x3 s3x3 s3x3 s3x5 s3x3)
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
