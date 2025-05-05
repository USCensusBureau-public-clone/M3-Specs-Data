series{
  title = 'U36HVS: Nondefense Aircraft Parts'
  period = 12
  name = U36HVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2008.apr,) 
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
tc2012.jul
		ao2020.apr
		ao2020.may
		ao2020.jun
		ao2020.jul
		ao2020.aug
		ao2020.sep
		ao2020.oct
		ao2020.nov
		ao2020.dec
            ao2009.feb
            ls2011.jan
            tc2013.may
            ao2013.dec
            tc2020.apr
	       ao2020.mar

           )
   

   savelog= ats
}
   arima{model = (2,1,0)(0,1,1) }
 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x3
  sigmalim= (1.8 3.0)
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







