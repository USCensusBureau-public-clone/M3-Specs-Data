series{
  title = 'U33BTI - Lawn and Garden Tractors Equip Mfg'
  period = 12
  name = U33BTI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2006.jan,) 
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2021.sep
		    ao2021.nov ) 
                
  savelog= ats
}

arima{model = (3,1,0) (1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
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
