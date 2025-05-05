series{
  title = 'U14SWI - Textile Products'
  period = 12
  name = U14SWI
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)  
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( seasonal 
                ls2018.aug
                tc2020.jan
                ao2014.feb
)
                              

  savelog= ats 
}

arima{model = (2 1 0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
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
