series{
  title = 'U36ITI - Aircraft Engine and Parts Mfg, Defense'
  period = 12
  name = U36ITI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]
		    ao2013.jul
		    ao2017.jan )
		    		                         
  savelog= ats
}

arima{model = (3,1,0) (0,1,1)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x3 s3x9 s3x5 s3x3 s3x9
			s3x9 s3x9 s3x9 s3x3 s3x9 s3x3)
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
