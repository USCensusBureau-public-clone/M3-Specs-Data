series{
  title = 'U33EVS - Industrial machinery Mfg'
  period = 12
  name = U33EVS
  file = add your own file
 span= (1997.jan,)
 format = 'datevalue'
   modelspan=(2009.dec,) 
  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (
                 Seasonal
                ls2014.oct
                ls2015.apr
                ls2010.dec
)
                
  savelog= ats
}

arima{model = (3,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x3 s3x5 s3x5 s3x5 s3x3 s3x5 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



