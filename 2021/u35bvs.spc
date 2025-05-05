series{
  title = 'U35BVS - Household Appliance Mfg' 
  period = 12
  name = U35BVS
  file = put your file here
  
  span= (1997.jan,)
  modelspan=(2011.jan,)  
  format = 'datevalue' 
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
                ao2016.jan
		    ao2020.apr
		    ao2020.jul
		    ao2020.oct
                ao2020.jan
                ao2020.may
                ao2021.jan
                ao2021.feb
                ao2021.mar
              		  )

    savelog= ats
}

  
arima{model = (0,1,3)(1,1,0) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
   seasonalma = s3x3
   sigmalim= (1.8 2.8)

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



