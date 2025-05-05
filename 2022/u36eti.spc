series{
  title = 'U36ETI - Motor Vehicle Parts Mfg' 
  period = 12
  name = U36ETI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2003.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ls2009.jun
                ls2010.feb
		    ls2017.sep 
			ao2020.apr
)

                
  savelog= ats
}

arima{model = (3,1,0) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x5 s3x5 s3x5 s3x5 s3x3 s3x5 
			s3x5 s3x5 s3x9 s3x5 s3x5 s3x5)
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
    span = (2021.dec, )
    critical = 4.0
}
