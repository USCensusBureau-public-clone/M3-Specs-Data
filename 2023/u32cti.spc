series{
  title = 'U32CTI - Boiler, Tank and Shipping Container Mfg'
  period = 12
  name = U32CTI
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
  variables = ( tdstock[31] 
		    ls2016.jan
		    tc2018.nov
		    ls2021.may
		    tc2022.mar )
		            
  savelog= ats
}

arima{model = (0,1,4)(0,1,1)  } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= x11default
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
