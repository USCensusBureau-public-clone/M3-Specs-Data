series{
  title = 'U23SMI - Printing'
  period = 12
  name = U23SMI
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
                ao2012.dec
                tc2012.apr
                ls2013.jul
                ls2013.nov  
                ao2016.jan tc2019.mar

) 
                

  savelog= ats
}


arima{model = (3,1,0)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 

x11{
  seasonalma=s3x5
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
    critical = 4.0
}
