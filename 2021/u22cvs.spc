series{
  title = 'U22CVS - Other paper Mfg'
  period = 12
  name = U22CVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jul,) 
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
		
		ao2013.feb
		ao2013.may
		ls2017.oct
		ao2020.may
		ao2020.jun
		ao2020.oct
		ao2020.nov
		ao2020.dec
            tc2020.feb
            ao2013.aug
            ao2021.jan
            ao2021.feb
            tc2020.dec
            ) 
  

  savelog= ats
}
arima{model = (1,1,0) (0,1,1)  } 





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
    TYPES= (AO LS TC)
    SPAN= (2020.DEC, )
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



