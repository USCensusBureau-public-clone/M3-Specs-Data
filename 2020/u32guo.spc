series{
  title = 'U32GUO - Other Fabricated Metal Mfg'
  period = 12
  name = U32GUO
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tc2008.dec
                ls2009.oct
                tc2010.oct 
                ls2012.dec )
 
  savelog= ats
}

arima{model = (2,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}



