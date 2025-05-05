#  SERIES NOT ADJUSTED 
series{   
  title = 'U33JVS: Turbines and Generators'   
  period = 12   name = U33JVS 
  file = 'u33jvs.dat' 
  format = 'datevalue'
  modelspan=(2002.jan,)
  type=flow 
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
   
  savelog= ats
}

arima{model = (0,1,1) (0,1,1) } 

outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}

estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x9 s3x5 s3x5 s3x9 s3x5 s3x9 s3x5 s3x5 s3x5 s3x9 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  type=summary 
  print=default
}

slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}

history { 
estimates = ( sadj sadjchng fcst trend )
target = final
fixmdl = no
save = ( sar trr fcsterrors rot fch sfe )
savelog = ( aveabsrevsa aveabsrevchng )
}


