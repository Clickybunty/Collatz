import CollatzFormal.Memory37
import CollatzFormal.Table37

namespace Collatz.R37.H29
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

-- Fuel exceeds the entire depth sum. A saturated depth cannot be used.
def valuation : ℕ → ℕ → ℕ
  | 0,_ => 0
  | f+1,x => if x%2=0 then valuation f (x/2)+1 else 0
def depth (x : ℕ) := valuation 48 (3*x+1)
def go (x : ℕ) := (3*x+1)/2^depth x

-- Interior starts at 3. At offset i we choose the depth of position 3+i.
-- S = total available interior exponent. z=0 disables the rear envelope.
def dead (n p z S : ℕ) : ℕ → ℕ → ℕ → List ℕ → ℕ → List ℕ → Bool
  | 0,_,_,_,_,_ => false
  | fuel+1,i,s,X,a,P =>
    if s+(23-i)>S then true else
    let t := 23-i
    let r := 3*n+1
    let l := max (n+2) (Data.up (p*3^i) (2^s))
    let u := p*r^i/(n^i*2^s)
    let F := z*2^(S-s)
    let L := if z=0 then l else max l (Data.up (F*n^t) (r^t))
    let U := if z=0 then u else min u (F/3^t)
    if U<L then true else
    X.all fun x =>
      let y := go x
      if y<L || U<y then true else
      let b := depth y
      let m := 6*2^b
      let Y := (List.range' (L+(y-L)%m) ((U-(L+(y-L)%m))/m+1) m)
      if a=depth x && !(P.any fun u => X.contains (go u) && Y.contains (go (go u))) then true
      else dead n p z S fuel (i+1) (s+b) Y (depth x) X

-- Here a is the depth BEFORE the X-list. Compare it to the depth of X.
def back (n p : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0,z,S =>
    if p*3^23>z*2^S || n^23*(z*2^S)>p*(3*n+1)^23 then true
    else dead n p z S 22 1 (depth p) [p] 0 []
  | f+1,z,S =>
    (List.range' 1 (S-(23+f))).all fun a =>
      let v := z*2^a-1
      if v%3 != 0 || v/3≤n || v/3%3=0 then true
      else back n p f (v/3) (S-a)

def row (n A : ℕ) : Bool :=
  if n%3=0 || (3*n+1)^29 < 2^A*n^29 then true else
  let x := go n
  let y := go x
  let p := go y
  let s := depth n+depth x+depth y
  if x≤n || y≤n || p≤n || A<s+26 then true
  else dead n p 0 (A-s-3) 18 1 (depth p) [p] 0 [] ||
       back n p 3 n (A-s)

theorem rows : (List.range' 7 95 4).all (fun n => row n 46 && row n 47) = true := by
  decide +kernel

theorem allRows (n A : ℕ) (hn : 7 ≤ n) (phase : n%4=3)
    (low : 3^29 < 2^A) (high : n^29*2^A ≤ (3*n+1)^29) : row n A=true := by
  have lt : A < 48 := by
    by_contra! h
    have a := Nat.pow_le_pow_left (show 7*(3*n+1) ≤ n*22 by omega) 29
    rw [mul_pow,mul_pow] at a
    have b := Nat.mul_le_mul_left (7^29) ((Nat.mul_le_mul_left (n^29)
      (Nat.pow_le_pow_right (by decide : 0 < 2) h)).trans high)
    have p := Nat.mul_lt_mul_of_pos_left
      (show 22^29 < 7^29*2^48 by decide +kernel) (show 0<n^29 by positivity)
    apply (not_lt_of_ge (b.trans a))
    convert p using 1
    ring
  obtain ⟨le,ha,_⟩ := bound29 n A (by omega) low high
  have t := List.all_eq_true.mp rows n (by
    rw [List.mem_range']
    exact ⟨(n-7)/4,by omega,by omega⟩)
  simp only [Bool.and_eq_true] at t
  rcases (show A=46 ∨ A=47 by omega) with rfl|rfl
  · exact t.1
  · exact t.2

theorem controls : dead 103 175 0 39 18 1 1 [175] 0 [] = false ∧
    dead 103 175 3893 32 22 1 1 [175] 0 [] = true := by decide +kernel

end Collatz.R37.H29
