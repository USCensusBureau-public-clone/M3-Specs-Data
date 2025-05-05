series{
  title = 'U37BVS - Office and Institutional Furniture' 
  period = 12
  name = U37BVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,) 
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
                ls2020.mar  
                tc2015.feb
                ao2021.dec
                ao2022.jan
                ao2022.feb           
              )
                

  savelog= ats
}


arima{model = (0,1,2)(0,1,1) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x9 s3x9 s3x5 s3x5 s3x5 s3x5 s3x9 s3x9 s3x5 s3x9)
  sigmalim= (1.8 3.0)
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


