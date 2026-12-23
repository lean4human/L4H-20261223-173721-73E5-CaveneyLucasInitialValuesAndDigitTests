import Mathlib.Data.Nat.Find
import Mathlib.Logic.Function.Iterate

def caveneyLucas (i : ℕ) : ℕ :=
  ((fun v : ℕ × ℕ => (v.2, v.1 + v.2))^[i] (2, 1)).1

def caveneyGreedy : ℕ → ℕ → List ℕ
  | 0, _ => []
  | _ + 1, 0 => []
  | _ + 1, 1 => [1]
  | _ + 1, 2 => [0]
  | fuel + 1, m + 3 =>
    let x := m + 3
    let i := Nat.findGreatest (fun j => caveneyLucas j ≤ x) x
    i :: caveneyGreedy fuel (x - caveneyLucas i)

def caveneyDigits (x : ℕ) : List ℕ := caveneyGreedy x x

def caveneyShift (x : ℕ) : Option ℕ :=
  let digits := caveneyDigits x
  if 0 ∈ digits then none
  else
    let moved := digits.map (fun j => j - 1)
    let y := (moved.map caveneyLucas).sum
    if caveneyDigits y = moved then some y else none

def caveneyStep (x : ℕ) : ℕ := (caveneyShift x).getD (2 * x)

def wishpool_target_prop : Prop :=
  (List.range' 1 69).map caveneyStep =
    [2,4,1,3,10,12,4,6,18,5,7,9,26,8,10,32,34,11,13,40,12,14,46,48,15,17,
     54,16,18,20,62,19,21,68,70,22,24,76,23,25,27,84,26,28,90,92,29,31,98,
     30,32,104,106,33,35,112,34,36,38,120,37,39,126,128,40,42,134,41,43] ∧
  (caveneyDigits 1 = [1] ∧ caveneyShift 1 = some 2 ∧ caveneyDigits 2 = [0]) ∧
  (caveneyDigits 2 = [0] ∧ caveneyShift 2 = none) ∧
  (caveneyDigits 5 = [3,1] ∧ caveneyShift 5 = none) ∧
  (caveneyDigits 12 = [5,1] ∧ caveneyShift 12 = some 9 ∧ caveneyDigits 9 = [4,0]) ∧
  (caveneyDigits 14 = [5,2] ∧ caveneyShift 14 = some 8 ∧ caveneyDigits 8 = [4,1]) ∧
  (caveneyDigits 16 = [5,3,1] ∧ caveneyShift 16 = none) ∧
  (caveneyDigits 19 = [6,1] ∧ caveneyShift 19 = some 13 ∧ caveneyDigits 13 = [5,0]) ∧
  (caveneyDigits 23 = [6,3,1] ∧ caveneyShift 23 = none)
