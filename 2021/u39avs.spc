series{
  title = 'U39AVS - Medical Equip and Supplies Mfg'
  period = 12
  name = U39AVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.sep,)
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
                ls2013.Sep
                ls2015.oct
                ls2016.jul
                ao2013.dec
                ao2020.may
		    ao2020.jun
		    ao2020.jul
		    ao2020.aug
		    ao2020.sep
		    ao2020.oct
		    ao2020.nov
		    ao2020.dec
                ls2015.may  
                ao2021.jan
                ao2021.feb
                ao2021.mar         
              )

  savelog= ats
}

   
arima{model = (1,1,0)(1,1,0) }






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
  sigmalim= (1.8 3.0)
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



