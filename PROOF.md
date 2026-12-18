# An inverse fourth power gas and the nonlinear Boltzmann equation without angular cutoff

## 1. The result

We take unit particle masses in three dimensions and fix \(\kappa>0\). Write \(Z_k=(x_i,v_i)_{i=1}^k\) and \(W(x,v)=|x|^2+|v|^2\). We use the variation norm \(\|\nu\|=\sup_{|h|\le1}|\int h\,d\nu|\), equal to the integral of the absolute density for an absolutely continuous signed measure.

**Theorem.** Let \(f_0\) be any probability density with finite norm (3.1) for some \(0<r\le1\). There exist \(T>0\), radii \(R_N\to∞\), and symmetric smooth probability densities \(P_N\) on \(\mathbb R^{6N}\) with the following properties. For large \(N\) put
\[
 \mu_N=N-N^{7/8},\qquad \varepsilon_N=\mu_N^{-1/2},\qquad
 U_N(x)=\Phi_{R_N}(|x|/\varepsilon_N),
\]
where the \(C^1\) force truncation is specified in §2. In particular \(N\varepsilon_N^2\to1\),
\(N(R_N\varepsilon_N)^3\to0\), and the force for \(|x|\le R_N\varepsilon_N/2\), \(x\ne0\), is exactly the force of \(\kappa\varepsilon_N^4 |x|^{-4}\). On every fixed bounded interval of positive microscopic distances the force truncation eventually disappears.

The densities \(P_N\) can be taken compactly supported with pair distances initially greater than \(R_N\varepsilon_N\). Their ordinary probability marginals satisfy, with constants independent of \(k,N\),
\[
 P_N^{(k)}(0,Z_k)\le C^k \exp\left(-c\sum_{i=1}^k W(x_i,v_i)\right),\quad 1\le k\le N .
\]
Evolve all particles by
\[
 \dot x_i=v_i,\qquad \dot v_i=-\sum_{j\ne i}\nabla U_N(x_i-x_j).
\]
Then, for each fixed \(k\ge1\),
\[
 \lim_{N\to∞}\ \sup_{0\le t\le T}
 \left\|P_N^{(k)}(t)- f(t)^{\otimes k}\right\|=0 . \tag{1.1}
\]
Here \(f\) is a nonnegative classical probability solution of
\((\partial_t+v\cdot\nabla_x) f=Q(f,f)\), \(f(0)=f_0\), and \(Q\) is the non-cutoff operator of the full potential \(\Phi(r)=\kappa r^{-4}\). This includes data for which the initial collision term is nonzero. Conclusion (1.1) persists under any symmetric, absolutely continuous perturbation vanishing in variation of the full initial law.

Section 8 also gives exact \(N\varepsilon_N^2=1\) and includes compactly supported Gevrey data. The result constructs well-prepared chaotic data for each macroscopic datum in the stated class. It makes no assertion of universality over preparations specified only by initial marginal convergence. It uses a single, possibly very slow, removal of the force truncation as \(N\) increases. The only specialized microscopic theorem invoked is the fixed-range kinetic limit, stated with its hypotheses in §5. The uniform time of existence, force removal, passage to exactly \(N\) particles and joint limit are proved below.


## 2. Scattering and truncation

For \(1\le R<∞\) put
\[
 \Phi_R(r)=4\kappa\int_r^∞ y^{-5}\chi(y/R)\,dy,
 \qquad
 \chi(z)=
 \begin{cases}
  1&0\le z\le 1/2,\\
  (1-\eta)^3(1+3\eta),\quad\eta=2z-1 & 1/2<z<1,\\
  0&z\ge 1 .
 \end{cases}
\]
Use \(\Phi_∞(r)=\Phi(r)=\kappa r^{-4}\) and interpret \(\chi(y/∞)=1\).
The cutoff is nonincreasing since the middle polynomial has derivative
\(-12\eta(1-\eta)^2\) in \(\eta\), and is continuously differentiable.
The potential is twice continuously differentiable away from zero. Its force agrees with the original force up to \(R/2\), and
\(0\le\Phi-\Phi_R\le 16\kappa R^{-4}\). Further,
\[
 -r\Phi_R'(r)=4\kappa r^{-4}\chi(r/R)\ge4\Phi_R(r),\qquad
 r\Phi_R''(r)+2\Phi_R'(r)\ge0 .
\]
The first inequality follows by monotonicity in the integral, the second by differentiation. For finite \(R\) the force is strictly repulsive on \(0<r<R\), with magnitude comparable to \((R-r)^3\) near \(R\) for fixed \(R\).

For two unit masses let \(u=v-v_*\), \(g=|u|>0\), \(n=u/g\), \(V=(v+v_*)/2\). Denote the impact parameter by \(b>0\). In the relative coordinate \(q\), the acceleration is \(-2\nabla\Phi_R(|q|)\), the angular momentum magnitude per unit reduced mass is \(gb\), and the energy identity is
\(|\dot q|^2+4\Phi_R(|q|)=g^2\).
The unique distance of closest approach \(p=p_R\) satisfies
\[
  1-b^2/p^2-4\Phi_R(p)/g^2=0,\qquad p\ge b .
\]
Indeed the left side increases strictly from a negative value to one. One can construct this orbit with periapsis at time zero by starting there with tangential speed \(gb/p\).
The radial equation gives
\[
 \frac{d^2}{dt^2}|q|^2=2g^2-8\Phi_R(|q|)-4|q|\Phi_R'(|q|)\ge 2g^2 .
\]
Thus \(|q(t)|^2\ge b^2+g^2t^2\), the trajectory is global, and the velocities have limits at both ends with speed \(g\), since the acceleration magnitude is bounded by \(8\kappa(b^2+g^2t^2)^{-5/2}\).
In fact the same bound has a finite first time moment, giving straight line asymptotes with offset \(b\) by angular momentum.

