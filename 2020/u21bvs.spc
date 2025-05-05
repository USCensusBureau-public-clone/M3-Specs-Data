series{
  title = 'U21BVS - Other Wood Prods Mfg'
  period = 12
  name = U21BVS
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.sep,) 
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
                 tc2008.jun  
                 ls2009.jan  
)
  savelog= ats
}
 
  arima{model = (0,1,1)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9 s3x5 s3x3)
   sigmalim= (1.5 2.5)
 
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}







