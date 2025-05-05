series{
  title = 'U12SMI - Bevarage and Tobacco Prods' 
  period = 12
  name = U12SMI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( 
                 TC2013.OCT 
                AO2022.MAR
                LS2022.APR
                TC2022.JUL
)

savelog= ats
}

arima{model = (0,1,3) (0,1,1)} 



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
