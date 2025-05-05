series{
  title = 'U36DVS - Motor Vehicle Body and Trailer Mfg'
  period = 12
  name = U36DVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,)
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
               ao2013.sep
               ao2014.jan
		   tc2020.apr
		   ao2020.jul
               ao2021.dec	
               ao2022.jan
                )
 
  savelog= ats
}

arima{model = (0,1,4)(0,1,1) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5) 
  sigmalim= (1.8 2.8)
    appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    critical = 4.5
    span = (2021.dec, )
}


