series{
  title = 'U24SFI - Petroleum and Coal Prods'
  period = 12
  name = U24SFI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2015.mar,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( seasonal 
                tdstock[28] 
                AO2022.DEC
                
                
                
 )
                
  savelog= ats
}

arima{model = (0,1,4) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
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
    span = ( 2023.DEC, )
}
