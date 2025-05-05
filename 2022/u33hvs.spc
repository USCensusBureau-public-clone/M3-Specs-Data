series{
  title = 'U33HVS - Ventilation, Heating, AC, Refrigeration'
  period = 12
  name = U33HVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  type=flow 
  modelspan=(2010.jan,) 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td 
                ao2013.mar 
                ao2020.apr
		    ao2020.may
                ao2021.jan
		  )
   savelog= ats
}

arima{model = (1,1,0)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x3 s3x3 s3x3 s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x5 s3x3)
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
    critical = 4.5
    span = (2021.dec, )
}