Integrating the polar angular speed \(gb/|q|^2\) from periapsis to infinity by the radial energy identity, the deflection angle is
\[
 \theta_R(g,b)=\pi-2\int_0^1
 \frac{b/p}{\sqrt{1-(b/p)^2y^2-4\Phi_R(p/y)/g^2}}\,dy .
 \tag{2.1}
\]
Here \(y=p/|q|\). The full polar sweep is twice this integral by time symmetry of the radius. The incoming velocity is opposite to the incoming radial direction, giving the complementary angle. Monotonicity bounds the integrand by \((1-y^2)^{-1/2}\), strictly for \(0<y<1\) if \(p<R\), so \(0\le\theta_R<\pi\) and \(\theta_R>0\) for \(b<R\). For \(b\ge R\) there is no deflection. Uniform convergence of the potentials at positive radii and the strict root condition imply \(p_R\to p_∞\), so dominated convergence in (2.1) gives \(\theta_R\to\theta_∞\).
The impulse bound yields
\[
 \frac{2}{\pi}g\theta_R
 \le 2g\sin(\theta_R/2)
 \le 8\kappa\int_{\mathbb R}(b^2+g^2t^2)^{-5/2}\,dt
 =\frac{32\kappa}{3g b^4}.
 \tag{2.2}
\]

Let \(\omega\) run over the unit circle perpendicular to \(n\), with arclength \(d\varphi\) of total mass \(2\pi\). Write
\[
 n_\theta=\cos\theta\,n+\sin\theta\,\omega,\qquad
 (v_\theta,v_{*\theta})=(V+g n_\theta/2,V-g n_\theta/2).
\]
The collision operator, with all spatial arguments equal to \(x\), is
\[
 Q_R(F,H)(x,v)=\int_{\mathbb R^3}du\int_0^∞ g b\,db\int d\varphi\,
 \big[F(x,v_{\theta_R})H(x,v_{*\theta_R})-F(x,v)H(x,v-u)\big].
 \tag{2.3}
\]
Null sets \(g=0\) or \(b=0\) may be omitted. This is the physical differential cross section in impact coordinates. The flux through an impact annulus is speed times area. Rotation about \(n\) carries area azimuth to outgoing azimuth. Reversing incoming and outgoing directions gives the same integrated law. More precisely, for fixed \(g,b\), the measure on \((n,n_\theta)\) induced by surface measure \(dn\) and \(d\varphi\) is symmetric. Its two marginals are uniform with the same mass by rotation invariance, and conditionally on either direction the other is uniform at angle \(\theta\), by invariance under its stabilizer. This also follows by taking a uniformly rotated fixed pair at angle \(\theta\) and applying a rotation interchanging the pair. Since \(dv\,dv_*=dV\,g^2dg\,dn\), this proves the reciprocity used in (2.3) and mass cancellation for a finite impact interval.

Set \(z=g^{1/2}b\). Then \(g b\,db=z\,dz\) and
\[
 \theta_R(g,z/\sqrt g)\le \min(\pi,C_\kappa z^{-4}).
 \tag{2.4}
\]
At \(R=∞\), (2.1) after scaling \(p\) by \(\sqrt g\) depends on \(z\) alone. The induced angular measure has infinite mass since the angle is positive at every finite \(z>0\) and tends to zero as \(z\to∞\). Its moment of order \(\lambda=3/5\) is finite since \(4\lambda>2\). We use \(Q=Q_∞\) with the difference kept inside the integral.

For an explicit differential kernel put \(e=4\kappa/(g^2p_∞^4)\). Then
\[
 0<e<1,\quad e=4\kappa z^{-4}(1-e)^2,\qquad
 \theta=\pi-2\sqrt{1-e}\int_0^1
 \frac{dy}{\sqrt{(1-y^2)(1+ey^2)}} .
\]
Indeed \(b^2/p_∞^2=1-e\) in (2.1). The angle has strictly positive derivative in \(e\) on \((0,1)\) while \(e\) has negative derivative in \(z\). The angle goes from \(\pi\) to zero as \(z\) goes from zero to infinity. The integral is analytic near \(e=0\) by the uniformly convergent binomial expansion of the last factor. Since the integrals of \(1\) and \(y^2\) against \(dy/\sqrt{1-y^2}\) are \(\pi/2\) and \(\pi/4\), we have \(\theta=3\pi e/4+O(e^2)\). Thus \(\theta\) is analytic in \(z^{-4}\) near zero with leading term \(3\pi\kappa z^{-4}\), by the implicit function theorem. Changing variables in (2.3), the kernel against solid angle is
\[
 B(g,\theta)=\frac{z}{\sin\theta}\left|\frac{dz}{d\theta}\right|
 \sim \frac{\sqrt{3\pi\kappa}}{4}\,\theta^{-5/2}
 \quad (\theta\downarrow0).
\]
In particular this is genuinely non-cutoff, with finite momentum-transfer integral.

## 3. An analytic estimate uniform in the force truncation

