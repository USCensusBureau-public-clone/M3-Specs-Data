series{
  title = 'U32AVS - Forging and Stamping' 
  period = 12
  name = U32AVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,) 
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td 
                ls2004.sep
                ls2009.apr
                ls2008.dec
		    ao2020.apr
		    ao2020.may
		    ao2020.jun
             )
               
  savelog= ats
}

arima{model = (3,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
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
    critical = 4.5
}



