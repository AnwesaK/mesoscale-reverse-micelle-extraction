!----------------------------------------------------------------------------
!       The number of electrolyte varies from 0 to i, the number of
!       water molecules varies from 0 to j, the number of ligand molecules 
!       varies from 0 to l.
!----------------------------------------------------------------------------
!      This program will calculate the free energy of the micelle
!----------------------------------------------------------------------------

        Program  Free_Energy_calculation
        Implicit None
        Integer:: i,j,l 
        Double precision, parameter :: a1 =0.0, a2 = 2.0 
        Double precision, parameter :: b1 =0.0, b2 = 10.0 
        Double precision, parameter :: c1 =0.0, c2 = 10.0 
        Double Precision Gmic,DG1,DG2,maq,U,Phi,mc
        Double Precision s,Uderv
        Real h,h1,h2 
        Integer, parameter:: N1=1000 
        Double precision :: Nelec 
        Double precision :: Nwat 
        Double precision :: Nlig 

!----------------------------------------------------------------------------         

          h=(a2-a1)/real(N1)
          h1=(b2-b1)/real(N1) 
          h2=(c2-c1)/real(N1) 

!----------------------------------------------------------------------------
!Numerical sum integration
!-----------------------------------------------------------------------------

          do i=0,N1

          write(65,*) 
          write(20,*)
          write(40,*)
          write(45,*)
          write(62,*)
          write(63,*)

          do j=0,N1 
          do l=0,N1        

!------------------------------------------------------------
!         Nelec = the no of salt molecules inside the micelle
!         Nwat = the no of water molecules inside the micelle
!         Nlig = the no of the ligand
!------------------------------------------------------------


          Nelec=0.0+real(i)*h
          Nwat=0.0+real(j)*h1
          Nlig=0.0+real(l)*h2 
          mc = Nelec/18D-3/Nwat     

          if(Nlig.eq.4.0) then
          write(65,*) Nwat,Nelec,Gmic(Nelec,Nwat,Nlig)
          endif
          enddo
          enddo
          enddo
         
          End

!---------------------------------------------------------------

       Double Precision Function  Gmic(Nelec,Nwat,Nlig)
       Implicit None
       Double precision:: Nelec,Nwat,Nlig 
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
       Double Precision Gimages,Gcomplex 
       Double Precision p,cc,Gpolar 
       Double Precision Gdisp,x1 
       Double Precision Phi,U,s 
       Double Precision :: T,nu1,nu2,z1,z2,epsilonr,eta,kB, 
     &  coulomb,epsilon0,NA,pi,LB,p0,kstar,Vw,Vsalt,Vhead,Vchain,
     &  gamainterf,sigma,eps1,eps2,alpha1,alpha2,Edisp,Rdisp,
     &  charge,a,b,DG1,DG2,maq,Uderv,aw,lchain,mu0L
       
        maq=0.5D0
        Gcomplex = -32.25D0
!--------------------------------------------------------------------       
!       Important Physical Parameteres for the electrolytes La(NO)3
!--------------------------------------------------------------------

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
        aw = 0.9
        mu0L = 0.72


!----------------------------------------------------------------------
!       Calculation for the chain term
!----------------------------------------------------------------------

        p0 =4.0D0 
        kstar = 2.5D0*kB*T
        mc = Nelec/18D-3/Nwat

!----------------------------------------------------------------------
!       Volume of aqueous phase
!----------------------------------------------------------------------

        Vw = 3D-29

!----------------------------------------------------------------------
!       Values of Lanthanoid Ions
!----------------------------------------------------------------------
!       Vsalt = specific volume of electrolyte
!       Vhead = specific volume of ligand    
!       Vw = specific volume of water
!----------------------------------------------------------------------
        
        Vsalt = 6.924D-29
        Vhead = 196D-30
        Vchain = 600D-30
        lchain = 11.6D-10
        Vpolar = Nelec*Vsalt + Nwat*Vw + Nlig*Vhead
        R1 = (3D0/4D0/pi*Vpolar)**(1D0/3D0)
!        R2 = (3D0*Nlig*Vchain/4D0/pi + R1**3)**(1d0/3D0)
        x1 = lchain/R1
        p = 1D0/3D0*(3D0+3*x1+x1**2D0)
!        x1 = R2/R1
!        p = 1D0/3D0*(x1**2D0+x1+1D0)

!----------------------------------------------------------------------
!      calculation of Free enthalpy
!----------------------------------------------------------------------

        Kstartot = Nlig*kstar
        Gchain = 0.5D0*kstartot*(p - p0)**2                   
        write(20,*) Nwat,Nelec,Gchain/kB/T