Write \(W(x,v)=|x|^2+|v|^2\), and let \(E_\rho\), \(0<\rho\le1\), consist of smooth functions with
\[
 \|F\|_\rho=\sum_{\alpha\in\mathbb N_0^6}
 \frac{\rho^{|\alpha|}}{\alpha!}
 \sup_{x,v} e^{\rho W(x,v)}|\partial^\alpha F(x,v)| <∞ .
 \tag{3.1}
\]
This is complete, since a Cauchy sequence converges uniformly with all derivatives on compact sets, and the norm estimates for differences pass to the limit by Fatou's lemma. The norms increase in \(\rho\).
For free transport \(S_tF(x,v)=F(x-tv,v)\),
\[
 \|S_tF\|_{\rho e^{-2|t|}}\le\|F\|_\rho .
 \tag{3.2}
\]
Indeed \(W(x,v)\le(1+|t|)^2W(x-tv,v)\). In the derivative sum the chain rule replaces each velocity derivative by \(\partial_{v_j}-t\partial_{x_j}\). Expanding binomially with the factorial denominators increases the spatial derivative radius by a factor \(1+|t|\) and leaves the velocity derivative radius unchanged.

For any fixed \(\rho_*>0\) there is \(K\) independent of \(R\), such that, for \(\rho_*\le a<d\le1\),
\[
 \|Q_R(F,H)\|_a\le K(d-a)^{-9/10}\|F\|_d\|H\|_d .
 \tag{3.3}
\]
Moreover, given a positive lower bound on \(d-a\), the operator norm of \(Q_R-Q\) from \(E_d\times E_d\) to \(E_a\) tends uniformly to zero.

To prove this, take \(\delta=d-a\) and use \(u,z,\omega\) in (2.3). All shifted velocities are \(v\) plus vectors independent of \(x,v\), since \(u\) is held fixed. Consequently differentiation of a product splits with exactly the ordinary binomial coefficients. Put
\[
 A_\alpha=\sup e^{dW}|\partial^\alpha F|,\qquad
 A_\alpha^+=\sum_{j=1}^3\sup e^{dW}|\partial_{v_j}\partial^\alpha F|,
\]
and use \(B_\beta,B_\beta^+\) for \(H\). With
\(D=2|x|^2+|v|^2+|v-u|^2\),
the difference of the products of derivatives of orders \(\alpha,\beta\) at angles \(\theta,\psi\) is bounded by
\[
 e^{-dD}\min\!\left(2A_\alpha B_\beta,\,
 \tfrac g2|\theta-\psi|(A_\alpha^+B_\beta+A_\alpha B_\beta^+)\right).
 \tag{3.4}
\]
The arc connecting the two pairs of velocities preserves \(D\), and each velocity has angular speed in norm \(g/2\). Thus (3.4) follows by integrating the angular derivative along this arc.

Use \(\min(X,Y)\le X^{1-\lambda}Y^\lambda\). Its resulting bound is a product of a coefficient depending on \(\alpha,\beta\) alone and the common factor
\(e^{-dD}(g|\theta-\psi|)^\lambda\).
Thus one may integrate the common factor, multiply by the weight \(e^{aW}\) and take the supremum separately for each derivative split, before summing the coefficients. The derivative factorials cancel the binomial coefficients to give weights \(a^{|\alpha|+|\beta|}/(\alpha!\beta!)\). Hölder's inequality bounds the resulting sum of coefficients by
\[
 C\delta^{-\lambda}\|F\|_d\|H\|_d .
\]
In fact \(\sum_\alpha a^{|\alpha|} A_\alpha^+/\alpha!\le 3\|F\|_d/\delta\) by
\(m a^{m-1}\le (d^m-a^m)/(d-a)\) for \(m\ge1\).
After multiplication by \(e^{aW}\), the exponential in (3.4) is
\[
 e^{-\delta W-d(|x|^2+|v-u|^2)}.
\]
Keeping half of both velocity factors to absorb \(g^\lambda\) costs at most \(C\delta^{-\lambda/2}\), since \(g^2\le 2(|v|^2+|v-u|^2)\). The remaining factor \(e^{-d|v-u|^2/2}\) has bounded integral in \(u\) uniformly in \(v\). With \(\theta=\theta_R,\psi=0\), (2.4) gives a finite integral against \(z\,dz\), proving (3.3), since \(3\lambda/2=9/10\). These bounds also justify the differentiations under the integral, with a Gaussian majorant in \(u\) locally uniformly in \(v\) for each derivative.

For convergence, take \(\theta=\theta_R,\psi=\theta_∞\). If \(\delta\ge\delta_0>0\), bound the exponential after weighting directly by \(e^{-\delta_0|u|^2/2}\). The remaining scalar integral is bounded, up to constants depending on \(\delta_0\), by
\[
 \int_{\mathbb R^3}\!\!\int_0^∞
 e^{-\delta_0 |u|^2/2}g^\lambda
 |\theta_R(g,z/\sqrt g)-\theta_∞(g,z/\sqrt g)|^\lambda z\,dz\,du .
\]
It tends to zero by (2.1) and (2.4). This proves the operator convergence.

## 4. A common kinetic interval

Let \(f_0\ge0\) have integral one and \(A=\|f_0\|_r<∞\) for some \(0<r\le1\). We prove that, for some \(T>0\) and \(\sigma>0\) independent of \(1\le R\le∞\), the equations
\[
 (\partial_t+v\cdot\nabla_x) f_R=Q_R(f_R,f_R),\qquad f_R(0)=f_0
 \tag{4.1}
\]
have classical nonnegative solutions on \([0,T]\) with integral one. They are uniformly bounded and continuous in time in \(E_\sigma\), and
\[
 \sup_{0\le t\le T}\|f_R(t)-f_∞(t)\|_\sigma\longrightarrow0 .
 \tag{4.2}
\]
In particular convergence holds in integrated absolute value throughout the interval.

