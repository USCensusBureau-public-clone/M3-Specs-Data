 series{
  title = 'U36DTI - Motor Vehicle Body and Trailer Mfg'
  period = 12
  name = U36DTI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tc2005.jun 
                ls2006.jan
                ls2006.mar
		    ao2006.aug 
		    ao2020.jun )  
               
  savelog= ats
}

arima{model = (4,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x3 s3x3 s3x5 s3x5 s3x9 s3x9 
			s3x9 s3x3 s3x5 s3x5 s3x9 s3x3)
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
