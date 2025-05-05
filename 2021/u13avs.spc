series{
  title = 'U13AVS - Textile Mills'
  period = 12
  name = U13AVS
  file = put your file here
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
  variables = ( 
              td
              ls2013.feb
              ls2015.feb
              ls2016.feb  
              ls2011.oct 
              tc2020.apr
              ls2019.apr
              ls2020.feb
			ao2020.dec
			ao2021.jan
			ao2021.mar

		)                      
    savelog= ats
}

arima{model = (0,0,3)(0,1,1) } 





estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x9 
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







