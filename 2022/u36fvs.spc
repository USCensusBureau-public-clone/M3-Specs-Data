series{
  title = 'U36FVS: Nondef. Aircraft'
  period = 12
  name = U36FVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,)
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
             ao2015.dec
             ao2018.apr
             ao2018.jul
             ao2020.jan
             ls2019.apr
             ls2019.jan 
		 ao2020.jun
		 ao2020.jul
             ao2020.mar		
		 ao2020.nov
		 tc2020.mar
             ls2012.jan         
             ao2021.feb
          
             )
               

  savelog= ats
}
  arima{model = (0,1,3) (0,1,1) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.5, 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}


