series{
  title = 'U33SFI - Machinery' 
  period = 12
  name = U33SFI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,) 
  type=stock 
}

spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 

regression{
  variables = (
                ao2015.jan
                ao2016.jul 
               
)
                                
  savelog= ats 
}

arima{model = (3,1,0)(1,1,0)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 

x11{
  seasonalma= x11default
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
