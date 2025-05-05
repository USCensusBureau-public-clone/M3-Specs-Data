series{
  title = 'U16SWI - Leather and Allied Prods' 
  period = 12
  name = U16SWI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal 
               LS2007.JUL 
               AO2010.JAN
               ao2012.dec tc2012.aug
	         ao2021.jan
)
               
  savelog= ats
}

arima{model = (0,1,1) } 


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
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






