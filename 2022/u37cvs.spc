series{
  title = 'U37CVS - Other Furniture Related Prods'
  period = 12
  name = U37CVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jul,)       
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
		    ao2020.jun		 
                ao2020.may
		  )                            
  savelog= ats

}


arima{model = (0,1,3)(1,1,0) } 

 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x3 s3x5 s3x3 s3x5 s3x5 s3x9 s3x5 s3x5 s3x3 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC) 
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}


