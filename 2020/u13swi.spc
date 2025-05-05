series{
  title = 'U13SWI - Textile Mills'
  period = 12
  name = U13SWI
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
regression{
  variables = ( seasonal   
               tdstock[28] 
               ao2008.dec 
               ls2009.jan ls2009.jun
               ao2014.jan ao2015.mar )

  savelog= ats
}

arima{model = (0,1,3)  } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x9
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