**The series.** For \(0\le t\le1\), abbreviate \(a_t=a e^{-2t}\), with \(r/2\le a\le r\). By (3.3), with \(\rho_*=(r/2)e^{-2}\), for \(a<d\le r\),
\[
 \|Q_R(F,H)\|_{a_t}
 \le \frac{K_0}{d-a}\|F\|_{d_t}\|H\|_{d_t}
 \tag{4.3}
\]
with \(K_0\ge1\) independent of \(R\). Set \(F_{R,0}(t)=S_t f_0\) and
\[
 F_{R,m}(t)=\sum_{i+j=m-1}\int_0^t S_{t-s}
 Q_R(F_{R,i}(s),F_{R,j}(s))\,ds,\qquad m\ge1 .
 \tag{4.4}
\]
For \(a<r\) we claim
\[
 \|F_{R,m}(t)\|_{a_t}\le C_m A^{m+1}
 \frac{(4K_0 t)^m}{(r-a)^m},
 \qquad C_0=1,\quad C_m=\sum_{i+j=m-1}C_iC_j .
 \tag{4.5}
\]
For \(m=0\) the bound also holds at \(a=r\) by (3.2).
For \(m\ge1\) take \(d=a+(r-a)/(2m)\), so \(r-d=q(r-a)\) with \(q=1-1/(2m)\). Free transport from \(s\) to \(t\) contracts from \(E_{a_s}\) to \(E_{a_t}\). Apply (4.3) at \(s\), then (4.5) for the factors at radius \(d_s\). Time integration of \(s^{m-1}\) cancels \(m\) from \((d-a)^{-1}=2m/(r-a)\). The radius cost relative to \((r-a)^{-m}\) including this division by \(m\) is \(2q^{-(m-1)}\le4\), since Bernoulli’s inequality gives \(q^{m-1}\ge 1-(m-1)/(2m)\ge1/2\). This proves (4.5).

For clarity, every term in (4.4) may be defined by ordinary integration at fixed \(x,v\). Inductively it and all its spatial and velocity derivatives are jointly continuous in \(t,x,v\). Indeed the lower bound on the radii in (4.5) supplies uniform Gaussian bounds for every fixed derivative of the inputs, including one additional derivative. Equation (3.4) and (2.4) then give integrable majorants on compact sets for the collision differences and their derivatives. Composing with transport over a bounded time preserves joint continuity. Taking the supremum and summing derivative bounds under the time integral is justified by the triangle inequality and monotone convergence of the nonnegative sums.

For each fixed \(m\), replacing \(R\) by \(∞\) in (4.4) gives the limit in the norm at \(a_t\), uniformly for \(0\le t\le1\), for each \(a<r\). This follows inductively by using the same \(d\) as in (4.5), expanding the difference by bilinearity and applying (4.3) to input differences and the operator convergence in §3 to the remaining term. The gap is at least \(e^{-2}(d-a)>0\).

The generating function of \(C_m\) satisfies \(C=1+z C^2\), hence \(C_m=\binom{2m}{m}/(m+1)\le4^m\) by the binomial expansion. Choose \(0<T\le1\) so \(16K_0AT/(r/2)\le1/2\).
At \(a=r/2\), (4.5) proves uniform absolute convergence of
\(f_R=\sum_{m\ge0} F_{R,m}\)
in the fixed norm of radius \(\tau=(r/2)e^{-2}\), with bound \(2A\), and proves (4.2) even in that norm. Each term is time continuous in \(E_{\tau/2}\). To see this, the derivative tail of order at least \(m'\) there costs at most \(2^{-m'}\) times the bound at \(\tau\). For every remaining derivative the spare Gaussian factor gives uniformly small tails in \(x,v\), leaving continuity on compact sets. Thus one may use \(\sigma=\tau/2\). Estimate (3.3) at two distinct fixed smaller radii permits summation of the double series under the integral in (4.4). Its sum satisfies
\[
 f_R(t)=S_t f_0+\int_0^t S_{t-s} Q_R(f_R(s),f_R(s))\,ds .
\]
The source is jointly continuous by (3.3) and time continuity in \(E_\sigma\), and the sum is continuously differentiable in space and velocity. Differentiation along characteristics proves (4.1) classically.

