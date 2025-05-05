series{
  title = 'U11CVS - Meat, Poultry and Seafood Prod Mfg'
  period = 12
  name = U11CVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jul,)

  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables =( td 
               ao2019.feb
               ls2020.apr
              ) 
                              
  savelog= ats
}

  arima{model = (1 1 0)(0 1 1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=( 	s3x5 s3x9 s3x5 s3x5 s3x9 s3x5
			s3x9 s3x5 s3x5 s3x9 s3x5 s3x9

)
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