!----------------------------------------------------------------------
!      Defining of interface
!----------------------------------------------------------------------
         
         if(Nelec.ne.0D0) then
         gamainterf = 2D-2
         Ginterf = (gamainterf*4D0*pi*R1**2)/kB/T
         else
         Ginterf = 0D0
         endif
         write(50,*) Nwat,Nelec,Ginterf

!---------------------------------------------------------------------
!      Calculation of core polar volume
!---------------------------------------------------------------------

         Vcore = Nelec*Vsalt + Nwat*Vw
         mc = Nelec/18D-3/Nwat

!---------------------------------------------------------------------
!       bulk term for the polar core in micelle
!---------------------------------------------------------------------
          
         call elec(maq,Phi,U,Uderv)
         DG1=U
         if(Nlig.eq.4.0) then
         call elec(mc,Phi,U,Uderv)
         DG2=U
         DGpolar = Nelec*(nu1+nu2)*(DG2-DG1)
         if(Uderv.lt.0D0) then 
         DGpolar=1000000000D0    ! an arbitrary chosen higher value to complete
         endif            ! the matrix for gnu type of plot
         write(40,*) Nwat,Nelec,DGpolar/2
         endif
         
!---------------------------------------------------------------------
!        Printing of Uderv and U
!---------------------------------------------------------------------
         
         if(mc.ne.0.and.mc.le.55.55) then
         call elec(mc,Phi,U,Uderv)
         write(62,*) mc,U
         write(63,*) mc,Uderv
         endif

!---------------------------------------------------------------------
!      Calculation of image charge and related free energy
!---------------------------------------------------------------------
!---------------------------------------------------------------------      
!      Parameters for image charges
!---------------------------------------------------------------------

         sigma = 6.2D-10
         eps1 = 20D0
         eps2 = 2D0

         Rc = (3D0/4D0*Vcore)**(1D0/3D0)
         RR = Rc

!----------------------------------------------------------------------
!      E1 image charge interaction arises due to charge 1 and E2 image 
!      image charge interaction arises due to charge 2
!----------------------------------------------------------------------

         a = (eps1-eps2)/(eps1+eps2)*z1*coulomb**2D0/4D0/pi/
     &   epsilon0/eps1
         b = (eps1-eps2)/(eps1+eps2)*z2*coulomb**2D0/4D0/pi/
     &   epsilon0/eps1

         E1 = a*(nu1*z1/2D0/RR+nu2*z2/
     &   (dsqrt(sigma**2D0+4*RR**2D0)))
         E2 = b*(nu2*z2/2/RR+nu1*z1/
     &   (dsqrt(sigma**2D0+4D0*RR**2D0)))
         Gimages = Nelec*(E1+E2)

!--------------------------------------------------------------------
!      Calculation of dispersion inetraction
!--------------------------------------------------------------------

         alpha1 = 1D-30
         alpha2 = 4.53D-30
         Rdisp = (2D-10)
         Edisp = -4*pi*epsilon0*((eps1-eps2)**2)*(coulomb**2)/
     &   (2D0*((eps1+eps2)**2)*((16D0*pi*epsilon0*eps1)**2)*(Rdisp)**4)
 

         Gdisp = Edisp*(nu1*z1**2*alpha1+nu2*z2**2*alpha2)*Nelec

         if(Nelec.ne.0D0)then
         Gmic=DGpolar+Ginterf+(Gdisp+Gchain+Gimages)/kB/T
     &   +Nelec*Gcomplex-mu0L*Nlig         
         else
         Gmic = Gchain/kB/T-Nwat*dlog(aw)+Ginterf
         endif 
         
         write(45,*) Nwat,Nelec,Gpolar
         
         Return 
         End 
    
!-------------------------------------------------------------------         
         SUBROUTINE elec(s,Phi,U,Uderv)
!-------------------------------------------------------------------
!        Calculation of the thermodynamic function of bulk solution
!        s : molality in mol/kg of the solvent
!        Phi : coeff osmotic
!        U : ln(m)-1+int((Phi-1)/s,s=0..s) = ln(s) +ln(gamma(s))-Phi(s)
!--------------------------------------------------------------------

         Implicit None
         Double Precision Phi,U,A,B,C,D
         Double Precision s,Uderv

         A = 2.885D0
         B = 9.74798D0
         C = 0.354432D0
         D = -0.018497D0

         if(s.ne.0D0) then         

         U = -2*A/B*dlog(1D0+B*dsqrt(s))
         U = U + C*s+D/2D0*s*s
         U = U+dlog(s)-1D0


!------------------------------------------------
!       Calculation of derivative
!------------------------------------------------
          
         Uderv = 1/s-A/(dsqrt(s)+B*s)+C+D*s

         else
        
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

