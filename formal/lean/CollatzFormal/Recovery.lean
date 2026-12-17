import CollatzFormal.Relative

namespace Collatz.R32

def den (x N : ℕ) := N / x.gcd N

theorem half {x N : ℕ} (o : Odd N) (e : Even x) :
    (x/2).gcd N = x.gcd N := by
  obtain ⟨y,rfl⟩ := e
  rw [← two_mul,Nat.mul_div_cancel_left _ (by decide : 0 < 2),
    (Nat.coprime_two_left.mpr o).gcd_mul_left_cancel]

theorem triple {N : ℕ} (cp : Nat.Coprime 3 N) (x : ℕ) :
    Nat.gcd (3*x) N = x.gcd N := cp.gcd_mul_left_cancel _

theorem loss (N : ℕ) : Nat.gcd (3*N+1) N = 1 := by
  rw [Nat.gcd_comm,Nat.gcd_mul_right_add_right,Nat.gcd_one_right]

theorem adjacent (x : ℕ) : x.Coprime (U x) := by
  have h : Nat.Coprime (2^v x*U x) x := by
    rw [exactStep]; exact loss x
  exact h.symm.of_dvd_right (dvd_mul_left _ _)

theorem localProduct {x y : ℕ} (cp : x.Coprime y) (N : ℕ) :
    (x.gcd N).Coprime (y.gcd N) ∧ x.gcd N * y.gcd N ∣ N := by
  have c := (cp.of_dvd_left (Nat.gcd_dvd_left x N)).of_dvd_right (Nat.gcd_dvd_left y N)
  exact ⟨c,c.mul_dvd_of_dvd_of_dvd (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_right _ _)⟩

theorem cycleNeighbors {w : Word} (c : Cycle w) (i N : ℕ) :
    (c.x i).Coprime (c.x (i+1)) ∧
    ((c.x i).gcd N).Coprime ((c.x (i+1)).gcd N) ∧
    (c.x i).gcd N * (c.x (i+1)).gcd N ∣ N := by
  rw [(uniqueStep (c.odd _) (c.step i)).2]
  exact ⟨adjacent _,localProduct (adjacent _) _⟩

theorem transport {N x a P t : ℕ} (o : Odd N) (e : 2^a*x = t*N+P) :
    x.gcd N = P.gcd N := by
  rw [← ((Nat.coprime_two_left.mpr o).pow_left a).gcd_mul_left_cancel x,e,
    Nat.gcd_comm,Nat.gcd_mul_right_add_right,Nat.gcd_comm]

theorem prefixGcd {N : ℕ} (o : Odd N) (k : ℕ) :
    (U^[k] N).gcd N = (orbitOffset N k).gcd N := transport o (relPath N k)

theorem primePower {N p : ℕ} (o : Odd N) (k j : ℕ) (h : p^j ∣ N) :
    p^j ∣ U^[k] N ↔ p^j ∣ orbitOffset N k := by
  have eq (z : ℕ) : p^j ∣ z ↔ p^j ∣ z.gcd N :=
    ⟨fun d => Nat.dvd_gcd d h,fun d => d.trans (Nat.gcd_dvd_left _ _)⟩
  rw [eq (U^[k] N),prefixGcd o,← eq]

theorem full {N : ℕ} (o : Odd N) (k : ℕ) :
    N ∣ U^[k] N ↔ N ∣ orbitOffset N k := by
  simpa using primePower (p := N) o k 1 (by simp)

theorem denStep {N : ℕ} (o : Odd N) (k : ℕ) :
    den (U^[k] N) N = den (orbitOffset N k) N := by
  simp only [den,prefixGcd o]

theorem cut {x y a b P Q t u : ℕ} (ox : Odd x) (oy : Odd y)
    (e : 2^a*y = t*x+P) (f : 2^b*x = u*y+Q) :
    P.gcd x = Q.gcd y := by
  rw [← transport ox e,← transport oy f,Nat.gcd_comm]

theorem cycleCut {w : Word} (c : Cycle w) (i j : ℕ) (hj : j ≤ w.k) :
    (B (w.rot i) j).gcd (c.x i) =
      (B (w.rot (i+j)) (w.k-j)).gcd (c.x (i+j)) := by
  have path (b t : ℕ) :
      2^S (w.rot b) t * c.x (b+t) = 3^t*c.x b + B (w.rot b) t := by
    simpa using openPath (w.rot b) (fun n => c.x (b+n)) t
      (fun n _ => by simpa [Word.rot,Nat.add_assoc] using c.step (b+n))
  have e := path (i+j) (w.k-j)
  rw [Nat.add_assoc,Nat.add_sub_of_le hj,c.per] at e
  exact cut (c.odd _) (c.odd _) (path i j) e

