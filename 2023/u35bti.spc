series{
  title = 'U35BTI - Household Appliance Mfg'
  period = 12
  name = U35BTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2010.jan
		    ao2014.oct
		    ls2021.mar
		    ao2022.dec )

  savelog= ats
}

arima{model = (4,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x3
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
