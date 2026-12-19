         Program real_ideal term
         Implicit None
         Double Precision Phi,U,A,B,C,D
         Double Precision s,dev
         A = 2.885D0
         B = 9.74798D0
         C = 0.354432D0
         D = -0.018497D0
         s=0.0
         do while (s.le.55.55) 
         U = -2*A/B*dlog(1D0+B*dsqrt(s))
         U = U + C*s+D/2D0*s*s
         U = U+dlog(s)-1D0
         dev=1/s-A/(dsqrt(s)+B*s)+C+D*s
!         dev=1/s
         s=s+0.1
!         if(s.le.3) then        
         write(22,*) s, U 
!         endif
         write(23,*) s, dev 
!         s=s+0.1
         enddo
         end
