series{
  title = 'U37BTI - Office and Institutional Furniture Mfg'
  period = 12
  name = U37BTI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function =log
  savelog= atr
}
regression{
  variables = ( tdstock1coef[31]
		    ls2004.apr
		    ao2010.may
		    ls2011.jan )
                 
  savelog= ats
}

arima{model = (0,1,2)(0,1,1) } 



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
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}