**Sign and normalization.** Fix finite \(R\), and let \(h=\max(0,-f_R)\). Write \(Q_R^+\) for the gain in (2.3) restricted to \(0<b<R\), and
\(\nu_R(F)(x,v)=\pi R^2\int |v-v_*| F(x,v_*)\,dv_*\).
Along characteristics the negative part is absolutely continuous, with derivative bounded above almost everywhere by
\[
 Q_R^+(h,|f_R|)+Q_R^+(|f_R|,h)+\nu_R(|f_R|)h .
\]
This follows from \(-ab\le a^-|b|+|a|b^-\) and the scalar negative-part rule. Write \(P_a(s)=\sup e^{a_s W}h(s)\) for \(\tau/2\le a\le\tau\). For \(a<d\le\tau\),
\[
 P_a(t)\le C_R(d-a)^{-1/2}\int_0^t P_d(s)\,ds .
 \tag{4.6}
\]
Indeed, for each gain product use \(P_d(s)\) and the bound \(2A\) for the other factor at radius \(d_s\). Conservation of pair energy gives the exponential \(e^{-d_s D}\) of (3.4), also valid for the loss product. Integrating in \(v_*\) against relative speed after multiplication by \(e^{a_sW}\) gives at most a constant times \((1+|v|)e^{-(d_s-a_s)|v|^2}\), bounded by a constant times \((d-a)^{-1/2}\). Free transport contracts the moving weighted supremum as in (3.2), and \(h(0)=0\).
Iterate (4.6) through \(m\) equal increments between \(\tau/2\) and \(\tau\). The bound is
\[
 P_{\tau/2}(t)\le 2A\,\frac{(C_R t)^m}{m!}
 (2m/\tau)^{m/2}\longrightarrow0 .
\]
So \(f_R\ge0\). For finite \(R\), the Gaussian bounds justify integration of the equation. The transport integral vanishes and reciprocity in §2 cancels the collision integral. This preserves integral one. Both properties pass to \(f_∞\) by (4.2).

