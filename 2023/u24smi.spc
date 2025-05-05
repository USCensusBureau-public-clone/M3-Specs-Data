series{
  title = 'U24SMI - Petroleum Refineries'
  period = 12
  name = U24SMI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2010.jan,) 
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
               ao2011.sep
               ao2013.mar
               ls2017.sep
               ls2022.mar
		  
)
               
  savelog= ats
}

arima{model = (0,1,4)  } 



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
