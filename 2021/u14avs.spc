series{
  title = 'U14AVS - Textile Product Mills'
  period = 12
  name = U14AVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2005.mar,) 
  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
variables = ( td  
      ao2014.jan 
	ao2015.jan
      ao2015.dec
 	ao2020.apr
      ao2020.may
      ao2020.jan
      ao2020.jul
      ao2020.sep
      ao2020.dec
      ls2011.feb
      ao2016.aug
        )

   savelog= ats
}


  arima{model = (2,1,0)(0,1,1) } 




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
    span = (2020.DEC, )
    critical = 4.5
}



