series{
  title = 'U11ATI - Grain and Oilseed' 
  period = 12
  name = U11ATI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2006.jan,) 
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
                ls2007.may
                tc2007.jul
		    tc2008.mar
                tc2010.dec )
                                                                                         
  savelog= ats
}

arima{model = (0,1,2) (0,1,1) } 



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
