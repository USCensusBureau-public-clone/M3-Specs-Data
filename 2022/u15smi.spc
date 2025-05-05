series{
  title = 'U15SMI - Apparel'
  period = 12
  name = U15SMI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal 
                LS2015.JAN  
                ls2015.nov
                tc2015.dec
		    ls2017.jun 
                tc2019.jun 
		    ao2020.dec
                AO2021.MAR
                LS2021.OCT
)

  savelog= ats
}

arima{model = (4,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x3
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}






outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}
