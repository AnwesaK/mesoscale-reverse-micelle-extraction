!---------------------------------------------------------------------------
!       This program will calculate the apparent free energy of extraction
!       Author: Anwesa Karmakar
!---------------------------------------------------------------------------

          Program  Free_Energy_calculation
          Implicit None
          Integer:: i,j,l,k,Nelec,Nlig,Nwat 
          Double Precision Gmic,U,Phi,kB,T,mu0L
          Double Precision s,Uderv,DG0,cf,sumextrac,sumelec,sumwater,
     &    Keff,Cagg,ctot,Cagg1,Csalt,Csalt1,functi,dfuncti,
     &    Cagg2,kapp,error,cext,tf,tnew,cnew,mc,NA,sum0,sum1,sum2,     
     &    averwat0,averwat1,averwat2,averext0,averext1,averext2,
     &    sumext0,sumext1,sumext2

          open (unit=73, file='ctot.dat')

!      Standard extractant potential in kT unit

          mu0L = 1.12D0

          DG0 = -80D0
          ctot = 1D0

          Do While (DG0.lt.20D0)

          error = 1D0     
          cf = ctot/2
          tf = dlog(cf)

             Do While (error.gt.1D-8) 
         
              cf = dexp(tf)
              functi = -dexp(tf)
              dfuncti = -1

              do i=0,2 
               do j=1,12        
                do l=4,12        

                Nelec=i
                Nwat=j
                Nlig=l
                
