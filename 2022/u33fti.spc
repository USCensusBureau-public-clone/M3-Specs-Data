series{
  title = 'U33FTI - Vending, Laundry, and Other Machinery Mfg'
  period = 12
  name = U33FTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2014.jun
		    ao2014.sep
		    ao2014.dec 
		    tc2015.mar 
		    ao2021.jun )

  savelog= ats
}

arima{model = (2,1,0) (1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x3 s3x3 s3x3 s3x9 s3x5
			s3x3 s3x5 s3x9 s3x9 s3x9 s3x3)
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
