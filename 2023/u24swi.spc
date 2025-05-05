series{
  title = 'U24SWI - Petroleum Refineries'
  period = 12
  name = U24SWI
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
  variables = (  tdstock[28]
                 seasonal 
               ls2014.dec 
               ao2020.mar
		   ao2020.apr
  )            
                          
  savelog= ats
}

arima{model = (3,1,0)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = ( s3x5 s3x5 s3x5 s3x9 s3x3 s3x9
                 s3x9 s3x9 s3x3 s3x3 s3x5 s3x5 )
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
