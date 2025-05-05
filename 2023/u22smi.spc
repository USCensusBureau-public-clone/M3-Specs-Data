series{
  title = 'U22SMI - Paper Products' 
  period = 12
  name = U22SMI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( 
                seasonal
                tc2014.mar
                ls2014.may
                ao2014.oct  
                ao2014.dec 
                ao2018.nov
                ao2019.jul
                ao2021.jan
		    ao2021.dec
		    
)
                
  savelog= ats
}

arima{model = (4,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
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
