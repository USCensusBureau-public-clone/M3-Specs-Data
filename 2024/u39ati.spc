series{
  title = 'U39ATI - Medical Equipment and Supplies Mfg' 
  period = 12
  name = U39ATI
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
  variables = ( ao2009.dec
		    ls2011.dec
		    tc2012.feb
		    ls2016.jul )
  savelog= ats
}

arima{model = (0,1,4) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5  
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
