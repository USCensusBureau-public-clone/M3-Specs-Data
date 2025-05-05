series{
  title = 'U36SFI - Transportation Equip'
  period = 12
  name = U36SFI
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
  variables = ( 
                seasonal 
                ao2016.may  
                ao2017.dec 
                ao2020.apr
		    ao2020.may
		    ao2020.nov )

                
  savelog= ats
}

arima{model = (0,1,4) } 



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
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}
