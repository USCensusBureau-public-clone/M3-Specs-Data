series{
  title = 'U32DVS - Metal Valve Mfg'
  period = 12
  name = U32DVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,) 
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
		ls2008.dec
            tc2008.dec
		ao2020.apr
		ao2020.may	
            ao2021.jan
        		) 
                                
  savelog= ats
}


arima{model = (0,1,3)(0,1,1) }

 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= S3X5 
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}



outlier{
    PRINT=FTS
    SAVE=FTS
    types = (AO LS TC)
    span = (2020.DEC, )
    critical = 4.5
}



