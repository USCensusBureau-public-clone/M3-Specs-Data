series{
  title = 'U39BVS - Sporting Goods, Doll, Toys and Games'
  period = 12
  name = U39BVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2003.nov,)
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
            ao2004.sep  
		ao2020.jul
		ao2020.aug
		ao2020.sep
	      ao2020.nov
            ls2020.feb
            ls2020.apr
            ao2021.feb
            ao2021.dec
            	)                       
                      
   savelog= ats
}
   

arima{model = (0,1,1) (0,1,1)  } 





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
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}


