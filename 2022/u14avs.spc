series{
  title = 'U14AVS - Textile Product Mills'
  period = 12
  name = U14AVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
   modelspan=(2008.jan,)  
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
      ao2014.jan 
	ao2015.jan
      ao2015.dec
      tc2020.apr
      ls2011.feb
      ls2008.sep
      tc2008.sep
          )

   savelog= ats
}


  arima{model = (1,1,0)(0,1,1) } 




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
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    critical = 4.5
    span = (2021.dec, )
}


