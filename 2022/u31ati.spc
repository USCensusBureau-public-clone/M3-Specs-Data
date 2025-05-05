series{
  title = 'U31ATI - Iron and Steel Mills, Ferrous, Ferroalloy and Steel Prods'
  period = 12
  name = U31ATI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function =log
  savelog= atr
}
regression{
  variables = ( tdstock[28] 
		    ao2020.aug 
		    tc2021.apr )

  savelog= ats
}

arima{model = (1,1,0) (0,1,1)} 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= x11default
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
