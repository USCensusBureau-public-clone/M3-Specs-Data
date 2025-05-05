series{
  title = 'U16SFI - Leather and Allied Prods' 
  period = 12
  name = U16SFI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2011.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal 
                tc2012.jan
                tc2015.may
		    LS2021.JUN
                AO2021.DEC 
                tc2021.DEC
                ls2022.jan
)

  savelog= ats
}

arima{model = (0,1,4) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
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
