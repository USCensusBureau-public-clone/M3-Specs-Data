series{
  title = 'U33BVS - Lawn and Garden Tractors and Equip Mfg'
  period = 12
  name = U33BVS
  file = 'put your file here'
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
                seasonal
                ls2013.jan
                ao2018.oct
                ao2020.apr	     
                ls2012.may
                ls2020.jun
                ao2021.feb
             
              )
                                                
  savelog= ats
}

arima{model = (3,1,0) }



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (	s3x3 s3x3 s3x3 s3x5 s3x9 s3x3
			s3x3 s3x3 s3x3 s3x3 s3x5 s3x3)  
  sigmalim= (1.8 3.5)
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




