series{
  title = 'U26SWI - Plastics and Rubber Prods'
  period = 12
  name = U26SWI
  file = 'put your file here'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
  format = 'datevalue'
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
} 
regression{
  variables = ( seasonal 
                tdstock[28]
                tc2014.sep 
                ao2020.mar 
                tc2020.apr
		
   )
               
  savelog= ats
}

arima{model = (4,1,0) } 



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
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}
