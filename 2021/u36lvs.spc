series{
  title = 'U36LVS - Ship and Boat Building Non-defense'
  period = 12
  name = U36LVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jun,)  
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (td
		ao2014.dec
	      tc2012.jan
            ao2014.feb 
            tc2014.jan
            ao2010.dec
		ao2020.apr
		ao2020.may
		ao2020.jun
           )

  savelog= ats
}

  
arima{model = (3,1,0)(1,1,0) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
  sigmalim= (1.8 2.8)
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



