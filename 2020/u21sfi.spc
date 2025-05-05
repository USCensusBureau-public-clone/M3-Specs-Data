series{
  title = 'U21SFI - Wood Products'
  period = 12
  name = U21SFI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( tdstock[28]  
                tc2004.oct  ls2005.jan 
                
)
                
  savelog= ats
}

arima{model = (2,1,0)(1,1,0) } 


outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}

estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




