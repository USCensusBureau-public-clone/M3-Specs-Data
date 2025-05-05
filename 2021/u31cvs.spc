series{
  title = 'U31CVS - Ferrous Metal Foundries'
  period = 12
  name = U31CVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,)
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
    		ao2020.apr 
		ao2020.may
		ao2020.jun
		ao2020.sep
            tc2020.jan
            ao2020.oct
)
   
  savelog= ats
}

 arima{model = (0,1,2) (0,1,1) } 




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



