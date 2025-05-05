series{
  title = 'U31SWI - Primary Metals'
  period = 12
  name = U31SWI
  file = put your file here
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
  variables = ( 
                seasonal
            ls2014.mar
		ao2020.apr
		ao2020.may
		LS2020.jun
            ao2020.jul
)

                            
  savelog= ats
}

arima{model = (3,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x9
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