theorem noPure (k a : ℕ) (ha : 0 < a) : 3^k ≠ (2:ℕ)^a := by
  intro eq
  have h : Odd ((3:ℕ)^k) := Odd.pow (by decide : Odd (3:ℕ))
  rw [eq] at h
  have e : Even ((2:ℕ)^a) := even_two.pow_of_ne_zero ha.ne'
  exact (Nat.not_even_iff_odd.mpr h) e

theorem positive (a : ℕ → ℕ) (k : ℕ) (hk : k > 0) : 0 < B a k := by
  cases k with
  | zero => omega
  | succ k => rw [B]; positivity

theorem excess {N : ℕ} (k : ℕ) (hk : 0 < k) :
    0 < (U^[k] N : ℚ) - (3:ℚ)^k*N/2^budgetAt N k := by
  have e := relPath N k
  have h : 0 < orbitOffset N k := positive _ _ hk
  rw [sub_pos,div_lt_iff₀ (by positivity),mul_comm (U^[k] N : ℚ)]
  exact_mod_cast (show 3^k*N < 2^budgetAt N k*U^[k] N by omega)

set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem hit31 : C^[20] 31 = 10*31 ∧ C^[21] 31 = 5*31 ∧
    (∀ i : Fin 91, 31 ≤ C^[i.val] 31) ∧ C^[91] 31 < 31 ∧
    (∀ i : Fin 19, ¬ 31 ∣ C^[i.val+1] 31) := by
  decide +kernel

set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem hit671 : C^[54] 671 = 44*671 ∧ C^[56] 671 = 11*671 ∧
    (∀ i : Fin 63, 671 ≤ C^[i.val] 671) ∧ C^[63] 671 < 671 ∧
    (∀ i : Fin 53, ¬ 671 ∣ C^[i.val+1] 671) := by
  decide +kernel

theorem gapGcd {N x y a P t : ℕ} (o : Odd N)
    (e : 2^a*x = t*N+P) (xy : N+y = x) : y.gcd N = P.gcd N := by
  rw [← transport o e,← xy,add_comm N y,Nat.gcd_add_self_left]

theorem scaled {q N x a P t : ℕ} (o : Odd N) (cp : q.Coprime N)
    (e : 2^a*x = t*N+q*P) : x.gcd N = P.gcd N := by
  rw [transport o e,cp.gcd_mul_left_cancel]

theorem multiple {N x m a P t : ℕ} (hn : 0 < N)
    (e : 2^a*x = t*N+P) (h : x=m*N) : P = (2^a*m-t)*N ∧ t ≤ 2^a*m := by
  rw [h,← mul_assoc] at e
  have le : t ≤ 2^a*m := (Nat.mul_le_mul_right_iff hn).mp (by omega)
  rw [Nat.sub_mul]
  exact ⟨by omega,le⟩

theorem internal {N m a y : ℕ} (hn : 0 < N) (o : Odd (m*N))
    (st : 2^a*(m*N) = 3*y+1) (lt : N < m*N) : 5*N ≤ m*N := by
  have h : 1 < m := (Nat.mul_lt_mul_right hn).mp (by simpa using lt)
  have om := (Nat.odd_mul.mp o).1
  have ne : m ≠ 3 := by
    intro he
    rw [he,mul_left_comm] at st
    omega
  apply Nat.mul_le_mul_right
  rw [Nat.odd_iff] at om
  omega

