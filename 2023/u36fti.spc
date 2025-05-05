series{
  title = 'U36FTI - Aircraft Mfg, Nondefense'
  period = 12
  name = U36FTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2015.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2015.jun 
		    ao2018.jun
		    ls2018.aug
		    ao2023.mar )
			
  savelog= ats
}

arima{model = (3,1,0) (1,1,0)}



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x3 s3x5 s3x3
              s3x5 s3x5 s3x5 s3x3 s3x3 s3x5)
  sigmalim= (1.5 2.5)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}






outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical=4.0 
    print=fts 
    save=fts
}
