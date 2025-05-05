series{
  title = 'U36SFI - Transportation Equip'
  period = 12
  name = U36SFI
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
                tc2013.mar 
                ao2016.may  
		ao2020.apr
		ao2020.may
		LS2020.MAR
		TC2020.dec
)

                
  savelog= ats
}

arima{model = (0,1,1)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=  S3X5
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
