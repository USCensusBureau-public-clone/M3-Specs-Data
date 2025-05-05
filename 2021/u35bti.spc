series{
  title = 'U35BTI - Household Appliance Mfg'
  period = 12
  name = U35BTI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2010.jan
		    ao2010.apr 
		    ao2014.oct
		    ao2021.feb )

  savelog= ats
}

arima{model = (4,1,0)(0,1,1) } 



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
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}
