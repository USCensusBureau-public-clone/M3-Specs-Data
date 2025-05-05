series{
  title = 'U37AVS - Household Furniture and Kitchen Cabs' 
  period = 12
  name = U37AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan = (2009.jan,) 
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
                ls2011.jul
		    tc2015.feb
                ls2009.mar
		    ao2020.apr
              )  
                
    savelog= ats
}
   

arima{model = (0,1,1) (1,1,0) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x5 s3x5 s3x5 s3x3 s3x5 s3x3 s3x5 s3x3 s3x3 s3x3 s3x5)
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
    critical = 4.5
    span = (2021.dec, )
}


