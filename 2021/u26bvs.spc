series{
  title = 'U26BVS - Other Plastics and Rubber Prod Mfg'
  period = 12
  name = U26BVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.feb,) 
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
               ao2013.mar
               tc2013.jan 
		   ao2020.apr
		   ao2020.may
) 
                              
  savelog= ats
}

arima{model = (1,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x3 s3x3 s3x9 s3x9 s3x5 s3x3 s3x3 s3x5 s3x5 s3x9 s3x5)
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



