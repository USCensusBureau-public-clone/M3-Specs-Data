series{
  title = 'U36BVS: Lt. Trucks and Util. Vehs.'
  period = 12
  name = U36BVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)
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
                tc2020.mar
                tc2020.apr
                tc2020.jun
                tc2020.jul
		    ls2021.apr
		    tc2023.oct ) 
               
  savelog= ats
}

arima{model = (0,1,1)(1,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x5 s3x9 s3x9 s3x5 s3x9 s3x3 s3x9 s3x9 s3x9 s3x9 s3x3)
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
    critical = 4.0
    span = (2023.DEC,)
}


