series{
  title = 'U21ATI - Wood Building and Mobile Home Mfg'
  period = 12
  name = U21ATI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2009.jan,)
  type=stock   
    comptype = add
}

spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( seasonal
		    tc2009.jan
		    ao2009.nov
		    ao2015.feb 
                tc2019.nov )
               
  savelog= ats
}

arima{model = (3,1,0)}  



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}