theorem chain {u d b f g h a : ℤ}
    (l : u+d = 4*a) (r : d+4*b = 6*a) (l' : 6*b+f = 4*g)
    (r' : f+4*h = 6*g) : 4*b = u+2*a ∧ 4*h = 6*b+2*g := by omega

theorem uniqueLift {lo hi d e m : ℤ} (w : hi-lo < m) (dl : lo ≤ d) (dh : d ≤ hi)
    (el : lo ≤ e) (eh : e ≤ hi) (eq : m ∣ d-e) : d=e := by
  obtain ⟨q,hq⟩ := eq
  rcases lt_trichotomy q 0 with h|h|h
  · have := mul_le_mul_of_nonneg_left (show q ≤ -1 by omega) (show 0 ≤ m by omega)
    nlinarith
  · rw [h,mul_zero] at hq; omega
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ q by omega) (show 0 ≤ m by omega)
    nlinarith

theorem lock200 {d b f h : ℤ}
    (ob : Odd b) (oh : Odd h)
    (first : 18954+d = 4676 ∨ 18954+d = 4844)
    (next : 2*(d+4*b) = 3*(18954+d))
    (second : 6*b+f = 7820)
    (last : 2*(f+4*h) = 3*(6*b+f)) : False := by
  obtain ⟨i,hi⟩ := ob
  obtain ⟨j,hj⟩ := oh
  omega

theorem chordTest {x y N a b X Y t v : ℕ} (o : Odd N)
    (sx : 2^a*x = t*N+X) (sy : 2^b*y = v*N+Y)
    {d z u w : ℕ} (dy : x+d=y)
    (offset : 2^a*Y+u*N = 2^b*X+z+w*N) :
    d.gcd N = z.gcd N := by
  have e : 2^(a+b)*d+(2^b*t+u)*N = (2^a*v+w)*N+z := by
    have e1 := congrArg (fun r => 2^b*r) sx
    have e2 := congrArg (fun r => 2^a*r) sy
    rw [← dy] at e2
    rw [pow_add]
    nlinarith only [e1,e2,offset]
  have h := congrArg (fun r => Nat.gcd N r) e
  simp only [Nat.gcd_add_mul_right_right, Nat.gcd_mul_right_add_right] at h
  rw [Nat.gcd_comm N,((Nat.coprime_two_left.mpr o).pow_left (a+b)).gcd_mul_left_cancel,
    Nat.gcd_comm N] at h
  exact h

theorem firstLoss (N : ℕ) :
    (U N).gcd N = 1 ∧ den (U N) N = N := by
  have e : (U N).gcd N = 1 := adjacent N |>.symm
  exact ⟨e,by simp [den,e]⟩

theorem pRecover {p x a y : ℕ} (op : Odd p) (e : 2^a*y=3*x+1) :
    p ∣ y ↔ p ∣ 3*x+1 := by
  rw [← e]
  exact ⟨fun h => dvd_mul_of_dvd_right h _,((Nat.coprime_two_right.mpr op).pow_right a).dvd_of_dvd_mul_left⟩

theorem pLost {p x y a : ℕ} (hp : 1 < p) (hx : p ∣ x) (e : 2^a*y=3*x+1) :
    ¬ p ∣ y := by
  intro hy
  have h := dvd_mul_of_dvd_right hy (2^a)
  rw [e] at h
  have h1 := (Nat.dvd_add_iff_right (dvd_mul_of_dvd_right hx 3)).mpr h
  exact hp.not_ge (Nat.le_of_dvd (by decide) h1)

theorem accumulated (a : ℕ → ℕ) (k : ℕ) :
    (B a (k+1):ℚ)/2^S a (k+1) =
      (3*((B a k:ℚ)/2^S a k)+1)/2^a k := by
  rw [B,show S a (k+1) = S a k+a k from Finset.sum_range_succ a _,pow_add]
  push_cast
  field_simp

theorem relativeStrict (a : ℕ → ℕ) {N : ℕ} (hn : 0 < N) (k : ℕ) :
    (B a k:ℚ)/(3^k*N) < (B a (k+1):ℚ)/(3^(k+1)*N) := by
  rw [B,pow_succ]
  push_cast
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  have pos : (0:ℚ) < 2^S a k * (3^k*N : ℚ) := by positivity
  linarith

theorem scaledAdjacent {q x y a : ℕ} (cop : q.Coprime x)
    (st : 2^a*y=3*x+q) : y.Coprime x := by
  have h : (2^a*y).Coprime x := by
    rw [Nat.Coprime,st,Nat.gcd_comm,Nat.gcd_mul_right_add_right]
    exact cop.symm
  exact h.of_dvd_left (dvd_mul_left _ _)

theorem weakCounter : 4 > (2:ℕ) ∧ C^[3] 4 = 4 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem lockIntervals {d b f h a g : ℤ}
    (ob : Odd b) (oh : Odd h) (oa : Odd a) (og : Odd g)
    (u : 18954+d = 4*a) (r : d+4*b = 6*a)
    (v : 6*b+f = 4*g) (s : f+4*h = 6*g)
    (lo : 4541 ≤ 4*a) (hi : 4*a ≤ 4959)
    (lo' : 7662 ≤ 4*g) (hi' : 4*g ≤ 8369)
    (m : 4*a % 3 = 2) (m' : 4*g % 3 = 2)
    (p : 7 ∣ 4*a) (q : 23 ∣ 4*g) : False := by
  obtain ⟨i,hi1⟩ := oa
  obtain ⟨j,hj1⟩ := og
  obtain ⟨t,ht⟩ := p
  obtain ⟨z,hz⟩ := q
  have ea : 4*a = 4676 ∨ 4*a = 4844 := by
    have em : a % 3 = 2 := by omega
    have h1 : 7 ∣ a := by
      exact ⟨2*t-a,by omega⟩
    obtain ⟨l,hl⟩ := h1
    have odd : l = 2*(i-3*l)+1 := by linarith
    have e : 4*a = 2+3*(4*a/3) := by omega
    have eq : l = 2+3*(4*a/3-9*l) := by linarith
    have h2 : l = 6*((i-3*l)-(4*a/3-9*l)-1)+5 := by linarith
    omega
  have eg : 4*g = 7820 := by
    have h1 : 23 ∣ g := by
      exact ⟨6*z-g,by omega⟩
    obtain ⟨l,hl⟩ := h1
    have odd : l = 2*(j-11*l)+1 := by linarith
    have e : 4*g = 2+3*(4*g/3) := by omega
    have eq : l = 1+3*(1+2*(4*g/3)-61*l) := by linarith
    have h2 : l = 6*((j-11*l)-(1+2*(4*g/3)-61*l))+1 := by linarith
    omega
  exact lock200 (d := d) (f := f) ob oh (by omega) (by omega) (by omega) (by omega)

-- Integer defect trapped in the open interval between the two nonzero grid points.
theorem defectPin {x y c m : ℤ} {T U rho : ℚ}
    (cp : 0 < c) (step : c*U = 3*T)
    (lo : T ≤ x) (hi : (x:ℚ) ≤ rho*T)
    (lo' : U ≤ y) (hi' : (y:ℚ) ≤ rho*U)
    (small : (rho-1)*U+1/(c:ℚ) < 6*m)
    (grid : 6*c*m ∣ c*y-3*x-1) : c*y = 3*x+1 := by
  have pos : (0:ℚ) < c := by exact_mod_cast cp
  have lim := (mul_lt_mul_of_pos_left small pos)
  rw [mul_add,← mul_div_assoc,mul_one,div_self pos.ne'] at lim
  have eq : (c:ℚ)*(rho*U) = 3*(rho*T) := by
    rw [mul_left_comm,step]; ring
  have dif : (c:ℚ)*((rho-1)*U) = 3*(rho*T)-3*T := by rw [sub_mul,one_mul,mul_sub,eq,step]
  rw [dif] at lim
  have hiY := mul_le_mul_of_nonneg_left hi' pos.le
  have loY := mul_le_mul_of_nonneg_left lo' pos.le
  have lower : -(6*c*m) < c*y-3*x-1 := by
    exact_mod_cast (show -(6*(c:ℚ)*m) < c*y-3*x-1 by linarith)
  have upper : c*y-3*x-1 < 6*c*m := by
    exact_mod_cast (show (c:ℚ)*y-3*x-1 < 6*c*m by linarith)
  obtain ⟨q,hq⟩ := grid
  have mp : 0 ≤ 6*c*m := by omega
  rcases lt_trichotomy q 0 with h|h|h
  · have := mul_le_mul_of_nonneg_left (show q ≤ -1 by omega) mp
    nlinarith
  · rw [h,mul_zero] at hq; omega
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ q by omega) mp
    nlinarith

theorem transfer {c x y x' y' : ℤ} (e : c*y = 3*x+1)
    (chord : c*(y'-y) = 3*(x'-x)) : c*y' = 3*x'+1 := by linarith

def weightAtDepth (a : ℕ → ℕ) (b : ℕ) : ℕ → ℤ
  | 0 => 0
  | i+1 => 3*weightAtDepth a b i + if a i = b then 2^S a i else 0

theorem partialPath (a : ℕ → ℕ) (x : ℕ → ℤ) (b k : ℕ) (e : ℤ)
    (step : ∀ i < k, 2^a i*x (i+1) = 3*x i+1+(if a i=b then e else 0)) :
    2^S a k*x k = 3^k*x 0+(B a k:ℤ)+weightAtDepth a b k*e := by
  induction k with
  | zero => simp [S,B,weightAtDepth]
  | succ i ih =>
    have h := ih (fun j hj => step j (by omega))
    rw [show S a (i+1) = S a i+a i from Finset.sum_range_succ a _,pow_add,
      mul_assoc,step i (by omega),B,weightAtDepth,pow_succ 3]
    push_cast
    split <;> nlinarith only [h]

theorem partial200 {N P G W e : ℤ} (pos : 0 < N) (cap : N ≤ 9266)
    (balance : G*N = P+W*e) (wp : 242789 ∣ W)
    (gp : 242789 ∣ G-9739) (pp : 242789 ∣ P-226755) : False := by
  obtain ⟨w,hw⟩ := wp
  obtain ⟨g,hg⟩ := gp
  obtain ⟨p,hp⟩ := pp
  have eq : G=9739+242789*g := by omega
  have eq' : P=226755+242789*p := by omega
  rw [eq,eq',hw] at balance
  have dv : 242789 ∣ N-223093 := by
    refine ⟨154663*(p+w*e-g*N)+144448-6204*N,?_⟩
    linarith only [balance]
  obtain ⟨z,hz⟩ := dv
  omega

end Collatz.R32
