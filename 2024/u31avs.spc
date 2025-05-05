series{
  title = 'U31AVS - Iron, Steel Mills, Ferrous and Ferroalloy Prods'
  period = 12
  name = U31AVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,) 
  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                seasonal
                ls2011.jan
                ao2020.apr
                ao2020.may
                ls2021.jan )                                              
  
  savelog= ats
}
 
arima{model = (0,1,3) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x3 s3x5 s3x9 s3x9 s3x9 s3x5 s3x5 s3x5 s3x9 s3x3 s3x5)  
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    PRINT=FTS
    SAVE=FTS
    types = (AO LS TC)
    critical = 4.0
    span = ( 2023.DEC, )
}



