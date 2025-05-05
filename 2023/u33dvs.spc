series{
  title = 'U33DVS - Mining, Oil, and Gas Field Machinery Mfg'
  period = 12
  name = U33DVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)  
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td
                seasonal
                ao2016.sep
                tc2016.nov
                ao2017.sep 
                ao2023.feb )
                
   savelog= ats
}


arima{model = (3,1,0) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x9
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical= 4.5 
    print=fts 
    save=fts
}