**Nontrivial collisions.** For example, the normalized density proportional to
\(\exp(-|x|^2-2v_1^2-v_2^2-v_3^2)\) belongs to \(E_r\) for small \(r>0\). The complex extension on unit polydiscs about real points is bounded by \(C e^{-W/2}\) by completing squares, so the Cauchy estimates give (3.1) for \(r<1/2\). The limiting collision term at this datum is nonzero. At any fixed \(x\), write \(P=f_0(x,v)f_0(x,v_*)\) and \(P'=f_0(x,v_{\theta_∞})f_0(x,v_{*\theta_∞})\). Integrate \(Q(f_0,f_0)\log f_0\) in \(v\), first cutting the impact integral at a finite upper bound. Interchanging particles and applying reciprocity gives
\[
 -\tfrac14\int (P'-P)(\log P'-\log P)\,
 dv\,dv_*\,g b\,db\,d\varphi
\]
with the same impact bound. As that bound tends to infinity the left integral converges by the absolute difference estimate in §3 and the quadratic growth of \(|\log f_0(x,v)|\) in \(v\). The displayed integrand before the sign is nonnegative and positive on a set of positive measure. Indeed for \(n\) along the first coordinate axis any deflection strictly between zero and \(\pi\) changes the squared first component of the relative velocity, and the inequality persists on nearby directions. This proves strict negativity and excludes collisionless evolution.

## 5. The microscopic theorem at a fixed cutoff

Here is the precise external result we use. It is the three-dimensional fixed-order case of Deng, Jiang and Wu [1, Definitions 1.1, 1.3, 1.4, Assumptions 1.5–1.7 and Theorem 1.8]. It also follows independently from [2, Theorem A, Assumption 2.1 and (2.18)] for the potentials used here.

**Fixed-range input.** Let \(\Psi\) be a fixed nonnegative radial potential of unit range, twice continuously differentiable off the origin, diverging there, with negative radial derivative on \(0<r<1\) and bounded first two derivatives near the outer edge. Suppose \(r\Psi''+2\Psi'\ge0\) on \((0,1)\) and \(|\Psi'(1-h)|\ge c h^3\) for all sufficiently small \(h>0\), \(c>0\). Let \(H_0\) be a continuously differentiable probability density with
\[
 \sum_{\ell\in\mathbb Z^3}\sup_{|y-\ell|\le\sqrt3,\,v\in\mathbb R^3}
 e^{2\beta |v|^2}(|H_0|+|\nabla_y H_0|)(y,v)<∞
\]
for some \(\beta>0\). Suppose the unit-range Boltzmann equation with the scattering of \(\Psi\) has a classical probability solution \(H\) from \(H_0\) on \([0,S]\) with bounded \(e^{2\beta |v|^2}H\). Use activity \(\mu=\varepsilon^{-2}\) and give the sector of \(m\ge0\) labelled points density
\[
 \frac1{\mathcal Z}\frac{\mu^m}{m!}\prod_{i=1}^m H_0(y_i,v_i)
 \prod_{i<j}{\bf1}_{|y_i-y_j|>\varepsilon}
\]
with the single normalizer \(\mathcal Z\) for all sectors. Evolve by the Newtonian pair potential \(\Psi(|y|/\varepsilon)\). The expectation of the ordered distinct \(k\)-tuple counting measure divided by \(\mu^k\) converges in variation to \(H^{\otimes k}\), uniformly on \([0,S]\) for each fixed \(k\).

For the flux convention, projection of the incoming hemisphere onto the impact disk has area element \(|n\cdot\nu|\,d\nu\) for surface normal \(\nu\) and incoming unit velocity \(n\). Thus the positive normal-speed factor in [1, (1.13)] gives \(g\,d^2 b\) with the appropriate sign of the normal. Reflection of the relative velocity across the plane perpendicular to the line of apsides is precisely the two-body outgoing velocity by time reversal and reflection symmetry of the central orbit. Either azimuth orientation gives (2.3). In [2] this impact-disk formulation is explicit. Only the stated fixed-potential conclusion of either reference is required.

Fix \(R<∞\), \(R\ge1\). Set
\[
 \Psi(r)=\Phi_R(Rr),\quad y=x/R,\quad s=t/R,\quad
 H(s,y,v)=R^3 f_R(Rs,Ry,v).
\]
The inequalities in §2 imply the hypotheses on \(\Psi\), with the boundary derivative constant allowed to depend on \(R\). Its stability constant for [2] is zero by nonnegativity. Under this change velocities are unchanged, the pair force in the \(y,s\) coordinates is that of \(\Psi(|y|/\varepsilon)\), and the impact radius in the unit disk is \(b/R\) for the impact radius \(b\) of \(\Phi_R\). Indeed rescaling both length and time by \(R\) in the relative equation preserves the scattering directions. Consequently
\[
 Q_\Psi(H,H)(s,y,v)=R^6 R^{-2} Q_R(f_R,f_R)(Rs,Ry,v).
\]
This is exactly the factor \(R^4\) on the transport side. Section 4 gives the kinetic hypotheses with \(S=T/R\) and sufficiently small \(\beta>0\), including initial summability because of the Gaussian in \(Ry\) for the density and its gradient.

Returning to \(x,t\), write \(M\) for the random particle count, \(z_i=(x_i,v_i)\), \(a=R\varepsilon\), and \(G_k(t)\) for the scaled factorial measure. We obtain
\[
 \begin{split}
 d\mathbb P(M=m,Z_m)&=\frac{\mu^m}{m!\mathcal Z}
       \prod_i f_0(z_i)\prod_{i<j}{\bf1}_{|x_i-x_j|>a}\,dZ_m,\\
 G_k(t)&=\mu^{-k}\mathbb E\sum_{i_1,\ldots,i_k}^{\rm distinct}
                 \delta_{(z_{i_1}(t),\ldots,z_{i_k}(t))},\\
 \sup_{0\le t\le T}\|G_k(t)-f_R(t)^{\otimes k}\|&\longrightarrow0
                  \qquad(\varepsilon\downarrow0,\ R\text{ fixed}).
 \end{split} \tag{5.1}
\]
The particle potential here is \(\Phi_R(|x|/\varepsilon)\). For any finite particle count the flow is global on the open set of distinct positions. Nonnegative potential energy bounds the speeds by the conserved energy, and divergence of each pair potential at zero prevents collisions. The twice continuously differentiable potential off the origin gives a unique continuously differentiable flow with differentiable inverse. In particular it transports densities to densities.

## 6. Preparing exactly \(N\) particles

Fix \(R\) sufficiently large as specified below. In (5.1) set
\[
 D_N=N^{7/8},\qquad \mu=N-D_N,\qquad \varepsilon=\mu^{-1/2}.
\]
We concentrate the count and total initial quadratic weight, complete each retained sample to \(N\) points and remove its auxiliary labelling.

**Concentration.** Removing \(j\) distinguished labels in the sector sum gives
\[
 G_j(0,Z_j)=\prod_{i=1}^j f_0(z_i)
 \prod_{1\le i<l\le j}{\bf1}_{|x_i-x_l|>a}
 \,\mathbb P\{\text{an independent cloud avoids all }B(x_i,a)\}
 \le f_0^{\otimes j}(Z_j). \tag{6.1}
\]
Boundary spheres are null. Indeed the ordered choice cancels \(m!/(m-j)!\), leaving the original normalized sector sum for the remaining cloud with the added avoidance condition. In particular
\(\mathbb E(M)_j\le\mu^j\), where \((m)_j=m(m-1)\cdots(m-j+1)\) and \((m)_0=1\).
For \(j=1\) the probability of a hit is at most its expected count, at most
\(\mu\|\int f_0(\cdot,v)\,dv\|_{\sup}\,4\pi a^3/3\) by (6.1). Hence
\[
 0\le\mu-\mathbb EM\le C\mu^2a^3,\quad
 \mathbb E(M-\mu)^2\le\mu+2\mu(\mu-\mathbb EM)
                    \le\mu+C R^3\mu^{3/2}.
\]
This is \(o(D_N^2)\) at fixed \(R\). For \(Y=\sum_{i=1}^M W(z_i(0))\),
\(Y/\mu\) tends in mean square to \(m_W=\int W f_0\). Indeed its first moment is \(\int W G_1(0)\), and its second is
\(\mu^{-1}\int W^2G_1(0)+\int (W\otimes W)G_2(0)\).
Use (5.1) at zero for bounded truncations and (6.1) for the tails. Thus with a fixed \(K>m_W+1\),
\[
 E=\{|M-\mu|\le D_N,\ Y\le KN\},\qquad p=\mathbb P(E)\to1.
\]
On \(E\), \(0\le N-M\le 2D_N\). Denote by \(G_k^E\) the factorial measure with the same scaling conditioned on \(E\). Uniformly in time,
\[
 \|G_k^E-G_k\|
 \le (p^{-1}-1)\mathbb E[(M)_k/\mu^k]
       +\mathbb E[{\bf1}_{E^c}(M)_k/\mu^k]=o(1).
 \tag{6.2}
\]
The second term tends to zero by Cauchy–Schwarz since \(\mathbb E M^{2k}=O_k(\mu^{2k})\) by expanding powers into falling factorials and using (6.1).

**Completion.** Given the retained initial configuration, compute its deterministic \(M\)-body trajectories on \([0,T]\). Successively draw \(N-M\) extra initial points from the uniform law on
\(\{|x|\le R,\ |v|\le1\}\), conditioned at each draw on
\[
 |x+tv-x_i(t)|>a,\qquad 0\le t\le T
 \tag{6.2b}
\]
for every existing trajectory, including the earlier added straight lines. This is measurable by continuous dependence and compactness of the time interval.

For each proposed \(v\), the forbidden positions for one path lie in the tube of radius \(a\) around \(x_i(t)-tv\). A curve of length \(l\) has such tube volume at most \(C(a^3+a^2 l)\), by covering with balls of radius \(2a\) at arclength increments \(a\). For the original paths the total squared speed at any time is at most \(KN\), by initial exclusion and energy conservation. The added paths have speed at most one. Thus the sum of the curve lengths is at most \(TN(\sqrt K+2)\), by Cauchy–Schwarz. For large \(N\) with \(\mu\ge N/2\) and \(a\le1\), the total forbidden volume is at most
\[
 C_{K,T}N(a^3+a^2)\le C'_{K,T}R^2 .
\]
Choose \(R_0\ge1\) large enough that this bound is less than half the volume of the radius \(R\) ball for \(R\ge R_0\). Every conditional density is then bounded by
\[
 B_R(x,v)=C_0 R^{-3}{\bf1}_{|x|\le R,\,|v|\le1}
 \tag{6.4}
\]
with an absolute \(C_0\). By (6.2b) and uniqueness the combined trajectories are the exact \(N\)-particle trajectories under the same force for every pair. This procedure specifies an initial law, with no subsequent particle injection or alteration of the force.

Apply a uniform random permutation to all \(N\) labels, and denote the resulting initial law by \(P^*_{N,R}\). It is absolutely continuous since every constituent sampling step has a density. Among ordered \(k\)-tuples, the contribution from the original particles to its time-\(t\) marginal is exactly
\(\mu^k G_k^E(t)/(N)_k\).
The remaining positive measure has mass at most \(2kD_N/N\), by the union bound. Since \(\mu^k/(N)_k\to1\) for fixed \(k\), (5.1) and (6.2) give
\[
 \sup_{0\le t\le T}\|(P^*_{N,R})^{(k)}(t)-f_R(t)^{\otimes k}\|\to0
 \quad\text{for each fixed }R\ge R_0. \tag{6.5}
\]

**Gaussian control.** Conditional on the original sample, any specified subset of added labels has joint density bounded by the product of (6.4). Integrate in reverse sampling order, replacing the conditional density of each selected label by its bound and integrating each omitted one with mass one. For a given subset \(I\subset\{1,\ldots,k\}\) of slots for original particles there are at most \((2D_N)^{k-|I|}\) ordered assignments of added labels. For the original slots use (6.1) divided by \(p\) to bound their conditional scaled factorial density. Summing over subsets yields
\[
 (P^*_{N,R})^{(k)}(0,Z_k)
 \le\frac{1}{p(N)_k}
 \prod_{i=1}^k\left(\mu f_0(z_i)+2D_N B_R(z_i)\right).
\]
For \(k\le N\), \((N)_k\ge (N/e)^k\) since the geometric mean of the \(k\) largest integers up to \(N\) is at least that of all \(N\), and \(\log N!\ge\int_1^N\log x\,dx\). Impose \(R^2\le(\log N)/16\) and \(p\ge1/2\). On the support of \(B_R\), \(W\le R^2+1\), so
\(N^{-1/8}B_R\le C e^{-W}\). The desired bound follows with exponent \(r\) and constants independent of \(k,N,R\).

**Smoothing.** The initial law is supported in a bounded region for fixed \(N,R\) by \(E\) and the proposal balls. Its pair distances exceed \(a\) almost surely. First condition on all distances exceeding \(a+\eta\), choosing \(\eta>0\) small enough that the discarded mass is at most \(1/(4N)\), by continuity of probability from below. Then convolve with a product of identical smooth probability kernels supported in six-dimensional balls of radius \(\delta<\min(1,\eta/4)\). By continuity of translations in integrated absolute value, we may take \(\delta\) small enough that convolution changes the full law by at most \(1/(2N)\) in variation. The resulting symmetric law \(P_{N,R}\) is smooth, compactly supported inside \(\{|x_i-x_j|>a\text{ for every pair}\}\), and within \(1/N\) in variation of \(P^*_{N,R}\). Conditioning costs at most a factor two in the Gaussian bound. Convolution preserves that bound with exponent \(r/2\) and enlarged base constant since \(W(z-w)\ge W(z)/2-1\) for \(|w|\le1\). Variation contracts under the deterministic flow and projection onto any labels. Thus (6.5) holds also for \(P_{N,R}\), regardless of how closely the individual mollified trajectories track the originals.

## 7. One scaling for all marginals

Take \(R^{[j]}=R_0+j\) for integers \(j\ge1\). Choose strictly increasing integers \(N_j\ge j\) so large that for **every** \(N\ge N_j\) at the fixed radius \(R=R^{[j]}\) the conditions in §6 hold, including \(p\ge1/2\), \(R^2\le(\log N)/16\), and
\[
 \max_{1\le k\le j}\sup_{0\le t\le T}
 \|P_{N,R}^{(k)}(t)-f_R(t)^{\otimes k}\|\le 1/j .
\]
This uses finitely many fixed-order limits at each step. For \(N_j\le N<N_{j+1}\) use \(R_N=R^{[j]}\) and \(P_N=P_{N,R_N}\). For the finitely many earlier indices take any positive scales and symmetric smooth compactly supported separated data, enlarging the base constant if needed. Then \(R_N\to∞\), \(N\varepsilon_N^2\to1\), and \(N(R_N\varepsilon_N)^3=O((\log N)^{3/2}/\sqrt N)\).
For fixed \(k\) and \(j\ge k\), the error in (1.1) is at most
\[
 1/j + k\sup_{0\le t\le T}\|f_{R^{[j]}}(t)-f_∞(t)\| ,
\]
by telescoping the probability tensor products. This goes to zero by (4.2). Variation contraction also proves the claimed perturbation stability. This proves the theorem. \(\square\)

## 8. Exact scaling and compactly supported limiting data

Two refinements can be made simultaneously.

**Exact scaling.** In the construction let \(c_N=\sqrt{\mu_N/N}\) and transform every particle by
\[
 \bar x_i(t)=c_N x_i(t/c_N),\qquad \bar v_i(t)=v_i(t/c_N).
\]
The new pair potential is exactly \(\Phi_{R_N}(|\bar x|/\bar\varepsilon_N)\) with \(\bar\varepsilon_N=c_N\varepsilon_N=N^{-1/2}\), by the chain rule. The new initial density retains its smoothness, compact support, symmetry and marginal Gaussian bounds, since \(c_N\to1\) and the inverse spatial Jacobian per particle is \(c_N^{-3}\). Pair exclusion is at the new scale. For \(0\le t\le T/2\) and sufficiently large \(N\), comparison first with the dilated \(f(t/c_N)^{\otimes k}\) costs at most the error in (1.1). Its distance to \(f(t)^{\otimes k}\) tends to zero uniformly, by uniform time continuity of \(f\) in variation and strong continuity of the mass-preserving spatial dilations on integrable densities. The latter follows by approximation with continuous compactly supported functions and the isometry property, uniformly on the compact image of \([0,T]\) by a finite net. This proves (1.1) with exact scaling on the shorter interval.

**Gevrey data.** The theorem, including the preceding refinement, also holds with (3.1) replaced by
\[
 \|F\|_{\rho,\gamma}=
 \sum_\alpha w_\rho(\alpha)\sup e^{\rho W}|\partial^\alpha F|,
 \quad w_\rho(\alpha)=
 \frac{\rho^{|\alpha|}}{\alpha! (|\alpha|!)^{\gamma-1}},
 \qquad 1\le\gamma\le7/6. \tag{8.1}
\]
Here are the changes in the proof. The chain rule for transport preserves total derivative order, so the extra factorial does not alter (3.2). In the collision estimate the terms from the product rule satisfy
\[
 \binom{\alpha+\beta}{\alpha}w_a(\alpha+\beta)
 \le w_a(\alpha)w_a(\beta)
\]
by supermultiplicativity of the factorial. For one additional derivative the ratio \(w_a(\alpha)/w_d(\alpha+e_j)\), with \(m=|\alpha|+1\), is at most \(m^\gamma a^{m-1}/d^m\). This is bounded by \(C_\gamma(d-a)^{-\gamma}\), since, writing \(h=1-a/d\), one has
\(m^\gamma(1-h)^{m-1}\le e h^{-\gamma}\sup_{y\ge0}y^\gamma e^{-y}\)
and \(d^{\gamma-1}\le1\). Hence the power of \(\delta^{-1}\) in (3.3) becomes
\[
 (\gamma+1/2)\lambda\le (7/6+1/2)\,3/5=1.
\]
The convergence with a reserved gap in §3 is unchanged. This gives exactly (4.3) with a possibly larger constant. The derivative tail argument uses only the ratio of weights at two radii for the same derivative, still a geometric factor. All other arguments in §§4–7 use the resulting bounds or finitely many fixed derivatives and therefore apply.

For an explicit compact example let
\[
 b_0(y)=
 \begin{cases}
 \exp(-(1-y^2)^{-6}),& |y|<1,\\
 0,& |y|\ge1.
 \end{cases}
\]
For real \(|y|<1\), put \(u=1-y^2\). On the complex disk of radius \(cu\) about \(y\) the ratio \((1-z^2)/u\) is within \(3c\) of 1, so the real part of its inverse sixth power is at least \(1/2\) for sufficiently small fixed \(c>0\). Cauchy's estimate bounds the \(m\)-th derivative by
\(m!(cu)^{-m}\exp(-u^{-6}/2)\).
All derivatives extend by zero. Maximizing in \(u\) and using \(m!\ge(m/e)^m\) gives the bound \(C^{m+1}(m!)^{7/6}\). The normalized product of this bump in the six coordinates consequently satisfies (8.1) for \(\gamma=7/6\) and small \(\rho\), since \(\alpha!\le|\alpha|!\) and the support is bounded.

At \(x=0,\ v=(a,0,0)\) for \(1<a<\sqrt 2\), the loss product vanishes. At \(v_*=-v\), choose the deflection giving \(n_\theta=(1,1,0)/\sqrt 2\), possible by §2. Both outgoing velocities are strictly inside the velocity cube. The gain product remains positive on an open set of partner velocities and impact parameters, so \(Q(f_0,f_0)(0,v)>0\). This gives compactly supported data with genuine collision dynamics.


## References

[1] Y. Deng, N. Jiang and Y. Wu, *Long time derivation of the Boltzmann equation from dynamics of short-range potentials*, 2026. [arXiv:2611.20208v1](https://arxiv.org/pdf/2611.20208v1), pp. 2–6.

[2] *The Boltzmann–Grad limit for stable radial potentials on regular kinetic intervals* (23 September 2026; verified PDF SHA-256 `dce9fe5976f17b8953a134a43868b1d12c988093963472be3ac5f31e9cac2066`).