!                Keff=dexp(-Gmic(Nelec,Nwat,Nlig)-
                Keff=dexp(-Gmic(Nelec,Nwat,Nlig)-
     &          dmin1(dble(Nelec),dint(Nlig/4D0))*DG0)
                Cagg=Keff*((dexp(tf))**Nlig)
                Cagg1=Nlig*Cagg
                Cagg2=(Nlig**2)*Keff*((dexp(tf))**(Nlig-1))
                
                functi = functi-Cagg1
                dfuncti = dfuncti-Cagg2   
                
               enddo
              enddo
            enddo
          
          functi = functi + ctot

          tnew = tf-(functi/dfuncti/dexp(tf))
          
          error = dabs((tnew-tf)/tnew) 
         
          tf = tnew 

          write(67,*) dexp(tf),error
          
          enddo

          cf = dexp(tf)

!     total concentration of the species         
        
          sumextrac = cf
          sumextrac = 0D0
          sumwater = 0D0
          sumelec = 0D0

!     concentration of ligand in micelles with 0, 1 or 2 electrolytes

          sumext0 = 0D0
          sumext1 = 0D0
          sumext2 = 0D0

!     average water number in micelles

          averwat0 = 0D0
          averwat1 = 0D0
          averwat2 = 0D0

!     average extractant number in micelles

          averext0 = 0D0
          averext1 = 0D0
          averext2 = 0D0

!     concentration of micelles with 0, 1 or 2 electrolytes

          sum0 = 0D0
          sum1 = 0D0
          sum2 = 0D0

          do i=0,2
           do j=1,12
            do l=4,12

             Nelec=i
             Nwat=j
             Nlig=l
                         
             Keff = dexp(-Gmic(Nelec,Nwat,Nlig)
     &          -dmin1(dble(Nelec),dint(Nlig/4D0))*DG0)
!             Keff = dexp(-Gmic(Nelec,Nwat,Nlig)-
!     &       dmin1(dble(Nelec),dint(Nlig/4D0))*DG0 + Nlig*mu0L)
             sumextrac = sumextrac + Nlig*Keff*((cf)**Nlig)
             sumwater = sumwater + Nwat*Keff*((cf)**Nlig)
             sumelec = sumelec + Nelec*Keff*((cf)**Nlig)
          
             IF (i.EQ.0) sumext0 = sumext0 +  Nlig*Keff*((cf)**Nlig)
             IF (i.EQ.1) sumext1 = sumext1 +  Nlig*Keff*((cf)**Nlig)
             IF (i.EQ.2) sumext2 = sumext2 +  Nlig*Keff*((cf)**Nlig)
             IF (i.EQ.0) averwat0 = averwat0 + Nwat*Keff*((cf)**Nlig)
             IF (i.EQ.1) averwat1 = averwat1 + Nwat*Keff*((cf)**Nlig)
             IF (i.EQ.2) averwat2 = averwat2 + Nwat*Keff*((cf)**Nlig)
             IF (i.EQ.0) averext0 = averext0 + Nlig*Keff*((cf)**Nlig)
             IF (i.EQ.1) averext1 = averext1 + Nlig*Keff*((cf)**Nlig)
             IF (i.EQ.2) averext2 = averext2 + Nlig*Keff*((cf)**Nlig)

             IF (i.EQ.0) sum0 = sum0 + Keff*((cf)**Nlig)
             IF (i.EQ.1) sum1 = sum1 + Keff*((cf)**Nlig)
             IF (i.EQ.2) sum2 = sum2 + Keff*((cf)**Nlig)
            
            enddo
           enddo
          enddo

          averwat0 = averwat0/sum0
          averwat1 = averwat1/sum1
          averwat2 = averwat2/sum2
          averext0 = averext0/sum0
          averext1 = averext1/sum1
          averext2 = averext2/sum2


!      If all the extractant is free do not plot the result because they are wrong numerically
        
         IF (cf.NE.ctot) THEN           

         write(73,*) DG0,sumextrac,sumelec,sumwater,cf,
     &   averwat0,averwat1,averwat2,averext0,averext1,averext2 
         write(79,*)DG0, (-log(sumelec/0.01))
         write(80,*)DG0, log(sumelec)
         write(74,*) DG0,averwat0,averwat1,averwat2         
         write(75,*) DG0,averext0,averext1,averext2
         write(77,*) DG0,sum0,sum1,sum2
         write(78,*) DG0,log(sumext0),log(sumext1),log(sumext2)

         ENDIF
          
          DG0 = DG0 + 0.2D0      

          enddo
 
          End

       Double Precision Function  Gmic(Nelec,Nwat,Nlig)
       Implicit None
       Integer Nelec,Nwat,Nlig 
       Double Precision Vpolar
       Double Precision R1
       Double Precision R2 
       Double Precision Gchain 
       Double Precision Ginterf
       Double Precision cw, kstartot 
       Double Precision Vcore, mc
       Double Precision Gvol,DGpolar 
       Double Precision Rc,E1
       Double Precision E2,RR 
       Double Precision Gimages 
       Double Precision p,cc,Gpolar 
       Double Precision Gdisp,x1,aw 
       Double Precision Phi,U,s,lchain,U1,msup 
       Double Precision :: T,nu1,nu2,z1,z2,epsilonr,eta,kB, 
     &  coulomb,epsilon0,NA,pi,LB,p0,kstar,Vw,Vsalt,Vhead,Vchain,
     &  gamainterf,sigma,eps1,eps2,alpha1,alpha2,Edisp,Rdisp,
     &  charge,a,b,Uderv,maq,DG1,DG2,Ginterf1,U1derv,mtot
         
 
        open (unit=1234,file='ext_salt.dat',status='old')
        read (1234,*) maq

!       Important Physical Parameteres for the electrolytes La(NO)3

        T = 298.15D0
        nu1 = 1D0
        nu2 = 3D0
        z1 = 3D0
        z2 = -1D0
        epsilonr = 78.3D0
        eta = 0.89D-3
        kB = 1.380658D-23
        coulomb = 1.60217733D-19
        epsilon0 = 8.8541878161D-12
        NA = 6.0221367D23
        pi = 3.141592653589D0
        LB = coulomb**2/(4D0*pi*epsilon0*epsilonr*kB*T)
        aw=0.9
        msup = 3D0
        mtot = maq+msup
!       Calculation for the chain term

!        if(Nelec.ne.0D0) then
!        p0 =4D0 
!        kstar = 15*kB*T
!        else
        p0 = 4D0
        kstar = 10*kB*T
!        endif
!        kstar = 2.5*kB*T

!       Volume of aqueous phase

        Vw = 3D-29

!       Values of Lanthanoid Ions
!       Vsalt = specific volume of electrolyte
!       Vhead = specific volume of ligand    
!       Vw = specific volume of water

!       Implementation of Michael Model
        
        Vsalt = 6.924D-29
        Vhead = 196D-30
        lchain = 11.6D-10
!        if(Nelec.ne.0D0) then
        Vpolar = Nelec*Vsalt + Nwat*Vw + Nlig*Vhead
!        else
!       Vpolar = Nwat*Vw + Nlig*Vhead
!        endif
        R1 = (3D0/4D0/pi*Vpolar)**(1D0/3D0)
        x1 = lchain/R1
        p = 1D0/3D0*(3D0+3*x1+x1**2D0)

!      calculation of Free enthalpy

        Kstartot = Nlig*kstar
        Gchain = 0.5D0*kstartot*(p - p0)**2 

        write(20,*) Nelec,Nwat,Nlig, Gchain/kB/T

!      Defining of interface correction due to surface tension
        
        if(Nelec.ne.0D0) then
        gamainterf = 2D-2
        Ginterf = (gamainterf*4D0*pi*R1**2)/kB/T
        else
        Ginterf = 0D0
        endif

!      Calculation of core polar volume

        Vcore = Nelec*Vsalt + Nwat*Vw
        mc = Nelec/18D-3/Nwat

!       bulk term for the polar core in micelle
!       The salt case inside polar core of micelle
        
        call elec(mtot,Phi,U,U1,Uderv,U1derv)
        DG1=U1
        call elec(mc,Phi,U,U1,Uderv,U1derv)
        DG2=U1
        DGpolar = Nelec*(nu1+nu2)*((dlog(mc/maq))+DG2-DG1)
!        if(Uderv.lt.0D0.and.U1.lt.0D0) then
        if(Uderv.lt.0D0) then
        DGpolar = 10000000000D0
        endif

        sigma = 6.2D-10
        eps1 = 20D0
        eps2 = 2D0

        Rc = (3D0/4D0*Vcore)**(1D0/3D0)
        RR = Rc

!       E1 image charge interaction arises due to charge 1 and E2 image 
!       image charge interaction arises due to charge 2

         a = (eps1-eps2)/(eps1+eps2)*z1*coulomb**2D0/4D0/pi/
     &   epsilon0/eps1
         b = (eps1-eps2)/(eps1+eps2)*z2*coulomb**2D0/4D0/pi/
     &   epsilon0/eps1

         E1 = a*(nu1*z1/2D0/RR+nu2*z2/
     &   (dsqrt(sigma**2D0+4*RR**2D0)))
         E2 = b*(nu2*z2/2/RR+nu1*z1/
     &   (dsqrt(sigma**2D0+4D0*RR**2D0)))
         Gimages = Nelec*(E1+E2)

!       Calculation of dispersion inetraction

         alpha1 = 1D-30
         alpha2 = 4.53D-30
         Rdisp = (2D-10)
         Edisp = -4*pi*epsilon0*((eps1-eps2)**2)*(coulomb**2)/
     &   (2D0*((eps1+eps2)**2)*((16D0*pi*epsilon0*eps1)**2)*(Rdisp)**4)
         Gdisp = Edisp*(nu1*z1**2*alpha1+nu2*z2**2*alpha2)*Nelec 
         
         if(Nelec.ne.0D0) then
!         Gmic=(DGpolar+Ginterf+(Gimages+Gdisp+Gchain)/kB/T)
!         Gpolar=DGpolar+Ginterf+(Gdisp+Gimages+Gchain)/kB/T
         Gmic=DGpolar+Ginterf+(Gdisp+Gimages+Gchain)/kB/T

         else
         
!        Zero Salt Case
     
!         Gmic = Gchain/kB/T-Nwat*dlog(aw)+Ginterf
         Gmic = -Nwat*dlog(aw) + Ginterf

         endif 
 
         write(50,*)Nelec, Nwat, Nlig, Ginterf, Gdisp, Gimages, DGpolar
         write(51,*) Nelec,Nwat,Nlig,Gchain/kB/T
         close(1234)

         Return 
         End 
 

         SUBROUTINE elec(s,Phi,U,U1,Uderv,U1derv)

!---------------------------------------------------------------------
!        Calculation of the thermodynamic function of bulk solution
!        s : molality in mol/kg of the solvent
!        Phi : coeff osmotic
!        U : ln(m)-1+int((Phi-1)/s,s=0..s) = ln(s) +ln(gamma(s))-Phi(s)
!---------------------------------------------------------------------

         Implicit None
         Double Precision Phi,U,A,B,C,D
         Double Precision s,Uderv,U1,U1derv

         A = 2.885D0
         B = 9.74798D0
         C = 0.354432D0
         D = -0.018497D0
         
         if(s.ne.0D0) then

         U = -2*A/B*dlog(1D0+B*dsqrt(s))
         U = U + C*s+D/2D0*s*s
         U = U+dlog(s)-1D0
         
         U1 = -2*A/B*dlog(1D0+B*dsqrt(s))
         U1 = U1 + C*s+D/2D0*s*s
         U1 = U-1D0
!------------------------------------------------
!       analytical derivative
!------------------------------------------------
          
         Uderv = 1/s-A/(dsqrt(s)+B*s)+C+D*s
         
         else
         
!         U1 = 0D0        
         U = 0D0
         Uderv = 0D0

         endif

!------------------------------------------------
!       Calculation of Osmotic Coefficient
!------------------------------------------------

         Phi = 1D0 - A*dsqrt(s)/(1D0+B*dsqrt(s))
         Phi = Phi + C*s + D*s*s

         Return 
         End 

