series{
  title = 'U23AVS - printing and Realated Support Svc'
  period = 12
  name = U23AVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.dec,) 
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
            seasonal
            ao2018.sep
            tc2012.jan
            ls2013.jun
            ao2012.may
		ao2020.apr
		ao2020.may
		ao2020.jun
		ao2020.aug
		ao2020.oct
            ao2020.jan
            ls2020.mar
            ao2020.dec
)
                                 
   savelog= ats
}
arima{model = (2,1,0)}



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
seasonalma= (	s3x3 s3x3 s3x3 s3x3 s3x3 s3x3
			s3x3 s3x5 s3x9 s3x9 s3x5 s3x3 
)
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



