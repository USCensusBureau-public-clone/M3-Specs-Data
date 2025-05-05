series{
  title = 'U12SWI - Bevarage and Tobacco Prods' 
  period = 12
  name = U12SWI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = (   tdstock[28]
                  LS2012.OCT ls2014.aug tc2014.nov TC2018.NOV
		      ls2021.jan
 )
                   
  savelog= ats
}

arima{model = (1,1,0)(1,1,0)} 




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
    span = (2021.dec, )
    critical = 4.0
}
