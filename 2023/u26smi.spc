series{
  title = 'U26SMI - Plastics and Rubber Prods'
  period = 12
  name = U26SMI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2014.FEB,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( 	seasonal 
                	tdstock[28]  
                  AO2019.JAN
                  AO2019.JUN
                  LS2022.FEB
)

  savelog= ats
}

arima{model = (4,1,0) } 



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
