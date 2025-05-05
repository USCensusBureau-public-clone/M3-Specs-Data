series{
  title = 'U26SMI - Plastics and Rubber Prods'
  period = 12
  name = U26SMI
  file = put your file here
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2012.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( 	seasonal 
                	tdstock[28]  
			LS2012.APR 
			ao2012.may
			ao2013.mar ao2013.jul
                  ao2016.mar
)

  savelog= ats
}

arima{model = (4,1,0) } 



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
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.0
}
