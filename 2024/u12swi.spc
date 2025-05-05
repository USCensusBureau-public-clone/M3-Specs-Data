series{
  title = 'U12SWI - Bevarage and Tobacco Prods' 
  period = 12
  name = U12SWI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2017.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (   
                 
                  TC2018.NOV  
                  TC2021.JAN
 )
                   
  savelog= ats
}

arima{model = (0,1,2)(0,1,1)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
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
