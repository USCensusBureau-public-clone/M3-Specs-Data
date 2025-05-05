series{
  title = 'U31AVS - Iron, Steel Mills, Ferrous and Ferroalloy Prods'
  period = 12
  name = U31AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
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
                ao2020.apr
                ao2020.may )                                              
  savelog= ats
}
 
arima{model = (0,1,3) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x5 s3x5 s3x3 s3x3 s3x3)  
  sigmalim= (1.8 2.8)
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
