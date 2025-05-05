series{
  title = 'U25DVS - Other Chemical Mfg'
  period = 12
  name = U25DVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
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
               tc2009.apr
               ls2008.sep
               ls2008.nov
               ls2008.dec  
		   ao2020.apr
		   ao2020.may
               ao2011.feb
               ao2020.jun
               ao2021.jan
              )

    savelog= ats
}


arima{model = (0,1,2)(0,1,1) } 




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



