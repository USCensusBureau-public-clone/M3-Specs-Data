series{
  title = 'U15ATI - Apparel Mfg'
  period = 12
  name = U15ATI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jan,)
  type=stock   
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]
		    ao2012.oct
		    ao2013.dec
		    tc2015.jul
		    ao2017.sep )

                             
  savelog= ats
}

arima{model = (3,1,0) (1,1,0) } 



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
    critical = 4.0
}
