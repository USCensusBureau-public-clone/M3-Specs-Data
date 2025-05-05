series{
  title = 'U39SMI - Miscellaneous Prods' 
  period = 12
  name = U39SMI
  file = 'put your file here'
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
  variables = ( tdstock[28]  
                ls2013.sep
                ao2014.dec
                tc2015.feb 
                ao2015.apr
		    TC2021.jan  
                ls2021.sep
 )
               
  savelog= ats
}

arima{model = (4,1,0)(0,1,1) } 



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
