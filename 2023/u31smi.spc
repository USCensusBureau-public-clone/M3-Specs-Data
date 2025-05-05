series{
  title = 'U31SMI - Primary Metals'
  period = 12
  name = U31SMI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2014.mar,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{ 
  variables = ( seasonal 
                tdstock[28]
                tc2020.jan
                tc2021.mar
                AO2022.JAN
                )
                
  savelog= ats
}

arima{model = (3,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 

x11{
  seasonalma=x11default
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
