series{
  title = 'U36CVS: Heavy Duty Trucks'
  period = 12
  name = U36CVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.dec,) 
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
                ao2020.mar
		    ao2020.apr
		    ao2020.may		
              ) 
                 
   savelog= ats
}


arima{model = (3,1,0) (0,1,1) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3 s3x9 s3x9 s3x3 s3x3 s3x3)
  sigmalim= (1.8 2.8)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}


