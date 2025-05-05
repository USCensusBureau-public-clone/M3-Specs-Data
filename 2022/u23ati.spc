series{
  title = 'U23ATI - Printing and Related Support Svcs' 
  period = 12
  name = U23ATI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
  type=stock   
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tc2008.nov
		    ls2013.nov 
		    ao2013.dec )
                
  savelog= ats
}

arima{model = (4,1,0) (1,1,0) } 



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
    span = (2021.dec, )
    critical = 4.0
}
