series{
   title = U37SWI
   period = 12
   name = U37SWI
   file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,)
  type=stock 
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{ variables = ( tdstock[28]
                          ao2013.apr
                          tc2015.feb tc2015.apr
                          tc2017.apr 
)
   
  savelog= ats
}

arima{model = (0,1,3)(0,1,1)  } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = x11default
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
    critical = 4.0
}
