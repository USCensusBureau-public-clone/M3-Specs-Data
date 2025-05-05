series{
   title = U37SWI
   period = 12
   name = U37SWI
   file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,)
  type=stock 
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{ variables = ( 
                          ls2009.apr ls2009.may
				  tc2010.jan
                          tc2015.feb tc2015.apr
                          tc2017.apr 
)
   
  savelog= ats
}

arima{model = (0,1,1)(0,1,1)  } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x9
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
