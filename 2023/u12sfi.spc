series{
  title = 'U12SFI - Bevarage and Tobacco Prods' 
  period = 12
  name = U12SFI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2013.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log 
  savelog= atr
}
regression{
  variables = (  tdstock[28]
                 ls2014.apr  
                 ao2016.may ls2019.mar
                 ao2020.apr
                 ls2022.jan
               )
  savelog= ats
}


arima{model = (4,1,0)(1,1,0) }



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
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
