series{
  title = 'U39AVS - Medical Equip and Supplies Mfg'
  period = 12
  name = U39AVS
  file = add your own file
  format = 'datevalue'
 span= (1997.jan,)
  modelspan=(2011.feb,)  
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
                  ao2020.mar
 )

  savelog= ats
}

  arima{model = (3,1,0)(1,1,0) }




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
  sigmalim= (1.8 2.8)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}





outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



