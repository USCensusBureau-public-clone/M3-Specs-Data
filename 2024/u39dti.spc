series{
  title = 'U39DTI - OTHER MISC MFG'
  period = 12
  name = U39DTI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tc2009.jan 
		    tc2013.jun
		    ls2014.apr ) 
                                  
  savelog= ats
}

arima{model = (0,1,4)(0,1,1)  }



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x9 s3x3 s3x3 s3x3 s3x9 s3x3 s3x3 s3x5 s3x3 s3x3 s3x9)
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
    span = ( 2023.DEC, )
}
