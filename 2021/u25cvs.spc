series{
  title = 'U25CVS - Paint, Coating and Adhesive Mfg'
  period = 12
  name = U25CVS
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
                seasonal
		    ao2020.apr
	    	    ls2020.aug
		  )
                
                                  
  savelog= ats
}

arima{model = (2,1,0) } 


estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(	s3x5 s3x9 s3x9 s3x9 s3x9 s3x9 
			s3x5 s3x9 s3x3 s3x5 s3x5 s3x5)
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



