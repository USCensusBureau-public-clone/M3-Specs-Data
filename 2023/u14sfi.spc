series{
  title = 'U14SFI - Textile Products'
  period = 12
  name = U14SFI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2012.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{ 
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal 
                
                LS2014.sep 
                ao2019.jul 
                tc2021.feb
                ao2022.jul
  )
  
  savelog= ats
}

arima{model = (4,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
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
