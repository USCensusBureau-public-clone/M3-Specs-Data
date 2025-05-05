series{
  title = 'U21SFI - Wood Products'
  period = 12
  name = U21SFI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( tdstock[28]  
                tc2016.mar 
                ls2017.may 
                tc2020.may
                ao2020.jul
                tc2020.aug
                TC2021.JUN
               
)
                
  savelog= ats
}

arima{model = (0,1,3)(0,1,1) } 


outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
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




