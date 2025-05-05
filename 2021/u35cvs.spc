series{
  title = 'U35CVS - Electrical Equip Mfg'
  period = 12
  name = U35CVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,) 
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{ 
  variables = ( 	td 
			tc2011.aug
                  tc2017.jul
                  ao2014.mar
                  ao2020.apr
	  	      ao2020.may
		      ao2020.jun
		      ao2020.jul
		      ao2020.aug
		      ao2020.sep
		      ao2020.oct
		      ao2020.nov
		      ao2020.dec
                  tc2020.mar
                  ao2021.jan
                  ao2021.feb
			ao2021.mar
               )
                
  
  savelog= ats
}


arima{model=(1,1,0)(0,1,1)}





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
    SPAN= (2020.DEC, )
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



