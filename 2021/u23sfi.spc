series{
  title = 'U23SFI - Printing'
  period = 12
  name = U23SFI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2002.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 
regression{
  variables = ( tc2002.dec
                ls2008.jan
                ls2008.dec 
                ls2013.nov )
                
  savelog= ats
}

arima{model = (2,1,0)(0,1,1) } 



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
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}
