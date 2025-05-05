series{
  title = 'U33ITI - Metalworking Machinery Mfg' 
  period = 12
  name = U33ITI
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
  variables = ( ao2017.mar
		    tc2018.mar
		    ls2019.dec
		    ao2022.jan )                                         
  savelog= ats
}

arima{model = (1,1,0) (1,1,0)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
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
