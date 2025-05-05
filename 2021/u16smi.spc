series{
  title = 'U16SMI - Leather and Allied Prods' 
  period = 12
  name = U16SMI
  file = put your file here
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
  variables = ( seasonal 
                LS2012.AUG 
                ao2012.jul
                tc2012.oct  
                ls2013.may 
                tc2017.jun )
                
  savelog= ats
}

arima{model = (0,1,3) } 



outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}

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






