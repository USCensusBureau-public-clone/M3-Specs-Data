series{
  title = 'U31DTI - Nonferrous metal Foundries'
  period = 12
  name = U31DTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2019.nov
	          ls2020.jun
		    ls2021.may
		    ao2022.jan
		    ls2022.apr
		    ao2022.may )
		
  savelog= ats
}

arima{model = (2,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x5 s3x9 s3x5 s3x5 s3x5 
			s3x9 s3x9 s3x9 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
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
