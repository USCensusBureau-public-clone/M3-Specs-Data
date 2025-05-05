series{
  title = 'U11BVS - Dairy Product Mfg'
  period = 12
  name = U11BVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,) 
  modelspan=(2009.jan,)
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
                ls2011.feb
                ls2014.jan
                ao2018.jan
                tc2020.apr
)  
                
  
  savelog= ats
}

  arima{model = (0,1,2) (1,1,0)} 










estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x9 s3x9 s3x5 s3x5 s3x3 s3x9 s3x9 s3x9 s3x9 s3x9 s3x9)
  sigmalim= (1.5 3.0)
  
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}



outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.5
}



