module

public import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Module.FinitePresentation
public import Mathlib.Algebra.Module.PID
public import Mathlib.CategoryTheory.Generator.Basic
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.RingTheory.Flat.TorsionFree

@[expose] public section

namespace Mathoverflow424900

section

open CategoryTheory CategoryTheory.Limits MulOpposite DirectSum Function
open ModuleCat.FilteredColimits DualNumber
open ModuleCat (ofHom hom_ext)
open QuotientAddGroup (eq_zero_iff eq_iff_sub_mem)
open Submodule (span_mono subset_span mapQ mkQ mkQ_surjective mem_top
  mem_sup mem_smul_pointwise_iff_exists)
open LinearMap (ker range lsmul lTensor rTensor lTensor_surjective mem_ker mem_range mulLeft)
open LinearEquiv (ofBijective toModuleIso)
open TensorProduct (tmul liftAddHom add_tmul tmul_add)
open CharacterModule (exists_character_apply_ne_zero_of_ne_zero dual_injective_of_surjective)
open Set (mem_iUnion mem_iUnion₂ iUnion₂_congr singleton_subset_iff not_infinite
  subset_biUnion_of_mem iUnion₂_mono' Ici_infinite)
open Finset (sum_congr sum_eq_single sum_eq_zero smul_sum sum_add_distrib sum_sub_distrib
  sum_insert sum_attach mem_coe mem_univ mem_union_left mem_union_right coe_image coe_union
  coe_singleton mem_singleton_self mem_biUnion add_sum_erase)
open DFinsupp (notMem_support_iff finsetSum_apply)
open Finsupp (linearCombination linearCombination_apply linearCombination_single mem_support_iff)
open Polynomial (C X monomial C_mul_X_pow_eq_monomial induction_on')
open TrivSqZeroExt (inl inr inr_add)
open ZMod (natCast_zmod_val intCast_zmod_eq_zero_iff_dvd natCast_eq_zero_iff natCast_self
  castHom chineseRemainder ringEquivCongr val_one val_zero val_add val_mul mul_inv_of_unit
  isUnit_iff_coprime)
open Module (Flat Finite Baer)
open Nat (ordProj_dvd not_dvd_ordCompl mem_primeFactors pow_lt_pow_right card_congr
  card_eq_fintype_card eq_zero_of_le_zero of_le_succ div_add_mod one_lt_pow find_spec find_min
  support_factorization)
open Fintype (card_sigma card_fin card_fun card_bool)
open Int (castAddHom cast_natCast cast_mul cast_add cast_one cast_zero cast_ne_zero ofNat_dvd
  natAbs_eq)
open Units (inv_mul)
open Prod (fst_sum snd_sum mk_add_mk fst_add fst_mul smul_snd)
open Pi (single_apply single_eq_same single_eq_of_ne)
open Bool (false_ne_true)
open OrderDual (ofDual)
open IsPrincipalIdealRing (principal)
open Irreducible (associated_of_dvd)
universe u
private structure Bx (α : Type u) where v : α
private inductive gd0 (R : Type u) (T : R → ℕ → Prop) : Type u
 | free (b : ℕ) | tor (p : R) (k : ℕ) (h : T p k) | prod (P Q : gd0 R T)
open ModuleCat renaming of -> mco, ofHom -> moh, hom_ext -> mhe
open Ideal.Quotient renaming mk -> qmk, mk_surjective -> qms, eq_zero_iff_mem -> qez
open Submodule.Quotient renaming mk_eq_zero -> sez, mk_add -> smka, mk -> smk
open QuotientAddGroup renaming mk_surjective -> ags, lift -> agl, mk -> agm, mk_add -> aga,
  mk' -> agk
open AddMonoidHom renaming mk' -> amk, ext -> axt
open ModuleCat.FilteredColimits.M renaming mk_surjective -> fms, mk_map -> fmm, mk -> fmk
open ModuleCat.FilteredColimits renaming colimit -> fcl, colimitCocone -> fcc,
  colimitCoconeIsColimit -> fci, coconeMorphism -> fcm, colimitDesc -> fcd, ι_colimitDesc -> fid,
  colimit_zero_eq -> fcz, colimit_smul_mk_eq -> fcs, colimit_add_mk_eq -> fca
open Subtype renaming ext -> sxt, val -> sbv
open LinearMap renaming ext -> lxt, inl -> lin, inr -> lir, fst -> lfs, snd -> lsn
open DFunLike renaming ext -> dxt, congr_fun -> dcf
open TrivSqZeroExt renaming ext -> txe, snd -> tsn
open DFinsupp renaming ext -> dfe, notMem_support_iff -> nms, finsetSum_apply -> fsa
open CategoryTheory.Iso renaming refl -> irf
open Finset renaming univ -> fuv, sum_congr -> fsc, sum_eq_single -> fss, sum_eq_zero -> fsz,
  induction_on -> fio, mem_image -> fmi
open Ideal renaming mem_span_singleton -> mss, span_singleton_le_span_singleton -> sss, span -> isp,
  subset_span -> iss
open Set.Subset renaming antisymm -> ssa
open Irreducible renaming coprime_iff_not_dvd -> cin
open Module.Injective renaming out -> mdu
open Module.FinitePresentation renaming exists_fin' -> fpe
open Set renaming sInter_subset_of_mem -> ssi, empty_subset -> esb, mem_iUnion₂ -> mi2,
  mem_biUnion -> mbu, singleton_subset_iff -> s1s
open Submodule renaming smul_mem -> sml, add_mem -> sam, span -> ssp
open DirectSum renaming sum_apply -> dsa, smul_apply -> dsm, toAddMonoid_of -> tao,
  induction_on -> dio
open AddSubgroup renaming subset_closure -> sbc
open Nat renaming Prime -> NPr, Coprime -> NCp, mem_primeFactors -> mpf, card -> ncd,
  le_refl -> nlr, le_succ -> nls, prime_two -> np2, cast_ne_zero -> ncz
open OrderDual renaming toDual -> otd
open Module renaming compHom -> mco0, FinitePresentation -> MFP, Injective -> MIj
open CategoryTheory renaming homOfLE -> hml, leOfHom -> loh
open Subsingleton renaming elim -> sbl
open ZMod renaming natCast_zmod_val -> nzv, natCast_eq_zero_iff -> nze, natCast_self -> nzs,
  intCast_zmod_eq_zero_iff_dvd -> izz
open CharacterModule renaming exists_character_apply_ne_zero_of_ne_zero -> ecz
open CategoryTheory.Limits.IsColimit renaming coconePointUniqueUpToIso -> cpu
open CategoryTheory.IsFiltered renaming leftToMax -> ltm, rightToMax -> rtm, max -> ifm,
  coeq_condition -> icc
open Polynomial renaming C_mul_X_pow_eq_monomial -> cmm, C -> plc
open LinearEquiv renaming ofBijective -> obij
open MulOpposite renaming unop_injective -> unj, op_add -> moa, op -> mop, unop -> mun
open CategoryTheory.Category renaming assoc -> cas, id_comp -> cic, comp_id -> cci
open MvPolynomial renaming C -> mvc, X -> mvx
open Fin renaming addCases -> fad, elim0 -> fe0
open CategoryTheory.Functor renaming const_obj_obj -> fco
open ModuleCat.Hom renaming hom -> mhh
open TensorProduct renaming tmul -> ttm
open Fintype renaming card -> ftc
open Units renaming mul_inv -> umi
open Finsupp renaming single -> fsg

/-! ## Section 1: Balanced Tensor Orthogonality, Galois Connection, and Colimit Closure -/

/-- The balancing additive subgroup of `M ⊗[ℤ] N` generated by `(m · r) ⊗ n - m ⊗ (r · n)` for a
right `R`-module `M` (encoded as a left `Rᵐᵒᵖ`-module) and a left `R`-module `N`. -/
def balancingSubgroup (R : Type u) [Ring R] (M N : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] : AddSubgroup (TensorProduct ℤ M N) :=
  AddSubgroup.closure
    {z | ∃ (r : R) (m : M) (n : N),
      z = TensorProduct.tmul ℤ (MulOpposite.op r • m) n - TensorProduct.tmul ℤ m (r • n)}

/-- The balanced tensor product abelian group `M ⊗_R N` of a right `R`-module `M` and a left
`R`-module `N` over a unital associative ring `R`. -/
abbrev BalancedTensor (R : Type u) [Ring R] (M N : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] : Type u :=
  TensorProduct ℤ M N ⧸ balancingSubgroup R M N

/-- Pure balanced tensor `m ⊗_R n` in `BalancedTensor R M N`. -/
def balancedTmul (R : Type u) [Ring R] {M N : Type u} [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] (m : M) (n : N) : BalancedTensor R M N :=
  QuotientAddGroup.mk (TensorProduct.tmul ℤ m n)

/-- Functorial action `id_M ⊗_R f : M ⊗_R A →+ M ⊗_R B` of a left `R`-linear map `f : A →ₗ[R] B`
on the balanced tensor product with a right `R`-module `M`. -/
def balancedLTensor {R : Type u} [Ring R] (M : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M]
    {A B : Type u} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
    (f : A →ₗ[R] B) : BalancedTensor R M A →+ BalancedTensor R M B :=
  QuotientAddGroup.map (balancingSubgroup R M A) (balancingSubgroup R M B)
    (LinearMap.lTensor M (f.restrictScalars ℤ)).toAddMonoidHom
    ((AddSubgroup.closure_le _).2 fun _ ⟨r, m, a, hz⟩ =>
      hz.symm ▸ AddSubgroup.subset_closure ⟨r, m, f a,
        (map_sub (LinearMap.lTensor M (f.restrictScalars ℤ))
          (TensorProduct.tmul ℤ (MulOpposite.op r • m) a)
          (TensorProduct.tmul ℤ m (r • a))).trans
          (congrArg
            (fun x => TensorProduct.tmul ℤ (MulOpposite.op r • m) (f a) -
              TensorProduct.tmul ℤ m x)
            (f.map_smul r a))⟩)

/-- Functorial action `φ ⊗_R id_N : M₁ ⊗_R N →+ M₂ ⊗_R N` of a right `R`-linear map
`φ : M₁ →ₗ[Rᵐᵒᵖ] M₂` on the balanced tensor product with a left `R`-module `N`. -/
def balancedRTensor {R : Type u} [Ring R] {M₁ M₂ : Type u} [AddCommGroup M₁] [Module Rᵐᵒᵖ M₁]
    [AddCommGroup M₂] [Module Rᵐᵒᵖ M₂] (φ : M₁ →ₗ[Rᵐᵒᵖ] M₂)
    (N : Type u) [AddCommGroup N] [Module R N] :
    BalancedTensor R M₁ N →+ BalancedTensor R M₂ N :=
  QuotientAddGroup.map (balancingSubgroup R M₁ N) (balancingSubgroup R M₂ N)
    (LinearMap.rTensor N (φ.restrictScalars ℤ)).toAddMonoidHom
    ((AddSubgroup.closure_le _).2 fun _ ⟨r, m, n, hz⟩ =>
      hz.symm ▸ AddSubgroup.subset_closure ⟨r, φ m, n,
        (map_sub (LinearMap.rTensor N (φ.restrictScalars ℤ))
          (TensorProduct.tmul ℤ (MulOpposite.op r • m) n)
          (TensorProduct.tmul ℤ m (r • n))).trans
          (congrArg
            (fun x => TensorProduct.tmul ℤ x n - TensorProduct.tmul ℤ (φ m) (r • n))
            (φ.map_smul (MulOpposite.op r) m))⟩)

/-- A short exact sequence `0 → A → B → C → 0` of left `R`-modules in universe `u`. -/
structure LeftShortExact (R : Type u) [Ring R] : Type (u + 1) where
  /-- Left term `A` of the short exact sequence. -/
  A : ModuleCat.{u} R
  /-- Middle term `B` of the short exact sequence. -/
  B : ModuleCat.{u} R
  /-- Right term `C` of the short exact sequence. -/
  C : ModuleCat.{u} R
  /-- Monomorphism `f : A ⟶ B`. -/
  f : A ⟶ B
  /-- Epimorphism `g : B ⟶ C`. -/
  g : B ⟶ C
  /-- Exactness at `A`: `f` is injective. -/
  injective_f : Function.Injective f
  /-- Exactness at `B`: `im f = ker g`. -/
  exact_fg : Function.Exact f g
  /-- Exactness at `C`: `g` is surjective. -/
  surjective_g : Function.Surjective g

/-- A short exact sequence `0 → A → B → C → 0` of right `R`-modules in universe `u`. -/
abbrev RightShortExact (R : Type u) [Ring R] : Type (u + 1) :=
  LeftShortExact.{u} Rᵐᵒᵖ

/-- A right `R`-module `M` is orthogonal to a short exact sequence `E : 0 → A → B → C → 0` of left
`R`-modules when `0 → M ⊗_R A → M ⊗_R B → M ⊗_R C → 0` remains exact. -/
def TensorExact {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) (E : LeftShortExact.{u} R) :
    Prop :=
  Function.Injective (balancedLTensor M E.f.hom) ∧
    Function.Exact (balancedLTensor M E.f.hom) (balancedLTensor M E.g.hom) ∧
    Function.Surjective (balancedLTensor M E.g.hom)

/-- Right orthogonal complement `𝒜⊥` of a class `𝒜` of right `R`-modules. -/
def rightOrth {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (LeftShortExact.{u} R) :=
  {E | ∀ M ∈ 𝒜, TensorExact M E}

/-- Left orthogonal complement `⊥ℬ` of a class `ℬ` of short exact sequences of left `R`-modules. -/
def leftOrth {R : Type u} [Ring R] (ℬ : Set (LeftShortExact.{u} R)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {M | ∀ E ∈ ℬ, TensorExact M E}

/-- Flatness of a right `R`-module `M`: tensoring `M ⊗_R -` preserves all injections of left
`R`-modules in universe `u`. -/
def IsFlatRight {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : Prop :=
  ∀ ⦃A B : ModuleCat.{u} R⦄ (f : A ⟶ B),
    Function.Injective f → Function.Injective (balancedLTensor M f.hom)

/-- Purity of a short exact sequence `E` of left `R`-modules: `M ⊗_R E` remains exact for every
right `R`-module `M` in universe `u`. -/
def IsPureLeft {R : Type u} [Ring R] (E : LeftShortExact.{u} R) : Prop :=
  ∀ M : ModuleCat.{u} Rᵐᵒᵖ, TensorExact M E

/-- Purity of a short exact sequence `E` of right `R`-modules: `E ⊗_R N` preserves injectivity for
every left `R`-module `N` in universe `u`. -/
def IsPureRight {R : Type u} [Ring R] (E : RightShortExact.{u} R) : Prop :=
  ∀ N : ModuleCat.{u} R, Function.Injective (balancedRTensor E.f.hom N)

/-- The regular right `R`-module `R_R` as an object of `ModuleCat.{u} Rᵐᵒᵖ`. -/
abbrev regularRightMod (R : Type u) [Ring R] : ModuleCat.{u} Rᵐᵒᵖ :=
  ModuleCat.of Rᵐᵒᵖ R

/-- A module `N` is a direct summand (retract) of `M` when there exist morphisms `i : N ⟶ M` and
`r : M ⟶ N` with `i ≫ r = 𝟙 N`. -/
def IsDirectSummandMod {S : Type u} [Ring S] (N M : ModuleCat.{u} S) : Prop :=
  ∃ (i : N ⟶ M) (r : M ⟶ N), i ≫ r = 𝟙 N

/-- A class `𝒞` of right `R`-modules defines a replete full subcategory of `Mod-R` that is closed
under small coproducts, small filtered colimits, and direct summands, and contains a generator. -/
def IsColimitSubcat {R : Type u} [Ring R] (𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ 𝒞 → Nonempty (M ≅ N) → N ∈ 𝒞) ∧
    (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i ∈ 𝒞) →
      ∀ c : Cofan F, Nonempty (IsColimit c) → c.pt ∈ 𝒞) ∧
    (∀ (J : Type u) [SmallCategory J] [IsFiltered J]
      (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ), (∀ j, F.obj j ∈ 𝒞) →
      ∀ c : Cocone F, Nonempty (IsColimit c) → c.pt ∈ 𝒞) ∧
    (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄ (i : N ⟶ M) (r : M ⟶ N),
      i ≫ r = 𝟙 N → M ∈ 𝒞 → N ∈ 𝒞) ∧
    (∃ G ∈ 𝒞, IsSeparator G)

/-- The smallest replete full subcategory of right `R`-modules containing `𝒜` that is closed under
small coproducts, small filtered colimits, and direct summands, and contains a generator. -/
def colimitClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsColimitSubcat 𝒞}

/-- Finite direct sums of copies of the regular right `R`-module `R_R` and members of `𝒜`. -/
def AddGen {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {P | ∃ (b a : ℕ) (F : Fin a → ModuleCat.{u} Rᵐᵒᵖ),
    (∀ k, F k ∈ 𝒜) ∧
      Nonempty (P ≅ ModuleCat.of Rᵐᵒᵖ ((Fin b → R) × ∀ k : Fin a, F k))}

/-- The type of Galois-closed classes of right `R`-modules (`⊥(𝒜⊥) = 𝒜`), ordered by inclusion. -/
def GaloisClosedMod (R : Type u) [Ring R] : Type (u + 1) :=
  {𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ) // leftOrth (rightOrth 𝒜) = 𝒜}

/-- The type of Galois-closed classes of left `R`-module short exact sequences (`(⊥ℬ)⊥ = ℬ`),
ordered by inclusion. -/
def GaloisClosedSES (R : Type u) [Ring R] : Type (u + 1) :=
  {ℬ : Set (LeftShortExact.{u} R) // rightOrth (leftOrth ℬ) = ℬ}

/-- View a module `M` over a commutative ring `R` as a right `R`-module (`ModuleCat Rᵐᵒᵖ`). -/
def commRightMod {R : Type u} [CommRing R] (M : Type u) [AddCommGroup M] [Module R M] :
    ModuleCat.{u} Rᵐᵒᵖ :=
  letI : Module Rᵐᵒᵖ M := Module.compHom M
    { toFun := MulOpposite.unop, map_one' := rfl
      map_mul' := fun a b => mul_comm (MulOpposite.unop b) (MulOpposite.unop a)
      map_zero' := rfl, map_add' := fun _ _ => rfl }
  ModuleCat.of Rᵐᵒᵖ M
open Mathoverflow424900 renaming BalancedTensor -> BT, regularRightMod -> rrm, commRightMod -> crm,
  IsFlatRight -> IFR, IsPureRight -> IPR, IsColimitSubcat -> ICS

/-! ### Universal property and basic calculus of `BalancedTensor` -/

private lemma qa {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 (r : R) (m : M) (n : N) :
 balancedTmul R (op r • m) n = balancedTmul R m (r • n) := by
 apply QuotientAddGroup.eq.2
 have hmem: tmul ℤ (op r•m) n - tmul ℤ m (r•n)∈balancingSubgroup R M N:=sbc ⟨r,m,n,rfl⟩
 simpa [sub_eq_add_neg,add_comm] using neg_mem hmem
private lemma qb {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 (m1 m2 : M) (n : N) :
 balancedTmul R (m1 + m2) n = balancedTmul R m1 n + balancedTmul R m2 n := by
 simp only [balancedTmul,TensorProduct.add_tmul,aga]
private lemma qc {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 (m : M) (n1 n2 : N) :
 balancedTmul R m (n1 + n2) = balancedTmul R m n1 + balancedTmul R m n2 := by
 simp only [balancedTmul,TensorProduct.tmul_add,aga]
private lemma qd {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N] (n : N) :
 balancedTmul R (0 : M) n = 0 := by
 simp only [balancedTmul,TensorProduct.zero_tmul,QuotientAddGroup.mk_zero]
private lemma qe {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N] (m : M) :
 balancedTmul R m (0 : N) = 0 := by
 simp only [balancedTmul,TensorProduct.tmul_zero,QuotientAddGroup.mk_zero]
private lemma qf {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N] (m : M) (n : N) :
 balancedTmul R m (-n) = -balancedTmul R m n := by
 simp only [balancedTmul,TensorProduct.tmul_neg,QuotientAddGroup.mk_neg]
private lemma qg {R : Type u} [Ring R] (M : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M] {A B : Type u}
 [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
 (f : A →ₗ[R] B) (m : M) (a : A) :
 balancedLTensor M f (balancedTmul R m a) = balancedTmul R m (f a) := rfl
private lemma qh {R : Type u} [Ring R] {M1 M₂ : Type u}
 [AddCommGroup M1] [Module Rᵐᵒᵖ M1] [AddCommGroup M₂] [Module Rᵐᵒᵖ M₂]
 (ph : M1 →ₗ[Rᵐᵒᵖ] M₂) (N : Type u) [AddCommGroup N] [Module R N] (m : M1) (n : N) :
 balancedRTensor ph N (balancedTmul R m n) = balancedTmul R (ph m) n := rfl
private lemma qi {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 {P : BT R M N → Prop}
 (h0 : P 0)
 (htmul : ∀ m n, P (balancedTmul R m n))
 (hadd : ∀ x y, P x → P y → P (x + y))
 (z : BT R M N) : P z := by
 obtain ⟨t,rfl⟩:=ags z
 induction t using TensorProduct.induction_on with
 | zero=>exact h0
 | tmul m n=>exact htmul m n
 | add x y hx hy =>
  rw [aga]; exact hadd _ _ hx hy
private lemma qj {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 {G : Type*} [AddCommGroup G] {ph ps : BT R M N →+ G}
 (h : ∀ m n, ph (balancedTmul R m n) = ps (balancedTmul R m n)) : ph = ps := by
 ext z
 refine qi (P:=fun z=>ph z=ps z) (by rw [map_zero,map_zero]) h (fun x y hx hy => ?_) z
 rw [map_add,map_add,hx,hy]
private def qk {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 {G : Type*} [AddCommGroup G] (β : M →+ N →+ G)
 (hbal : ∀ (r : R) (m : M) (n : N), β (op r • m) n = β m (r • n)) :
 BT R M N →+ G :=
 agl (balancingSubgroup R M N)
  (liftAddHom (R := ℤ) β fun z m n => by simp)
  ((AddSubgroup.closure_le _).2 (by
   rintro _ ⟨r,m,n,rfl⟩; simp [map_sub,hbal r m n]))
private lemma ql {R : Type u} [Ring R] {M N : Type u}
 [AddCommGroup M] [Module Rᵐᵒᵖ M] [AddCommGroup N] [Module R N]
 {G : Type*} [AddCommGroup G] (β : M →+ N →+ G)
 (hbal : ∀ (r : R) (m : M) (n : N), β (op r • m) n = β m (r • n))
 (m : M) (n : N) :
 qk β hbal (balancedTmul R m n) = β m n := by
 exact TensorProduct.liftAddHom_tmul β (fun z m' n' => by rw [map_zsmul,map_zsmul]; rfl) m n
private lemma qn {R : Type u} [Ring R] (M : Type u)
 [AddCommGroup M] [Module Rᵐᵒᵖ M] (A : Type u) [AddCommGroup A] [Module R A] :
 balancedLTensor M (LinearMap.id : A →ₗ[R] A) = AddMonoidHom.id _ :=
 qj fun _ _=>rfl
private lemma qo {R : Type u} [Ring R] (M : Type u)
 [AddCommGroup M] [Module Rᵐᵒᵖ M] {A B C : Type u}
 [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C]
 (g : B →ₗ[R] C) (f : A →ₗ[R] B) :
 balancedLTensor M (g.comp f) = (balancedLTensor M g).comp (balancedLTensor M f) :=
 qj fun _ _=>rfl
private lemma qp {R : Type u} [Ring R] (M : Type u)
 [AddCommGroup M] [Module Rᵐᵒᵖ M] (N : Type u) [AddCommGroup N] [Module R N] :
 balancedRTensor (LinearMap.id : M →ₗ[Rᵐᵒᵖ] M) N = AddMonoidHom.id _ :=
 qj fun _ _=>rfl
private lemma qq {R : Type u} [Ring R] {M1 M₂ M₃ : Type u}
 [AddCommGroup M1] [Module Rᵐᵒᵖ M1] [AddCommGroup M₂] [Module Rᵐᵒᵖ M₂]
 [AddCommGroup M₃] [Module Rᵐᵒᵖ M₃] (ps : M₂ →ₗ[Rᵐᵒᵖ] M₃) (ph : M1 →ₗ[Rᵐᵒᵖ] M₂)
 (N : Type u) [AddCommGroup N] [Module R N] :
 balancedRTensor (ps.comp ph) N = (balancedRTensor ps N).comp (balancedRTensor ph N) :=
 qj fun _ _=>rfl
private def qr (R : Type u) [Ring R] (N : Type u) [AddCommGroup N] [Module R N] :
 BT R (rrm R) N ≃+ N :=
 let toN: BT R (rrm R) N →+ N:=qk (amk (fun (r: R)=>amk (fun n=>r•n) (smul_add r))
    (fun r1 r2 => by ext n; exact add_smul r1 r2 n))
   (fun r s n=>mul_smul s r n)
 { toFun := toN
   invFun:=fun n=>balancedTmul R (1: R) n
   left_inv:=qi (P:=fun z=>balancedTmul R (1: R) (toN z)=z)
    (by rw [map_zero,qe])
    (fun s n => by
     change balancedTmul R (1: R) (s•n)=balancedTmul R (s: R) n; rw [← qa]
     exact congrArg (fun x: R=>balancedTmul R x n) (one_mul s))
    (fun x y hx hy => by rw [map_add,qc,hx,hy])
   right_inv:=fun n=>one_smul R n
   map_add':=toN.map_add' }
private lemma qs {R : Type u} [Ring R] (M : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M] {B C : Type u}
 [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C]
 {g : B →ₗ[R] C} (hg : Surjective g) :
 Surjective (balancedLTensor M g) := by
 refine qi (P:=fun z=>∃ x,balancedLTensor M g x=z) ⟨0,map_zero _⟩ ?_ ?_
 · intro m c; obtain ⟨b,rfl⟩:=hg c; exact ⟨balancedTmul R m b,rfl⟩
 · rintro x y ⟨x',rfl⟩ ⟨y',rfl⟩; exact ⟨x'+y',map_add _ _ _⟩
private lemma qt {R : Type u} [Ring R] (M : Type u)
 [AddCommGroup M] [Module Rᵐᵒᵖ M] {A B C : Type u}
 [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C]
 {f : A →ₗ[R] B} {g : B →ₗ[R] C}
 (hfg : Exact f g) (hg : Surjective g) :
 Exact (balancedLTensor M f) (balancedLTensor M g) := by
 let H:=(balancedLTensor M f).range; intro y; constructor
 · intro hy
   have hcomp: ∀ b: B,g b=0→∀ m: M,balancedTmul R m b∈H := by
    intro b hb m; obtain ⟨a,rfl⟩:=(hfg b).1 hb; exact ⟨balancedTmul R m a,rfl⟩
   have hwd: ∀ m: M,∀ c: C,∀ b1 b2: B,g b1=c→g b2=c →
     (agm (balancedTmul R m b1): BT R M B ⧸ H) =
      agm (balancedTmul R m b2) := by
    intro m c b1 b2 h₁ h₂; apply QuotientAddGroup.eq.2
    rw [← qf,← qc]; exact hcomp (-b1+b2) (by rw [map_add,map_neg,h₁,h₂,neg_add_cancel]) m
   let liftC: M →+ C →+ BT R M B ⧸ H:=amk (fun m=>amk
      (fun c=>agm (balancedTmul R m (Classical.choose (hg c))))
      (fun c1 c2=>by
       rw [← aga,← qc]
       exact hwd m (c1+c2) _ _ (Classical.choose_spec (hg (c1+c2))) (by
         rw [map_add,Classical.choose_spec (hg c1),Classical.choose_spec (hg c2)])))
     (fun m1 m2=>by
      ext c
      simp [qb,aga])
   have hbal: ∀ (r: R) (m: M) (c: C),
    liftC (op r•m) c=liftC m (r•c) := by
    intro r m c; simp only [liftC,AddMonoidHom.mk'_apply]; rw [qa]; exact hwd m (r•c) _ _
     (by rw [map_smul,Classical.choose_spec (hg c)])
     (Classical.choose_spec (hg (r•c)))
   let ps: BT R M C →+ BT R M B ⧸ H:=qk liftC hbal
   have u3: ps.comp (balancedLTensor M g)=agk H := by
    refine qj fun m b => ?_
    exact hwd m (g b) _ b (Classical.choose_spec (hg (g b))) rfl
   have hmk: (agm y: BT R M B ⧸ H)=0 := by
    change agk H y=0; rw [← u3,AddMonoidHom.comp_apply,hy,map_zero]
   exact (eq_zero_iff y).1 hmk
 · rintro ⟨x,rfl⟩; change (balancedLTensor M g).comp (balancedLTensor M f) x=0; rw [← qo]
   have hgf: g.comp f=0:=lxt fun a=>hfg.apply_apply_eq_zero a
   rw [hgf]; refine qi (P:=fun x=>balancedLTensor M (0: A →ₗ[R] C) x=0)
    (map_zero _) (fun m a => ?_) (fun u v hu hv => ?_) x
   · rw [qg]; exact qe _
   · rw [map_add,hu,hv,add_zero]
private noncomputable def qu {R : Type u} [CommRing R]
 (M N : Type u) [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] :
 BT R (crm (R := R) M) N ≃+ TensorProduct R M N :=
 letI: Module Rᵐᵒᵖ M:=(crm (R:=R) M).isModule
 let toTP: BT R M N →+ TensorProduct R M N:=
    qk (amk (fun (m: M)=>amk (fun n=>tmul R m n) (tmul_add m))
    (fun m1 m2=>axt fun n=>add_tmul m1 m2 n))
   (fun r m n=>TensorProduct.smul_tmul r m n)
 let invTP: TensorProduct R M N →+ BT R M N:=liftAddHom (amk (fun (m: M)=>amk
     (fun (n: N)=>balancedTmul R (M:=M) m n)
     (qc (M:=M) m))
    (fun m1 m2=>axt fun n=>qb (M:=M) m1 m2 n))
   (fun r m n=>qa (M:=M) r m n)
 { toFun := toTP
   invFun:=invTP
   left_inv:=qi (P:=fun z=>invTP (toTP z)=z)
    (by rw [map_zero,map_zero]) (fun _ _=>rfl)
    (fun x y hx hy => by rw [map_add,map_add,hx,hy])
   right_inv:=fun t => by
    induction t using TensorProduct.induction_on with
    | zero=>simp [toTP,invTP]
    | tmul m n=>rfl
    | add x y hx hy=>rw [map_add,map_add,hx,hy]
   map_add':=toTP.map_add' }

/-- Over any commutative ring `R`, the balanced tensor product agrees canonically with the standard
`R`-module tensor product `M ⊗[R] N`, and `IsFlatRight (commRightMod (R := R) M)` coincides with
`Module.Flat R M`. -/
theorem balancedTensor_commRing_compat {R : Type u} [CommRing R]
    (M : Type u) [AddCommGroup M] [Module R M] :
    (∀ (A B : Type u) [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
      (f : A →ₗ[R] B),
      ∃ (eA : BalancedTensor R (commRightMod (R := R) M) A ≃+ TensorProduct R M A)
        (eB : BalancedTensor R (commRightMod (R := R) M) B ≃+ TensorProduct R M B),
        ∀ z, eB (balancedLTensor (commRightMod (R := R) M) f z) = LinearMap.lTensor M f (eA z)) ∧
      (IsFlatRight (commRightMod (R := R) M) ↔ Module.Flat R M) := by
 refine ⟨fun A B _ _ _ _ f=>⟨qu (R:=R) M A,qu (R:=R) M B,?_⟩, ?_⟩
 · refine qi (by simp only [map_zero]) (fun _ _=>rfl) (fun x y hx hy => ?_)
   rw [map_add,map_add,map_add,map_add,hx,hy]
 · rw [Module.Flat.iff_lTensor_preserves_injective_linearMap]; constructor
   · intro hflat A B _ _ _ _ f hf; have hbal:=hflat (A:=mco R A) (B:=mco R B) (moh f) hf
     let eA:=qu (R:=R) M A; let eB:=qu (R:=R) M B
     have hcomm: ∀ z, eB (balancedLTensor (crm (R:=R) M) f z) =
      lTensor M f (eA z) := by
      refine qi (by simp only [map_zero]) (fun _ _=>rfl) (fun x y hx hy => ?_)
      rw [map_add,map_add,map_add,map_add,hx,hy]
     intro x y hxy; apply eA.symm.injective
     apply hbal
     apply eB.injective
     have hx:=hcomm (eA.symm x); have hy:=hcomm (eA.symm y); rw [eA.apply_symm_apply] at hx hy
     exact hx.trans (hxy.trans hy.symm)
   · intro hflat A B f hf; have htp:=hflat f.hom hf; let eA:=qu (R:=R) M A
     let eB:=qu (R:=R) M B; have hcomm: ∀ z, eB (balancedLTensor (crm (R:=R) M) f.hom z) =
      lTensor M f.hom (eA z) := by
      refine qi (by simp only [map_zero]) (fun _ _=>rfl) (fun x y hx hy => ?_)
      rw [map_add,map_add,map_add,map_add,hx,hy]
     intro x y hxy; apply eA.injective
     apply htp
     rw [← hcomm,← hcomm,hxy]

/-- By right exactness of `M ⊗_R -`, tensor-exactness of a right `R`-module `M` against a short
exact sequence `0 → A → B → C → 0` of left `R`-modules is equivalent to injectivity of
`id_M ⊗_R f : M ⊗_R A →+ M ⊗_R B`. -/
theorem tensorExact_iff_injective {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ)
    (E : LeftShortExact.{u} R) :
    TensorExact M E ↔ Function.Injective (balancedLTensor M E.f.hom) :=
 ⟨fun h=>h.1, fun h=>⟨h,qt M E.exact_fg E.surjective_g,qs M E.surjective_g⟩⟩
open Mathoverflow424900 renaming tensorExact_iff_injective -> txi
private def qv {R : Type u} [Ring R] {A B : ModuleCat.{u} R}
 (f : A ⟶ B) (hf : Injective f) : LeftShortExact.{u} R where
 A:=A
 B:=B
 C:=mco R (B ⧸ range f.hom)
 f:=f
 g:=moh (mkQ (range f.hom))
 injective_f:=hf
 exact_fg:=LinearMap.exact_iff.2 (Submodule.ker_mkQ (range f.hom))
 surjective_g:=mkQ_surjective (range f.hom)
private lemma qw {R : Type u} [Ring R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
  A9⊆leftOrth (rightOrth A9) :=
 fun _ hM _ hE=>hE _ hM
private lemma qx {R : Type u} [Ring R] (B9 : Set (LeftShortExact.{u} R)) :
  B9⊆rightOrth (leftOrth B9) :=
 fun _ hE _ hM=>hM _ hE
private lemma qy {R : Type u} [Ring R] {A1 A2 : Set (ModuleCat.{u} Rᵐᵒᵖ)} (h : A1 ⊆ A2) :
 rightOrth A2 ⊆ rightOrth A1 :=
 fun _ hE M hM=>hE M (h hM)
private lemma qz {R : Type u} [Ring R] {ℬ₁ ℬ₂ : Set (LeftShortExact.{u} R)} (h : ℬ₁ ⊆ ℬ₂) :
 leftOrth ℬ₂ ⊆ leftOrth ℬ₁ :=
 fun _ hM E hE=>hM E (h hE)
private lemma za {R : Type u} [Ring R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
 rightOrth (leftOrth (rightOrth A9)) = rightOrth A9 :=
 ssa (qy (qw A9)) (qx (rightOrth A9))
private lemma zb {R : Type u} [Ring R] (B9 : Set (LeftShortExact.{u} R)) :
 leftOrth (rightOrth (leftOrth B9)) = leftOrth B9 :=
 ssa (qz (qx B9)) (qw (leftOrth B9))
private lemma zc {R : Type u} [Ring R] {A1 A2 : Set (ModuleCat.{u} Rᵐᵒᵖ)} (h : A1 ⊆ A2) :
 leftOrth (rightOrth A1) ⊆ leftOrth (rightOrth A2) :=
 qz (qy h)
private lemma zd {R : Type u} [Ring R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
 leftOrth (rightOrth (leftOrth (rightOrth A9))) = leftOrth (rightOrth A9) := by
 rw [za]
instance instCompleteLatticeGaloisClosedMod (R : Type u) [Ring R] :
    CompleteLattice (GaloisClosedMod.{u} R) where
  le X Y := X.1 ⊆ Y.1
  le_refl _ := Set.Subset.rfl
  le_trans _ _ _ := Set.Subset.trans
  le_antisymm _ _ h₁ h₂ := Subtype.ext (Set.Subset.antisymm h₁ h₂)
  sup X Y := ⟨leftOrth (rightOrth (X.1 ∪ Y.1)),
    Set.Subset.antisymm (fun _ hM _ hE => hM _ fun _ hN => hN _ hE) (fun _ hM _ hE => hE _ hM)⟩
  le_sup_left _ _ _ h := fun _ hE => hE _ (Or.inl h)
  le_sup_right _ _ _ h := fun _ hE => hE _ (Or.inr h)
  sup_le _ _ Z hX hY := Z.2 ▸ fun _ hM _ hE => hM _ fun _ h => hE _ (h.elim (hX ·) (hY ·))
  inf X Y := ⟨X.1 ∩ Y.1, Set.Subset.antisymm
    (fun _ hM => ⟨X.2 ▸ fun _ hE => hM _ fun _ h => hE _ h.1,
      Y.2 ▸ fun _ hE => hM _ fun _ h => hE _ h.2⟩) (fun _ hM _ hE => hE _ hM)⟩
  inf_le_left _ _ := Set.inter_subset_left
  inf_le_right _ _ := Set.inter_subset_right
  le_inf _ _ _ := Set.subset_inter
  sSup S := ⟨leftOrth (rightOrth (⋃ X ∈ S, X.1)),
    Set.Subset.antisymm (fun _ hM _ hE => hM _ fun _ hN => hN _ hE) (fun _ hM _ hE => hE _ hM)⟩
  isLUB_sSup S := ⟨fun _ hX _ h _ hE => hE _ (Set.mem_biUnion hX h),
    fun Z hZ _ hM => (Set.ext_iff.1 Z.2 _).1 fun _ hE => hM _ fun _ h =>
      let ⟨_, hX, hx⟩ := Set.mem_iUnion₂.1 h; hE _ (hZ hX hx)⟩
  sInf S := ⟨⋂₀ (Subtype.val '' S), Set.Subset.antisymm
    (Set.subset_sInter fun _ ⟨X, hX, hv⟩ =>
      hv ▸ X.2 ▸ fun _ hM _ hE => hM _ fun _ h => hE _ (h X.1 ⟨X, hX, rfl⟩))
    (fun _ hM _ hE => hE _ hM)⟩
  isGLB_sInf _ := ⟨fun _ hX => Set.sInter_subset_of_mem ⟨_, hX, rfl⟩,
    fun _ hZ => Set.subset_sInter fun _ ⟨_, hX, hv⟩ => hv ▸ hZ hX⟩
  top := ⟨Set.univ, Set.eq_univ_of_forall fun _ _ hE => hE _ trivial⟩
  le_top _ := Set.subset_univ _
  bot := ⟨leftOrth (rightOrth ∅),
    Set.Subset.antisymm (fun _ hM _ hE => hM _ fun _ hN => hN _ hE) (fun _ hM _ hE => hE _ hM)⟩
  bot_le X := X.2 ▸ fun _ hM _ hE => hM _ fun _ => False.elim
instance instCompleteLatticeGaloisClosedSES (R : Type u) [Ring R] :
    CompleteLattice (GaloisClosedSES.{u} R) where
  le X Y := X.1 ⊆ Y.1
  le_refl _ := Set.Subset.rfl
  le_trans _ _ _ := Set.Subset.trans
  le_antisymm _ _ h₁ h₂ := Subtype.ext (Set.Subset.antisymm h₁ h₂)
  sup X Y := ⟨rightOrth (leftOrth (X.1 ∪ Y.1)),
    Set.Subset.antisymm (fun _ hE _ hM => hE _ fun _ hF => hF _ hM) (fun _ hE _ hM => hM _ hE)⟩
  le_sup_left _ _ _ h := fun _ hM => hM _ (Or.inl h)
  le_sup_right _ _ _ h := fun _ hM => hM _ (Or.inr h)
  sup_le _ _ Z hX hY := Z.2 ▸ fun _ hE _ hM => hE _ fun _ h => hM _ (h.elim (hX ·) (hY ·))
  inf X Y := ⟨X.1 ∩ Y.1, Set.Subset.antisymm
    (fun _ hE => ⟨X.2 ▸ fun _ hM => hE _ fun _ h => hM _ h.1,
      Y.2 ▸ fun _ hM => hE _ fun _ h => hM _ h.2⟩) (fun _ hE _ hM => hM _ hE)⟩
  inf_le_left _ _ := Set.inter_subset_left
  inf_le_right _ _ := Set.inter_subset_right
  le_inf _ _ _ := Set.subset_inter
  sSup S := ⟨rightOrth (leftOrth (⋃ X ∈ S, X.1)),
    Set.Subset.antisymm (fun _ hE _ hM => hE _ fun _ hF => hF _ hM) (fun _ hE _ hM => hM _ hE)⟩
  isLUB_sSup _ := ⟨fun _ hX _ h _ hM => hM _ (Set.mem_biUnion hX h),
    fun Z hZ _ hE => (Set.ext_iff.1 Z.2 _).1 fun _ hM => hE _ fun _ h =>
      let ⟨_, hX, hx⟩ := Set.mem_iUnion₂.1 h; hM _ (hZ hX hx)⟩
  sInf S := ⟨⋂₀ (Subtype.val '' S), Set.Subset.antisymm
    (Set.subset_sInter fun _ ⟨X, hX, hv⟩ =>
      hv ▸ X.2 ▸ fun _ hE _ hM => hE _ fun _ h => hM _ (h X.1 ⟨X, hX, rfl⟩))
    (fun _ hE _ hM => hM _ hE)⟩
  isGLB_sInf _ := ⟨fun _ hX => Set.sInter_subset_of_mem ⟨_, hX, rfl⟩,
    fun _ hZ => Set.subset_sInter fun _ ⟨_, hX, hv⟩ => hv ▸ hZ hX⟩
  top := ⟨Set.univ, Set.eq_univ_of_forall fun _ _ hM => hM _ trivial⟩
  le_top _ := Set.subset_univ _
  bot := ⟨rightOrth (leftOrth ∅),
    Set.Subset.antisymm (fun _ hE _ hM => hE _ fun _ hF => hF _ hM) (fun _ hE _ hM => hM _ hE)⟩
  bot_le X := X.2 ▸ fun _ hE _ hM => hE _ fun _ => False.elim

/-- Fundamental antitone Galois connection of tensor-exactness over an arbitrary unital ring `R`:
`(rightOrth, leftOrth)` forms an antitone Galois connection inducing an order anti-isomorphism
`GaloisClosedMod R ≃o (GaloisClosedSES R)ᵒᵈ`, with extremal closed classes given by flat right
`R`-modules and pure short exact sequences of left `R`-modules. -/
theorem tensorOrth_galoisConnection (R : Type u) [Ring R] :
    GaloisConnection
        (fun 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ) => OrderDual.toDual (rightOrth 𝒜))
        (fun ℬ : (Set (LeftShortExact.{u} R))ᵒᵈ => leftOrth (OrderDual.ofDual ℬ)) ∧
      Nonempty (GaloisClosedMod.{u} R ≃o (GaloisClosedSES.{u} R)ᵒᵈ) ∧
      leftOrth (Set.univ : Set (LeftShortExact.{u} R)) = {M | IsFlatRight M} ∧
      leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) = {M | IsFlatRight M} ∧
      rightOrth (Set.univ : Set (ModuleCat.{u} Rᵐᵒᵖ)) = {E | IsPureLeft E} ∧
      rightOrth (leftOrth (∅ : Set (LeftShortExact.{u} R))) = {E | IsPureLeft E} := by
 have hgc: GaloisConnection (fun 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)=>otd (rightOrth 𝒜))
  (fun ℬ : (Set (LeftShortExact.{u} R))ᵒᵈ => leftOrth (ofDual ℬ)) := by
  intro 𝒜 ℬ; exact ⟨fun h M hM E hE=>h hE M hM,fun h E hE M hM=>h hM E hE⟩
 have hdual: GaloisClosedMod.{u} R ≃o (GaloisClosedSES.{u} R)ᵒᵈ :=
  { toFun := fun X => otd ⟨rightOrth X.1, za X.1⟩
    invFun:=fun Y=>⟨leftOrth (ofDual Y).1,zb (ofDual Y).1⟩
    left_inv:=fun X=>sxt X.2
    right_inv:=fun Y=>OrderDual.toDual.injective (sxt (ofDual Y).2)
    map_rel_iff':=fun {X Y} =>
     ⟨fun h => by
      change X.1⊆Y.1; rw [← X.2,← Y.2]; exact qz (show rightOrth Y.1⊆rightOrth X.1 from h),
      fun h=>show rightOrth Y.1⊆rightOrth X.1 from qy h⟩ }
 have hflat: leftOrth (Set.univ: Set (LeftShortExact.{u} R)) = {M | IFR M} := by
  ext M
  simp only [leftOrth,Set.mem_univ,true_implies,IsFlatRight]
  exact ⟨fun h A B f hf=>(h (qv f hf)).1,fun h E=>(txi M E).2 (h E.f E.injective_f)⟩
 have hre: rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))=Set.univ := by ext E; simp [rightOrth]
 have hpure: rightOrth (Set.univ: Set (ModuleCat.{u} Rᵐᵒᵖ)) = {E | IsPureLeft E} := by
  ext E; simp [rightOrth,IsPureLeft]
 have hle: leftOrth (∅ : Set (LeftShortExact.{u} R))=Set.univ := by ext M; simp [leftOrth]
 refine ⟨hgc, ⟨hdual⟩, hflat, ?_, hpure, ?_⟩
 · rw [hre,hflat]
 · rw [hle,hpure]

/-! ### Generator independence, coproducts, filtered colimits, and Govorov-Lazard theorem -/

private lemma ze (R : Type u) [Ring R] : IsSeparator (rrm R) :=
 (isSeparator_def _).2 fun _ _ _ _ hfg=>mhe <| lxt fun x => by
  let hlin: (rrm R: Type u) →ₗ[Rᵐᵒᵖ] _ :=
   { toFun := fun r => op r • x
     map_add':=fun r s=>by rw [moa,add_smul]
     map_smul':=fun r s=>by
      change op (s*unop r)•x=r•(op s•x); rw [op_mul,op_unop,mul_smul] }
  simpa [hlin,one_smul] using congrArg (fun t: rrm R ⟶ _=>t.hom (1: R)) (hfg (moh hlin))
private lemma zf (R : Type u) [Ring R] :
 IFR (rrm R) := by
 intro A B f hf x y hxy; apply (qr R A).injective
 apply hf
 have hcomm: ∀ z, qr R B (balancedLTensor (rrm R) f.hom z) =
  f.hom (qr R A z) := by
  refine qi (by simp only [map_zero]) (fun r a => ?_) (fun u v hu hv => ?_)
  · change r•f.hom a=f.hom (r•a); exact (f.hom.map_smul r a).symm
  · rw [map_add,map_add,map_add,map_add,hu,hv]
 rw [← hcomm,← hcomm,hxy]
private noncomputable def zg {S : Type u} [Ring S] {ι : Type u}
 (F : ι → ModuleCat.{u} S) : Cofan F :=
 letI:=Classical.decEq ι
 Cofan.mk (mco S (⨁ i, ↥(F i))) fun i=>moh (lof S ι (fun j=>↥(F j)) i)
private lemma zh {S : Type*} [Semiring S] {ι : Type*}
 {d : DecidableEq ι} {β : ι → Type*} [∀ i, AddCommMonoid (β i)] [∀ i, Module S (β i)]
 {M : Type*} [AddCommMonoid M] [Module S M] (f : ∀ i, β i →ₗ[S] M) (i : ι) (x : β i) :
 toModule S ι M f (@DirectSum.lof S _ ι β _ _ d i x) = f i x := by
 let _: DecidableEq ι := d; exact toModule_lof S (ι := ι) (M := β) (N:=M) (φ := f) i x
private noncomputable def zj {S : Type u} [Ring S] {ι : Type u}
 (F : ι → ModuleCat.{u} S) : IsColimit (zg F) := by
 letI: DecidableEq ι := Classical.decEq ι
 refine Cofan.IsColimit.mk (zg F) (fun s=>moh (toModule S ι (↥s.pt) fun i=>(s.inj i).hom))
  (fun s i=>mhe <| lxt fun x=>zh (fun j=>(s.inj j).hom) i x)
  (fun s m hm=>mhe <| lxt fun z => by
   refine dio z ((map_zero m.hom).trans (map_zero _).symm) (fun i x => ?_)
    (fun a b ha hb=>(m.hom.map_add a b).trans
     ((congrArg₂ (· + ·) ha hb).trans (map_add _ a b).symm))
   have h: m.hom (DirectSum.of (fun j=>↥(F j)) i x)=(s.inj i).hom x :=
    dcf (congrArg mhh (hm i)) x
   have hr: toModule S ι (↥s.pt) (fun j=>(s.inj j).hom)
    (DirectSum.of (fun j=>↥(F j)) i x)=(s.inj i).hom x :=
    zh (fun j=>(s.inj j).hom) i x
   exact h.trans hr.symm)
private lemma zk {S : Type*} [Semiring S] {ι : Type*} [DecidableEq ι]
 {β : ι → Type*} [∀ i, AddCommMonoid (β i)] [∀ i, Module S (β i)]
 {i j : ι} (hne : i ≠ j) (x : β i) : (lof S ι β i x) j = 0 := by
 rw [lof_eq_of,DirectSum.of_eq_of_ne i j x hne.symm]
private lemma zl {S : Type*} [Semiring S] {ι : Type*} [DecidableEq ι]
 {β : ι → Type*} [∀ i, AddCommMonoid (β i)] [∀ i, Module S (β i)]
 (i : ι) (x : β i) : (lof S ι β i x) i = x := by
 rw [lof_eq_of,DirectSum.of_eq_same]
private lemma zm (S : Type*) [Semiring S] {ι : Type*} [DecidableEq ι]
 {β : ι → Type*} [∀ i, AddCommMonoid (β i)] [∀ i, Module S (β i)]
 [∀ (i : ι) (x : β i), Decidable (x ≠ 0)]
 (m : ⨁ i, β i) : m = ∑ i ∈ m.support, lof S ι β i (m i) := by
 ext k; rw [dsa]; by_cases hk: k∈m.support
 · rw [fss k (fun b _ hb=>zk hb (m b)) (fun h=>(h hk).elim),zl]
 · refine (nms.1 hk).trans (Eq.symm ?_)
   exact fsz fun b hb=>zk (fun h=>hk (by rw [← h]; exact hb)) (m b)
private lemma zn {S : Type*} [CommSemiring S] {M : Type*} [AddCommMonoid M]
 [Module Sᵐᵒᵖ M] (a b : S) (x : M) :
 op (a * b) • x = op a • (op b • x) := by
 rw [mul_comm a b,op_mul,mul_smul]
private def zo {S : Type u} [CommRing S] {A B : Type u}
 [AddCommGroup A] [Module S A] [AddCommGroup B] [Module S B] (f : A →ₗ[S] B) :
 crm (R := S) A ⟶ crm (R := S) B :=
 letI:=(crm (R:=S) A).isModule
 letI:=(crm (R:=S) B).isModule
 moh (X:=crm (R:=S) A) (Y:=crm (R:=S) B)
  { toFun := f, map_add' := f.map_add
    map_smul':=fun s a=>f.map_smul (unop s) a }
private def zp {S : Type u} [CommRing S] {A : Type u}
 [AddCommGroup A] [Module S A] {M : ModuleCat.{u} Sᵐᵒᵖ}
 (f : A →+ M) (hf : ∀ (r : S) (a : A), f (r • a) = op r • f a) :
 crm (R := S) A ⟶ M :=
 letI:=(crm (R:=S) A).isModule
 moh (X:=crm (R:=S) A) (Y:=M)
  { toFun := f, map_add' := f.map_add
    map_smul':=fun s a=>(hf (unop s) a).trans (congrArg (· • f a) (op_unop s)) }
private def zq {S : Type u} [CommRing S] (I : Ideal S) {M : ModuleCat.{u} Sᵐᵒᵖ}
 (y : M) (hy : ∀ r ∈ I, op r • y = 0) :
 crm (R := S) (S ⧸ I) ⟶ M :=
 zp (agl I.toAddSubgroup (amk (fun r: S=>op r•y)
   fun a b => by rw [moa,add_smul]) hy)
  fun s q => by obtain ⟨r,rfl⟩:=qms q; exact zn s r y
private lemma zr {S : Type u} [CommRing S] [IsDomain S]
 [IsPrincipalIdealRing S] {p : S} (hp : Irreducible p) {r : S} (hr : r ≠ 0) :
 ∃ (d : ℕ) (u : S), ¬ p ∣ u ∧ r = p ^ d * u := by
 classical
 have hfin: ∃ m: ℕ, ¬ p ^ (m+1) ∣ r:=FiniteMultiplicity.of_not_isUnit hp.not_isUnit hr
 let d:=Nat.find hfin
 have hdvd: p ^ d ∣ r := by
  rcases Nat.eq_zero_or_pos d with h0 | hpos
  · rw [h0,pow_zero]; exact one_dvd r
  · have:=not_not.1 (find_min hfin (Nat.sub_lt hpos Nat.one_pos))
    rwa [Nat.sub_add_cancel hpos] at this
 obtain ⟨u,hu⟩:=hdvd
 exact ⟨d, u, fun ⟨v,hv⟩=>find_spec hfin ⟨v,hu.trans (by rw [hv,pow_succ,mul_assoc])⟩, hu⟩
private lemma zs {R : Type u} [Ring R] {K0 : Set (ModuleCat.{u} Rᵐᵒᵖ)} (h𝒞 : ICS K0)
 {ι : Type u} (F : ι → ModuleCat.{u} Rᵐᵒᵖ) (hF : ∀ i, F i ∈ K0) :
 mco Rᵐᵒᵖ (⨁ i, ↥(F i)) ∈ K0 :=
 h𝒞.2.1 ι F hF (zg F) ⟨zj F⟩
private lemma zt {R : Type u} [Ring R] {K0 : Set (ModuleCat.{u} Rᵐᵒᵖ)}
 (hiso : ∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ K0 → Nonempty (M ≅ N) → N ∈ K0)
 (hcop : ∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i ∈ K0) →
  ∀ c : Cofan F, Nonempty (IsColimit c) → c.pt ∈ K0)
 {n : ℕ} (F : Fin n → ModuleCat.{u} Rᵐᵒᵖ) (hF : ∀ k, F k ∈ K0) :
 mco Rᵐᵒᵖ (∀ k : Fin n, F k) ∈ K0 := by
 let F': ULift.{u} (Fin n)→ModuleCat.{u} Rᵐᵒᵖ := fun i=>F i.down
 have hds: mco Rᵐᵒᵖ (⨁ i, ↥(F' i))∈K0:=hcop (ULift.{u} (Fin n)) F' (fun i=>hF i.down) (zg F')
   ⟨zj F'⟩
 let eqv: (⨁ i: ULift.{u} (Fin n), ↥(F' i)) ≃ₗ[Rᵐᵒᵖ] (∀ k: Fin n,F k) :=
  { toFun := fun x k => x (ULift.up k)
    invFun:=fun g=>toModule Rᵐᵒᵖ (ULift.{u} (Fin n)) _
     (fun i=>lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) i)
     (∑ k: Fin n,lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) (ULift.up k) (g k))
    map_add':=fun _ _=>rfl
    map_smul':=fun _ _=>rfl
    left_inv:=fun x=>by
     classical
     refine dio x (by simp) (fun i v => ?_) (fun a b ha hb => ?_)
     · simp only [map_sum,toModule_lof]; rw [fss i.down]
       · simp [DirectSum.lof_eq_of]
       · intro b _ hb; have hne: i≠ULift.up b:=fun h=>hb (congrArg ULift.down h).symm
         exact congrArg _ (zk (S:=Rᵐᵒᵖ) (β:=fun j=>↥(F' j)) hne v) |>.trans (map_zero _)
       · intro hi; exact (hi (mem_univ _)).elim
     · simp only [map_sum,toModule_lof] at ha hb ⊢; have hadd: (∑ k: Fin n,
        (DirectSum.lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) (ULift.up k))
         (a (ULift.up k)+b (ULift.up k))) =
        (∑ k: Fin n,(lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) (ULift.up k))
          (a (ULift.up k))) +
        (∑ k: Fin n,(lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) (ULift.up k))
          (b (ULift.up k))) := by
        rw [← sum_add_distrib]; exact fsc rfl fun k _=>map_add _ _ _
       change (∑ k: Fin n,(lof Rᵐᵒᵖ (ULift.{u} (Fin n)) (fun j=>↥(F' j)) (ULift.up k))
         (a (ULift.up k)+b (ULift.up k)))=a+b
       rw [hadd,ha,hb]
    right_inv:=fun g=>by
     classical
     ext k
     simp only [map_sum,toModule_lof,DirectSum.sum_apply]; rw [fss k]
     · simp [DirectSum.lof_eq_of]
     · intro b _ hb; exact zk (S:=Rᵐᵒᵖ) (β :=
       fun j=>↥(F' j)) (fun h=>hb (congrArg ULift.down h)) (g b)
     · intro hk; exact (hk (mem_univ _)).elim }
 exact hiso hds ⟨eqv.toModuleIso⟩
private lemma zu {R : Type u} [Ring R] {K0 : Set (ModuleCat.{u} Rᵐᵒᵖ)} (h𝒞 : ICS K0)
 {M1 M₂ : ModuleCat.{u} Rᵐᵒᵖ} (h₁ : M1 ∈ K0) (h₂ : M₂ ∈ K0) :
 mco Rᵐᵒᵖ (M1 × M₂) ∈ K0 := by
 let F: Fin 2→ModuleCat.{u} Rᵐᵒᵖ := ![M1, M₂]; have hpi: mco Rᵐᵒᵖ (∀ k: Fin 2,F k)∈K0 :=
  zt h𝒞.1 h𝒞.2.1 F (fun k=>by fin_cases k <;> assumption)
 let eqv: (∀ k: Fin 2,F k) ≃ₗ[Rᵐᵒᵖ] M1 × M₂ :=
  { toFun := fun g => (g 0,g 1)
    invFun:=fun p k=>match k with | 0=>p.1 | 1=>p.2
    map_add':=fun _ _=>rfl
    map_smul':=fun _ _=>rfl
    left_inv:=fun g=>by ext k; fin_cases k <;> rfl
    right_inv:=fun _=>rfl }
 exact h𝒞.1 hpi ⟨eqv.toModuleIso⟩

/-- Every separator `G` of `Mod-R` generates the regular right `R`-module `R_R` as a direct summand
of a finite power `G^m`. Hence, for any replete class closed under small coproducts and direct
summands, containing some generator is equivalent to containing `R_R`; consequently
`colimitClosure 𝒜` is itself a member of `{𝒞 | 𝒜 ⊆ 𝒞 ∧ IsColimitSubcat 𝒞}` and its unique
minimum. -/
theorem hasSeparator_iff_regular_mem {R : Type u} [Ring R] :
    (∀ G : ModuleCat.{u} Rᵐᵒᵖ, IsSeparator G →
      ∃ m : ℕ, IsDirectSummandMod (regularRightMod R) (ModuleCat.of Rᵐᵒᵖ (Fin m → G))) ∧
    (∀ 𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ),
      (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ 𝒞 → Nonempty (M ≅ N) → N ∈ 𝒞) →
      (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i ∈ 𝒞) →
        ∀ c : Cofan F, Nonempty (IsColimit c) → c.pt ∈ 𝒞) →
      (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄ (i : N ⟶ M) (r : M ⟶ N),
        i ≫ r = 𝟙 N → M ∈ 𝒞 → N ∈ 𝒞) →
      ((∃ G ∈ 𝒞, IsSeparator G) ↔ regularRightMod R ∈ 𝒞)) ∧
    (∀ 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ),
      𝒜 ⊆ colimitClosure 𝒜 ∧ IsColimitSubcat (colimitClosure 𝒜) ∧
        ∀ 𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ), 𝒜 ⊆ 𝒞 → IsColimitSubcat 𝒞 → colimitClosure 𝒜 ⊆ 𝒞) := by
 have hfin: ∀ G: ModuleCat.{u} Rᵐᵒᵖ, IsSeparator G →
  ∃ m: ℕ, IsDirectSummandMod (rrm R) (mco Rᵐᵒᵖ (Fin m→G)) := by
  intro G hG; let I: Submodule Rᵐᵒᵖ (rrm R) := ⨆ h: G ⟶ rrm R, range h.hom
  have hItop: I = ⊤ := by
   by_contra hne; let Q:=mco Rᵐᵒᵖ ((rrm R: Type u) ⧸ I); let q: rrm R ⟶ Q:=moh (mkQ I)
   have hq0: q ≠ 0 := by
    intro h0; apply hne
    rw [eq_top_iff]; intro x _; have hx: mkQ I x=0:=congrArg (fun k: rrm R ⟶ Q=>k x) h0
    exact (sez I).1 hx
   refine hq0 ((isSeparator_def G).1 hG q 0 fun h=>mhe <| lxt fun x => ?_)
   exact (sez I).2 (Submodule.mem_iSup_of_mem h ⟨x,rfl⟩)
  have h1: (1: rrm R)∈I:=hItop ▸ mem_top; rw [Submodule.mem_iSup_iff_exists_finsupp] at h1
  obtain ⟨f,hsupp,hsum⟩:=h1
  classical
  let S:=f.support; let e:=S.equivFin; let retLin: (Fin S.card→G) →ₗ[Rᵐᵒᵖ] rrm R :=
   { toFun := fun v => ∑ k : Fin S.card, (e.symm k).1 (v k)
     map_add':=fun v1 v2 => by simp only [Pi.add_apply,map_add,sum_add_distrib]
     map_smul':=fun r v => by simp only [Pi.smul_apply,map_smul,smul_sum]; rfl }
  have hpick: ∀ s: S, ∃ g: G, s.1.hom g=f s.1:=fun s=>hsupp s.1
  let g0: Fin S.card→G:=fun k=>Classical.choose (hpick (e.symm k))
  have hg0: retLin g0=(1: R) := by
   change (∑ k: Fin S.card, (e.symm k).1 (g0 k))=(1: R)
   have hstep: ∀ k: Fin S.card, (e.symm k).1 (g0 k)=f (e.symm k).1 :=
    fun k=>Classical.choose_spec (hpick (e.symm k))
   simp_rw [hstep]; have h1: (∑ k: Fin S.card,f (e.symm k).1)=∑ s: S,f s.1 :=
    Fintype.sum_equiv e.symm _ _ fun _=>rfl
   rw [h1,Finset.sum_coe_sort S fun t=>f t]
   exact hsum
  let secLin: (rrm R: Type u) →ₗ[Rᵐᵒᵖ] (Fin S.card→G) :=
   { toFun := fun r k => op r • g0 k
     map_add':=fun r s=>funext fun _=>by rw [moa,add_smul]; rfl
     map_smul':=fun r s => by
      ext k
      change op (s*unop r)•g0 k=r•(op s•g0 k); rw [op_mul,op_unop,mul_smul] }
  refine ⟨S.card,moh secLin,moh retLin,mhe <| lxt fun r => ?_⟩
  change retLin (secLin r)=r; have hsec: secLin r=op r•g0:=rfl; rw [hsec,map_smul,hg0]
  exact one_mul r
 have hgen: ∀ 𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ),(∀ ⦃M N: ModuleCat.{u} Rᵐᵒᵖ⦄,M ∈ 𝒞 → Nonempty (M ≅ N)→N ∈
   𝒞) →
  (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i,F i ∈ 𝒞) →
   ∀ c: Cofan F, Nonempty (IsColimit c)→c.pt ∈ 𝒞) →
  (∀ ⦃M N: ModuleCat.{u} Rᵐᵒᵖ⦄ (i: N ⟶ M) (r: M ⟶ N), i≫r = 𝟙 N→M ∈ 𝒞 → N ∈ 𝒞) →
  ((∃ G ∈ 𝒞,IsSeparator G)↔rrm R ∈ 𝒞) := by
  intro 𝒞 hiso hcop hsum; refine ⟨?_, fun hR=>⟨rrm R,hR,ze R⟩⟩
  rintro ⟨G,hGmem,hGsep⟩; obtain ⟨m,i,r,hir⟩:=hfin G hGsep
  exact hsum i r hir (zt hiso hcop (fun _: Fin m=>G) fun _=>hGmem)
 refine ⟨hfin,hgen,fun 𝒜 => ?_⟩
 refine ⟨fun M hM 𝒞 h𝒞 => h𝒞.1 hM, ?_, fun 𝒞 h𝒜 h𝒞 => ssi ⟨h𝒜,h𝒞⟩⟩
 refine ⟨?_,?_,?_,?_,?_⟩
 · intro M N hM hMN 𝒞 h𝒞; exact h𝒞.2.1 (hM 𝒞 h𝒞) hMN
 · intro ι F hF c hc 𝒞 h𝒞; exact h𝒞.2.2.1 ι F (fun i=>hF i 𝒞 h𝒞) c hc
 · intro J _ _ F hF c hc 𝒞 h𝒞; exact h𝒞.2.2.2.1 J F (fun j=>hF j 𝒞 h𝒞) c hc
 · intro M N i r hir hM 𝒞 h𝒞; exact h𝒞.2.2.2.2.1 i r hir (hM 𝒞 h𝒞)
 · refine ⟨rrm R,fun 𝒞 h𝒞 => ?_,ze R⟩
   exact (hgen 𝒞 h𝒞.2.1 h𝒞.2.2.1 h𝒞.2.2.2.2.1).1 h𝒞.2.2.2.2.2
open Mathoverflow424900 renaming hasSeparator_iff_regular_mem -> hsp
private lemma zv {R : Type u} [Ring R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : ICS (colimitClosure A9) :=
 ((hsp (R:=R)).2.2 A9).2.1

/-! ### Closure of `leftOrth ℬ` under isomorphisms, coproducts, filtered colimits, summands -/

private lemma zw {R : Type u} [Ring R] {M N : ModuleCat.{u} Rᵐᵒᵖ}
 (e : M ≅ N) {E : LeftShortExact.{u} R} (hM : TensorExact M E) : TensorExact N E := by
 rw [txi] at hM ⊢; intro x y hxy
 have h1: balancedRTensor e.inv.hom E.B (balancedLTensor N E.f.hom x) =
  balancedRTensor e.inv.hom E.B (balancedLTensor N E.f.hom y):=congrArg _ hxy
 have hnat: ∀ (P Q: ModuleCat.{u} R) (f: P ⟶ Q) (z: BT R N P),
  balancedRTensor e.inv.hom Q (balancedLTensor N f.hom z) =
   balancedLTensor M f.hom (balancedRTensor e.inv.hom P z) :=
  fun P Q f=>qi (by simp only [map_zero]) (fun _ _=>rfl)
   (fun u v hu hv=>by rw [map_add,map_add,map_add,map_add,hu,hv])
 rw [hnat _ _ E.f,hnat _ _ E.f] at h1; have h2:=hM h1; have hrinv: ∀ z: BT R N E.A,
  balancedRTensor e.hom.hom E.A (balancedRTensor e.inv.hom E.A z)=z := by
  intro z; change ((balancedRTensor e.hom.hom E.A).comp (balancedRTensor e.inv.hom E.A)) z=z
  rw [← qq]
  have hcomp: e.hom.hom.comp e.inv.hom=LinearMap.id := by ext m; exact e.inv_hom_id_apply m
  rw [hcomp,qp]; rfl
 rw [← hrinv x,← hrinv y,h2]
private lemma zx {R : Type u} [Ring R] {M N : ModuleCat.{u} Rᵐᵒᵖ}
 (i : N ⟶ M) (r : M ⟶ N) (hir : i ≫ r = 𝟙 N) {E : LeftShortExact.{u} R}
 (hM : TensorExact M E) : TensorExact N E := by
 rw [txi] at hM ⊢; have hnat: ∀ (P Q: ModuleCat.{u} R) (f: P ⟶ Q) (z: BT R N P),
  balancedRTensor i.hom Q (balancedLTensor N f.hom z) =
   balancedLTensor M f.hom (balancedRTensor i.hom P z) :=
  fun P Q f=>qi (by simp only [map_zero]) (fun _ _=>rfl)
   (fun u v hu hv=>by rw [map_add,map_add,map_add,map_add,hu,hv])
 have hret: ∀ z: BT R N E.A,
  balancedRTensor r.hom E.A (balancedRTensor i.hom E.A z)=z := by
  intro z; change ((balancedRTensor r.hom E.A).comp (balancedRTensor i.hom E.A)) z=z; rw [← qq]
  have hcomp: r.hom.comp i.hom=LinearMap.id := by ext n; exact congrArg (fun k: N ⟶ N=>k n) hir
  rw [hcomp,qp]; rfl
 intro x y hxy; have h1: balancedRTensor i.hom E.B (balancedLTensor N E.f.hom x) =
  balancedRTensor i.hom E.B (balancedLTensor N E.f.hom y):=congrArg _ hxy
 rw [hnat _ _ E.f,hnat _ _ E.f] at h1; rw [← hret x,← hret y,hM h1]
private lemma zy {R : Type u} [Ring R] {ι : Type u} (F : ι → ModuleCat.{u} Rᵐᵒᵖ) {E :
  LeftShortExact.{u} R}
 (hF : ∀ i, TensorExact (F i) E) :
 TensorExact (mco Rᵐᵒᵖ (⨁ i, ↥(F i))) E := by
 classical
 rw [txi]
 let proj: ∀ i : ι, (⨁ j, ↥(F j)) →ₗ[Rᵐᵒᵖ] F i:=fun i =>
  DirectSum.component Rᵐᵒᵖ ι (fun j=>↥(F j)) i
 let incl: ∀ i : ι, F i →ₗ[Rᵐᵒᵖ] (⨁ j, ↥(F j)):=fun i=>lof Rᵐᵒᵖ ι (fun j=>↥(F j)) i
 have hdecomp: ∀ (P: ModuleCat.{u} R) (z: BT R (⨁ j, ↥(F j)) P), ∃ S: Finset ι, z=∑ i∈S,
   balancedRTensor (incl i) P (balancedRTensor (proj i) P z) := by
  intro P; refine qi ⟨∅,Finset.sum_empty.symm⟩ ?_ ?_
  · intro m p; refine ⟨m.support,?_⟩; have hm: m=∑ i∈m.support,incl i (proj i m):=zm Rᵐᵒᵖ m
    conv_lhs=>rw [hm]
    have hsum_tmul: ∀ (T: Finset ι) (g: ι → ⨁ j,↥(F j)),
     balancedTmul R (∑ i∈T,g i) p=∑ i∈T,balancedTmul R (g i) p := by
     intro T g
     induction T using fio with
     | empty=>rw [Finset.sum_empty,Finset.sum_empty,qd]
     | insert a s ha ih=>rw [sum_insert ha,qb,ih,sum_insert ha]
    rw [hsum_tmul]; refine fsc rfl fun i _ => ?_
    exact congrArg (fun v=>balancedTmul R (incl i v) p) rfl
  · rintro x y ⟨Sx,hx⟩ ⟨Sy,hy⟩; refine ⟨Sx ∪ Sy,?_⟩
    have hexp: ∀ (w: BT R (⨁ j,↥(F j)) P) (S T: Finset ι),S⊆T →
     w=(∑ i∈S,balancedRTensor (incl i) P (balancedRTensor (proj i) P w)) →
     w=(∑ i∈T,balancedRTensor (incl i) P (balancedRTensor (proj i) P w)) := by
     intro w S T hST hw
     have hzero: ∀ k ∉ S,balancedRTensor (proj k) P w=0 := by
      intro k hk; conv_lhs=>rw [hw]
      rw [map_sum]; refine fsz fun i hi => ?_
      have hne: i≠k:=fun h=>hk (h ▸ hi); have hpi: (proj k).comp (incl i)=0 :=
       lxt fun v=>zk (S:=Rᵐᵒᵖ) (β:=fun j=>↥(F j)) hne v
      change ((balancedRTensor (proj k) P).comp (balancedRTensor (incl i) P)) _=0; rw [← qq,hpi]
      exact qi (P:=fun t=>balancedRTensor (0: F i →ₗ[Rᵐᵒᵖ] F k) P t=0) (map_zero _)
       (fun _ _=>qd _)
       (fun _ _ ha hb=>by rw [map_add,ha,hb,add_zero]) _
     rw [← Finset.sum_subset hST fun k _ hk=>by rw [hzero k hk,map_zero]]
     exact hw
    have hx':=hexp x Sx (Sx ∪ Sy) Finset.subset_union_left hx
    have hy':=hexp y Sy (Sx ∪ Sy) Finset.subset_union_right hy; conv_lhs=>rw [hx',hy']
    rw [← sum_add_distrib]; exact fsc rfl fun i _=>by rw [map_add,map_add]
 intro z₁ z2 hz
 have hsub: balancedLTensor (⨁ j, ↥(F j)) E.f.hom (z₁ - z2)=0 := by rw [map_sub,hz,sub_self]
 obtain ⟨S,hS⟩:=hdecomp E.A (z₁ - z2); suffices h0: z₁ - z2=0 by exact sub_eq_zero.1 h0
 rw [hS]; refine fsz fun i _ => ?_
 suffices hpi: balancedRTensor (proj i) E.A (z₁ - z2)=0 by rw [hpi,map_zero]
 apply (hF i).1
 rw [map_zero]; have hnat: ∀ w: BT R (⨁ j, ↥(F j)) E.A,
  balancedLTensor (F i) E.f.hom (balancedRTensor (proj i) E.A w) =
   balancedRTensor (proj i) E.B (balancedLTensor (⨁ j,↥(F j)) E.f.hom w) :=
  qi (by simp only [map_zero]) (fun _ _=>rfl)
   (fun a b ha hb=>by rw [map_add,map_add,map_add,map_add,ha,hb])
 rw [hnat,hsub,map_zero]
private lemma zz {S : Type u} [Ring S] {J : Type u} [SmallCategory J] [IsFiltered J]
 (F : J ⥤ ModuleCat.{u} S) {i j : J} (xi : F.obj i) (yj : F.obj j) :
 fmk.{u, u} F ⟨i, xi⟩ =
  fmk.{u, u} F ⟨j, yj⟩ ↔
  ∃ (k: J) (f: i ⟶ k) (g: j ⟶ k), F.map f xi=F.map g yj := by
 let U: J ⥤ Type u:=F ⋙ forget (ModuleCat.{u} S); exact (Functor.ιColimitType_eq_iff U xi yj).trans
  (iff_of_eq (congrFun (congrFun (Types.FilteredColimit.rel_eq_eqvGen_colimitTypeRel U)
   ⟨i,xi⟩) ⟨j,yj⟩).symm)
private def wa {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R)
 (x y : Σ a : J, BT R (F.obj a) P) : Prop :=
 ∃ (k: J) (f: x.1 ⟶ k) (g: y.1 ⟶ k),
  balancedRTensor (F.map f).hom P x.2=balancedRTensor (F.map g).hom P y.2
private lemma wb {R : Type u} [Ring R] {J : Type u} [SmallCategory J] [IsFiltered J]
 (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R) :
 Equivalence (wa F P) :=
 ⟨fun x=>⟨x.1,𝟙 x.1,𝟙 x.1,rfl⟩, fun ⟨k,f,g,h⟩=>⟨k,g,f,h.symm⟩,
  fun ⟨k1,f1,g₁,h₁⟩ ⟨k2,f2,g2,h₂⟩ => by
   let v1:=ltm k1 k2; let v2:=rtm k1 k2; let e:=IsFiltered.coeqHom (g₁≫v1) (f2≫v2)
   have hc: g₁≫v1≫e=f2≫v2≫e := by
    simpa [cas] using icc (g₁≫v1) (f2≫v2)
   have st: ∀ {a b c: J} (p: a ⟶ b) (q: b ⟶ c) (t: BT R (F.obj a) P),
    balancedRTensor (F.map (p≫q)).hom P t =
     balancedRTensor (F.map q).hom P (balancedRTensor (F.map p).hom P t) :=
    fun p q _=>by rw [F.map_comp,ModuleCat.hom_comp,qq]; rfl
   exact ⟨_,f1≫v1≫e,g2≫v2≫e,by rw [st f1,h₁,← st g₁,hc,st f2,h₂,← st g2]⟩⟩
private lemma wc {J : Type u} [SmallCategory J] {a b1 b2 c d : J}
 {u1 : a ⟶ b1} {v1 : b1 ⟶ c} {u2 : a ⟶ b2} {v2 : b2 ⟶ c}
 (h : u1 ≫ v1 = u2 ≫ v2) (e : c ⟶ d) : u1 ≫ v1 ≫ e = u2 ≫ v2 ≫ e :=
 (cas u1 v1 e).symm.trans ((congrArg (· ≫ e) h).trans (cas u2 v2 e))
private lemma wd {J : Type u} [SmallCategory J] [IsFiltered J] {a b1 b2 c : J}
 (u1 : a ⟶ b1) (v1 : b1 ⟶ c) (u2 : a ⟶ b2) (v2 : b2 ⟶ c) :
 ∃ (d : J) (e : c ⟶ d), u1 ≫ v1 ≫ e = u2 ≫ v2 ≫ e :=
 ⟨_, IsFiltered.coeqHom (u1≫v1) (u2≫v2), (cas u1 v1 _).symm.trans
  ((icc (u1≫v1) (u2≫v2)).trans (cas u2 v2 _))⟩
private noncomputable def we {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R)
 (x y : Σ a : J, BT R (F.obj a) P) : Quot (wa F P) :=
 Quot.mk _ ⟨ifm x.1 y.1, balancedRTensor (F.map (ltm x.1 y.1)).hom P x.2 +
   balancedRTensor (F.map (rtm x.1 y.1)).hom P y.2⟩
private lemma wf {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R) {a b c : J} (p : a ⟶ b) (q : b ⟶ c)
 (z : BT R (F.obj a) P) :
 balancedRTensor (F.map q).hom P (balancedRTensor (F.map p).hom P z) =
  balancedRTensor (F.map (p ≫ q)).hom P z := by
 rw [F.map_comp,ModuleCat.hom_comp,qq]; rfl
private lemma wg {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R)
 (x y : Σ a : J, BT R (F.obj a) P) :
 we F P x y = we F P y x := by
 let a1:=ifm x.1 y.1; let a2:=ifm y.1 x.1
 obtain ⟨_,e2,h₁⟩:=wd (ltm x.1 y.1) (ltm a1 a2) (rtm y.1 x.1) (rtm a1 a2)
 obtain ⟨d,e₃,h₂⟩:=wd (rtm x.1 y.1) (ltm a1 a2≫e2) (ltm y.1 x.1) (rtm a1 a2≫e2)
 refine Quot.sound ⟨d,(ltm a1 a2≫e2)≫e₃,(rtm a1 a2≫e2)≫e₃,?_⟩; simp only [map_add,wf]
 rw [wc h₁ e₃,h₂,add_comm]
private lemma wh {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R)
 (x y1 y2 : Σ a : J, BT R (F.obj a) P) (hr : wa F P y1 y2) :
 we F P x y1 = we F P x y2 := by
 rcases hr with ⟨k,f,g,h⟩; let m1:=ifm x.1 y1.1; let m2:=ifm x.1 y2.1; let t₀:=ifm m1 m2
 let w1:=ltm m1 m2≫ltm t₀ k; let w2:=rtm m1 m2≫ltm t₀ k; let wk:=rtm t₀ k
 obtain ⟨_,e2,hx⟩:=wd (ltm x.1 y1.1) w1 (ltm x.1 y2.1) w2
 obtain ⟨_,e₃,hy₁⟩:=wd (rtm x.1 y1.1) (w1≫e2) f (wk≫e2)
 obtain ⟨d,e₄,hy₂⟩:=wd (rtm x.1 y2.1) ((w2≫e2)≫e₃)
  g ((wk≫e2)≫e₃)
 refine Quot.sound ⟨d,((w1≫e2)≫e₃)≫e₄,((w2≫e2)≫e₃)≫e₄,?_⟩
 have cg {a b: J} {u v: a ⟶ b} (p: u=v) (z) :
  balancedRTensor (F.map u).hom P z=balancedRTensor (F.map v).hom P z := by rw [p]
 refine (map_add _ _ _).trans ((congrArg₂ (· + ·) ?_ ?_).trans (map_add _ _ _).symm)
 · exact (wf F P _ _ x.2).trans ((cg (wc (wc hx e₃) e₄) x.2).trans (wf F P _ _ x.2).symm)
 · refine (wf F P _ _ y1.2).trans ((cg (wc hy₁ e₄) y1.2).trans ?_)
   refine (wf F P f _ y1.2).symm.trans ((congrArg _ h).trans ?_)
   exact (wf F P g _ y2.2).trans ((cg hy₂.symm y2.2).trans (wf F P _ _ y2.2).symm)
private noncomputable def wi {R : Type u} [Ring R] {J : Type u} [SmallCategory J]
 [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R) :
 Quot (wa F P) → Quot (wa F P) → Quot (wa F P) :=
 Quot.lift₂ (we F P) (wh F P) fun x1 x₂ y hr =>
  (wg F P x1 y).trans ((wh F P y x1 x₂ hr).trans (wg F P y x₂))
private lemma wj {R : Type u} [Ring R] {J : Type u} [SmallCategory J] [IsFiltered J]
 (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) (P : ModuleCat.{u} R) (a : J)
 (x y : BT R (F.obj a) P) :
 wi F P (Quot.mk _ ⟨a, x⟩) (Quot.mk _ ⟨a, y⟩) = Quot.mk _ ⟨a, x + y⟩ := by
 let e:=IsFiltered.coeqHom (ltm a a) (rtm a a)
 have hc: rtm a a≫e=ltm a a≫e:=(icc _ _).symm
 refine Quot.sound ⟨_,e,ltm a a≫e,?_⟩
 refine (map_add _ _ _).trans
  ((congrArg₂ (· + ·) (wf F P _ e x) ?_).trans (map_add _ _ _).symm)
 refine (wf F P (rtm a a) e y).trans ?_
 exact congrArg (fun k: a ⟶ _=>balancedRTensor (F.map k).hom P y) hc

private lemma wl {R : Type u} [Ring R]
 (J : Type u) [SmallCategory J] [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ)
 (P : ModuleCat.{u} R) (j : J) (w : BT R (F.obj j) P)
 (hw : balancedRTensor (fcm.{u, u} F j).hom P w = 0) :
 ∃ (k : J) (u : j ⟶ k), balancedRTensor (F.map u).hom P w = 0 := by
 let C:=fcl.{u, u} F; let Q:=Quot (wa F P); have hmap: ∀ {a b: J} (f: a ⟶ b) (x: BT R (F.obj a) P),
  (Quot.mk _ ⟨b,balancedRTensor (F.map f).hom P x⟩: Q)=Quot.mk _ ⟨a,x⟩ :=
  fun f x=>Quot.sound ⟨_,𝟙 _,f,by rw [F.map_id,ModuleCat.hom_id,qp]; rfl⟩
 let q0: Q:=Quot.mk _ ⟨j,0⟩
 have hq0: ∀ a: J, (Quot.mk _ ⟨a,0⟩: Q)=q0:=fun a =>
  Quot.sound ⟨_,ltm a j,rtm a j,by rw [map_zero,map_zero]⟩
 let qneg: Q→Q:=Quot.lift (fun x=>Quot.mk _ ⟨x.1,-x.2⟩)
  fun _ _ ⟨k,f,g,h⟩=>Quot.sound ⟨k,f,g,by rw [map_neg,map_neg,h]⟩
 let: AddCommGroup Q :=
  { add := wi F P,zero := q0,neg := qneg
    nsmul:=@nsmulRec Q ⟨q0⟩ ⟨wi F P⟩
    zsmul:=@zsmulRec Q ⟨q0⟩ ⟨wi F P⟩ ⟨qneg⟩ (@nsmulRec Q ⟨q0⟩ ⟨wi F P⟩)
    add_assoc:=Quot.ind fun ⟨a,x⟩=>Quot.ind fun ⟨b,y⟩=>Quot.ind fun ⟨c,z⟩ => by
     let ua:=ltm a b≫ltm (ifm a b) c; let ub:=rtm a b≫ltm (ifm a b) c
     let uc:=rtm (ifm a b) c; change wi F P (wi F P _ _) _=wi F P _ (wi F P _ _)
     rw [← hmap ua x,← hmap ub y,← hmap uc z,wj,wj,wj,wj,add_assoc]
    zero_add:=Quot.ind fun ⟨a,x⟩ => by change wi F P q0 _=_; rw [← hq0 a,wj,zero_add]
    add_zero:=Quot.ind fun ⟨a,x⟩ => by change wi F P _ q0=_; rw [← hq0 a,wj,add_zero]
    neg_add_cancel:=Quot.ind fun ⟨a,x⟩ =>
     (wj F P a (-x) x).trans (by rw [neg_add_cancel]; exact hq0 a)
    add_comm:=Quot.ind fun ⟨a,x⟩=>Quot.ind fun ⟨b,y⟩ => by
     change wi F P _ _=wi F P _ _; rw [← hmap (ltm a b) x,← hmap (rtm a b) y,wj,wj,add_comm] }
 let mkQ: C→P→Q:=fun c p =>
  let hs:=fms F c
  Quot.mk _ ⟨Classical.choose hs,balancedTmul R (Classical.choose (Classical.choose_spec hs)) p⟩
 have hmkQ: ∀ (a: J) (x: F.obj a) (p: P),
  mkQ (fmk F ⟨a,x⟩) p=Quot.mk _ ⟨a,balancedTmul R x p⟩ :=
  fun a x p=>by
   obtain ⟨k,u1,u2,hu⟩:=(zz F _ _).1 (Classical.choose_spec (Classical.choose_spec (fms F
     (fmk F ⟨a,x⟩))))
   exact Quot.sound ⟨k,u1,u2,congrArg (balancedTmul R · p) hu⟩
 let Ps: BT R C P →+ Q:=qk (amk (fun c=>amk (fun p=>mkQ c p) fun p1 p₂ => by
   obtain ⟨a,x,rfl⟩:=fms F c; rw [hmkQ,hmkQ,hmkQ,qc]; exact (wj F P a _ _).symm)
  fun c1 c2=>axt fun p=>by
   obtain ⟨j1,x1,rfl⟩:=fms F c1; obtain ⟨j2,x₂,rfl⟩:=fms F c2; let u1:=ltm j1 j2; let u2:=rtm j1 j2
   change mkQ (fmk F ⟨j1,x1⟩ +
    fmk F ⟨j2,x₂⟩) p =
    wi F P (mkQ (fmk F ⟨j1,x1⟩) p)
     (mkQ (fmk F ⟨j2,x₂⟩) p)
   rw [fca F ⟨j1,x1⟩ ⟨j2,x₂⟩ (ifm j1 j2) u1 u2,hmkQ,hmkQ,hmkQ,qb]; exact (wj F P (ifm j1 j2)
    (balancedTmul R (F.map u1 x1) p) (balancedTmul R (F.map u2 x₂) p)).symm.trans
    (congrArg₂ (wi F P) (hmap u1 (balancedTmul R x1 p)) (hmap u2 (balancedTmul R x₂ p))))
  fun r c p=>by
   obtain ⟨a,x,rfl⟩:=fms F c
   change mkQ (fmk F ⟨a,op r•x⟩) p=mkQ _ (r•p); rw [hmkQ,hmkQ,qa]
 have hΨ : Ps.comp (balancedRTensor (fcm.{u,u} F j).hom P) =
  amk (fun z=>Quot.mk _ ⟨j,z⟩) (fun x y=>(wj F P j x y).symm) :=
  qj fun x p=>hmkQ j x p
 have heq: (Quot.mk (wa F P) ⟨j,w⟩: Q)=q0 :=
  (dcf hΨ w).symm.trans ((congrArg Ps hw).trans (map_zero Ps))
 have hev:=wb F P; obtain ⟨k,u1,_,hu⟩: wa F P ⟨j,w⟩ ⟨j,0⟩ :=
  Relation.EqvGen.rec (fun _ _ hr=>hr) hev.1 (fun _ _ _=>hev.2)
   (fun _ _ _ _ _=>hev.3) (Quot.eqvGen_exact heq)
 exact ⟨k,u1,hu.trans (map_zero _)⟩
private lemma wn {R : Type u} [Ring R]
 (J : Type u) [SmallCategory J] [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ)
 {E : LeftShortExact.{u} R} (hF : ∀ j, TensorExact (F.obj j) E) :
 TensorExact (fcl.{u, u} F) E := by
 rw [txi]; let C:=fcl.{u, u} F; let ι : ∀ j: J, F.obj j ⟶ C:=fcm F; have hstage: ∀ z: BT R C E.A,
  ∃ (j: J) (w: BT R (F.obj j) E.A),balancedRTensor (ι j).hom E.A w=z :=
  qi ⟨IsFiltered.nonempty.some,0,map_zero _⟩ (fun m p=>by
    obtain ⟨j,x,rfl⟩:=fms F m; exact ⟨j,balancedTmul R x p,rfl⟩)
   (fun _ _ ⟨jx,wx,hwx⟩ ⟨jy,wy,hwy⟩ => by
    subst hwx; subst hwy; refine ⟨ifm jx jy,balancedRTensor (F.map (ltm jx jy)).hom E.A wx +
      balancedRTensor (F.map (rtm jx jy)).hom E.A wy,?_⟩
    have hl: (ι _).hom.comp (F.map (ltm jx jy)).hom=(ι jx).hom:=lxt (fmm F _)
    have hr: (ι _).hom.comp (F.map (rtm jx jy)).hom=(ι jy).hom:=lxt (fmm F _)
    rw [map_add,← AddMonoidHom.comp_apply,← qq,hl,← AddMonoidHom.comp_apply,← qq,hr])
 have hnat: ∀ {M1 M₂: ModuleCat.{u} Rᵐᵒᵖ} (ph: M1 →ₗ[Rᵐᵒᵖ] M₂) (v: BT R M1 E.A),
  balancedRTensor ph E.B (balancedLTensor M1 E.f.hom v) =
   balancedLTensor M₂ E.f.hom (balancedRTensor ph E.A v):=fun ph =>
  qi (by simp only [map_zero]) (fun _ _=>rfl)
   (fun a b ha hb=>by rw [map_add,map_add,map_add,map_add,ha,hb])
 intro z₁ z2 hz; refine sub_eq_zero.1 ?_; obtain ⟨j,w,hjw⟩:=hstage (z₁ - z2); rw [← hjw]
 obtain ⟨k,u,hu⟩:=wl J F E.B j
  (balancedLTensor (F.obj j) E.f.hom w) (by rw [hnat,hjw,map_sub,hz,sub_self])
 have hwu: balancedRTensor (F.map u).hom E.A w=0 :=
  (hF k).1 ((hnat (F.map u).hom w ▸ hu).trans (map_zero _).symm)
 have hcomp: (ι k).hom.comp (F.map u).hom=(ι j).hom:=lxt (fmm F u)
 rw [← hcomp,qq,AddMonoidHom.comp_apply,hwu,map_zero]
private lemma wo {R : Type u} [Ring R]
 (B9 : Set (LeftShortExact.{u} R)) : ICS (leftOrth B9) := by
 refine ⟨?_,?_,?_,?_,?_⟩
 · intro M N hM ⟨e⟩ E hE; exact zw e (hM E hE)
 · intro ι F hF c ⟨hc⟩ E hE; let e: mco Rᵐᵒᵖ (⨁ i, ↥(F i)) ≅ c.pt:=cpu (zj F) hc
   exact zw e (zy F fun i=>hF i E hE)
 · intro J _ _ F hF c ⟨hc⟩ E hE; let e: fcl.{u, u} F ≅ c.pt:=cpu (fci.{u,u} F) hc
   exact zw e (wn J F fun j=>hF j E hE)
 · intro M N i r hir hM E hE; exact zx i r hir (hM E hE)
 · exact ⟨rrm R,fun E _=>(txi _ E).2 (zf R E.f E.injective_f),ze R⟩

/-! ### Noncommutative Govorov-Lazard theorem over an arbitrary unital ring `R` -/

private lemma wp {R : Type u} [Ring R] {M : ModuleCat.{u} Rᵐᵒᵖ}
 (hM : IFR M) {l : ℕ} (m : Fin l → M) (r : Fin l → R)
 (hsum : ∑ i : Fin l, op (r i) • m i = 0) :
 ∃ (k : ℕ) (y : Fin k → M) (a : Fin k → Fin l → R),
  (∀ i: Fin l, m i = ∑ j: Fin k, op (a j i) • y j) ∧
   (∀ j: Fin k, ∑ i: Fin l, a j i * r i=0) := by
 let π : (Fin l→R) →ₗ[R] R :=
  { toFun := fun c => ∑ i : Fin l,c i * r i
    map_add':=fun c1 c2=>by simp only [Pi.add_apply,add_mul,Finset.sum_add_distrib]
    map_smul':=fun s c=>by simp [mul_assoc,Finset.mul_sum] }
 let I:=LinearMap.range π; let πI: (Fin l→R) →ₗ[R] I:=LinearMap.rangeRestrict π
 let K:=ker π; let ιK: K →ₗ[R] (Fin l→R):=K.subtype
 have hπIsurj: Surjective πI:=LinearMap.surjective_rangeRestrict π
 have hexact: Exact ιK πI:=fun c =>
  ⟨fun h=>⟨⟨c,congrArg sbv h⟩,rfl⟩,fun ⟨a,ha⟩=>sxt (ha ▸ a.2)⟩
 have hIinj: Injective (balancedLTensor M I.subtype) :=
  hM (A:=mco R I) (B:=mco R R) (moh I.subtype) I.injective_subtype
 let ei: Fin l→(Fin l→R):=fun i=>Pi.single i 1
 let z: BT R M (Fin l→R) := ∑ i: Fin l, balancedTmul R (m i) (ei i)
 have hzI: balancedLTensor M πI z=0 := by
  apply hIinj
  rw [map_zero,← AddMonoidHom.comp_apply,← qo]; have hcomp: I.subtype.comp πI = π:=rfl
  rw [hcomp]; simp only [z,map_sum,qg]
  have hπei: ∀ i: Fin l,π (ei i)=r i := by intro i; simp [π,ei,single_apply]
  simp_rw [hπei]; have hsm: ∀ i: Fin l,balancedTmul R (m i) (r i) =
   balancedTmul R (op (r i)•m i) (1: R) := by
   intro i; rw [qa,smul_eq_mul,mul_one]
  simp_rw [hsm]; have hfin: ∀ (S: Finset (Fin l)),(∑ i∈S,balancedTmul R (op (r i)•m i) (1: R)) =
    balancedTmul R (∑ i∈S,op (r i)•m i) (1: R) := by
   intro S
   classical
   induction S using fio with
   | empty=>rw [Finset.sum_empty,Finset.sum_empty,qd]
   | insert a s ha ih=>rw [sum_insert ha,sum_insert ha,qb,ih]
  rw [hfin fuv,hsum,qd]
 obtain ⟨w,hw⟩:=(qt M hexact hπIsurj z).1 hzI; have hwrep: ∃ (k: ℕ) (y: Fin k→M) (b: Fin k→K),
  w=∑ j: Fin k,balancedTmul R (y j) (b j) := by
  refine qi (P:=fun w=>∃ (k: ℕ) (y: Fin k→M) (b: Fin k→K),
   w=∑ j,balancedTmul R (y j) (b j)) ⟨0,fe0,fe0,Finset.sum_empty.symm⟩ ?_ ?_ w
  · intro y₀ b0; exact ⟨1,fun _=>y₀,fun _=>b0,(Fin.sum_univ_one fun _=>_).symm⟩
  · rintro w1 w2 ⟨k1,y1,b1,rfl⟩ ⟨k2,y2,b2,rfl⟩
    refine ⟨k1+k2,fad y1 y2,fad b1 b2,?_⟩; rw [Fin.sum_univ_add]
    simp only [Fin.addCases_left,Fin.addCases_right]
 obtain ⟨k,y,b,rfl⟩:=hwrep; refine ⟨k,y,fun j i=>(b j).1 i,?_,fun j=>(b j).2⟩
 intro i; let coord: BT R M (Fin l→R) →+ M:=qk (amk (fun x=>amk (fun c=>op (c i)•x)
     (fun c1 c2=>by rw [Pi.add_apply,moa,add_smul]))
    (fun x1 x₂=>axt fun _=>smul_add _ x1 x₂))
   (fun s x c=>by
    change op (c i)•(mop s•x)=op (s*c i)•x; rw [op_mul,mul_smul])
 have hc:=congrArg coord hw; simp only [map_sum,qg,z,coord,ql,AddMonoidHom.mk'_apply,ei] at hc
 rw [fss i (fun x _ hne => by simp [single_eq_of_ne hne.symm])
  (fun hi=>(hi (Finset.mem_univ _)).elim)] at hc
 rw [Pi.single_eq_same,op_one,one_smul] at hc; exact hc.symm
private lemma wq {R : Type u} [Ring R] {M : ModuleCat.{u} Rᵐᵒᵖ} (hM : IFR M) :
 ∀ (t l : ℕ) (rel : Fin t → Fin l → Rᵐᵒᵖ) (w₀ : (Fin l → Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] M),
  (∀ s: Fin t, w₀ (rel s)=0) →
  ∃ (k: ℕ) (v: (Fin l → Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] (Fin k → Rᵐᵒᵖ)) (w: (Fin k → Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] M),
   w.comp v=w₀∧∀ s: Fin t, v (rel s)=0
 | 0, l, _, w₀, _ => ⟨l, LinearMap.id, w₀, LinearMap.comp_id w₀, fun s => fe0 s⟩
 | t + 1, l, rel, w₀, hrel => by
  obtain ⟨n, v, w, hvw, hvrel⟩:=wq hM t l (fun s=>rel s.castSucc) w₀ (fun s=>hrel s.castSucc)
  let c: Fin n → Rᵐᵒᵖ:=v (rel (Fin.last t)); let r: Fin n → R:=fun i=>unop (c i)
  let m: Fin n → M:=fun i=>w (Pi.single i 1)
  have hc_decomp: c = ∑ i: Fin n, c i • (Pi.single i 1: Fin n → Rᵐᵒᵖ) := by
   ext j
   simp [single_apply]
  have hsum: ∑ i: Fin n, op (r i)•m i=0 := by
   have h1: w c=0 := by
    change (w.comp v) (rel (Fin.last t))=0; rw [hvw]; exact hrel (Fin.last t)
   rw [hc_decomp,map_sum] at h1; simpa [r,m,map_smul] using h1
  obtain ⟨k,y,a,hm,har⟩:=wp hM m r hsum; let θ: (Fin n→Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] (Fin k→Rᵐᵒᵖ) :=
   { toFun := fun u j => ∑ i : Fin n, u i * op (a j i)
     map_add':=fun u1 u2=>by ext j; simp only [Pi.add_apply,add_mul,Finset.sum_add_distrib]
     map_smul':=fun s u=>by ext j; simp [mul_assoc,Finset.mul_sum] }
  let w': (Fin k→Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] M :=
   { toFun := fun z => ∑ j : Fin k, z j • y j
     map_add':=fun z₁ z2=>by simp only [Pi.add_apply,add_smul,Finset.sum_add_distrib]
     map_smul':=fun s z=>by simp [mul_smul,Finset.smul_sum] }
  have hw'θ: w'.comp θ = w:=lxt fun u=>by
   have hu: u=∑ i: Fin n, u i•(Pi.single i (1: Rᵐᵒᵖ): Fin n→Rᵐᵒᵖ) :=
    funext fun j=>by simp [single_apply]
   conv_lhs=>rw [hu]
   conv_rhs=>rw [hu]
   simp only [map_sum,map_smul]; refine fsc rfl fun i _ => ?_
   congr 1
   change (∑ j: Fin k, (∑ x: Fin n, (Pi.single i (1: Rᵐᵒᵖ): Fin n→Rᵐᵒᵖ) x *
    op (a j x))•y j)=m i
   rw [hm i]; refine fsc rfl fun j _ => ?_
   rw [fss i (fun x _ hx=>by simp [single_eq_of_ne hx]) (fun hi=>(hi (mem_univ _)).elim)]
   simp
  refine ⟨k,θ.comp v,w',by rw [← LinearMap.comp_assoc,hw'θ,hvw],fun s => ?_⟩
  refine Fin.lastCases ?_ (fun s₀ => ?_) s
  · ext j
    change ∑ i: Fin n, op (r i)*op (a j i)=0; have hop: (∑ i: Fin n, op (r i)*op (a j i)) =
     op (∑ i: Fin n,a j i*r i) := by
     exact (fsc rfl fun _ _=>(op_mul _ _).symm).trans
      (map_sum (MulOpposite.opAddEquiv (α:=R)).toAddMonoidHom _ _).symm
    rw [hop,har j,MulOpposite.op_zero]
  · simp [hvrel s₀]
private def wr {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : Type u :=
 Σ n : ℕ, (Fin n → Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] M
private def ws {R : Type u} [Ring R] {M : ModuleCat.{u} Rᵐᵒᵖ} (X Y : wr M) : Type u :=
 {f : (Fin X.1 → Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] (Fin Y.1 → Rᵐᵒᵖ) // Y.2.comp f = X.2}
private instance wu {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : SmallCategory (wr M) where
 Hom:=ws
 id X:=⟨LinearMap.id,LinearMap.comp_id X.2⟩
 comp f g:=⟨g.1.comp f.1,by rw [← LinearMap.comp_assoc,g.2,f.2]⟩
 id_comp f:=sxt (LinearMap.comp_id f.1)
 comp_id f:=sxt (LinearMap.id_comp f.1)
 assoc _ _ _:=rfl
private lemma wv {R : Type u} [Ring R] {M : ModuleCat.{u} Rᵐᵒᵖ}
 (hM : IFR M) : M ∈ colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) := by
 have hcl:=(hsp (R:=R)).2.2 (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))
 have hR: rrm R∈colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) :=
  ((hsp (R:=R)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
 have hRop: mco Rᵐᵒᵖ Rᵐᵒᵖ ∈ colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) := by
  let eqv: (rrm R: Type u) ≃ₗ[Rᵐᵒᵖ] Rᵐᵒᵖ :=
   { toFun := op
     invFun:=unop
     map_add':=moa
     map_smul':=fun r s=>by change op (s*unop r)=r*op s; rw [op_mul,op_unop]
     left_inv:=MulOpposite.unop_op
     right_inv:=op_unop }
  exact hcl.2.1.1 hR ⟨eqv.toModuleIso⟩
 have hfree: ∀ n: ℕ, mco Rᵐᵒᵖ (Fin n→Rᵐᵒᵖ)∈colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) :=
  fun n=>zt hcl.2.1.1 hcl.2.1.2.1 (fun _: Fin n=>mco Rᵐᵒᵖ Rᵐᵒᵖ) (fun _=>hRop)
 have: IsFilteredOrEmpty (wr M) :=
  { cocone_objs := fun X Y => by
     let Z: wr M:=⟨X.1+Y.1,
       { toFun := fun u =>
          X.2 (fun i=>u (Fin.castAdd Y.1 i))+Y.2 (fun j=>u (Fin.natAdd X.1 j))
         map_add':=fun u1 u2 =>
          (congrArg₂ (· + ·) (map_add X.2 (fun i=>u1 (Fin.castAdd Y.1 i))
           (fun i=>u2 (Fin.castAdd Y.1 i))) (map_add Y.2
           (fun j=>u1 (Fin.natAdd X.1 j)) (fun j=>u2 (Fin.natAdd X.1 j)))).trans
           (by abel)
         map_smul':=fun r u =>
          (congrArg₂ (· + ·) (X.2.map_smul r (fun i=>u (Fin.castAdd Y.1 i)))
           (Y.2.map_smul r (fun j=>u (Fin.natAdd X.1 j)))).trans
           (smul_add r _ _).symm }⟩
     let inl: (Fin X.1→Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] (Fin (X.1+Y.1)→Rᵐᵒᵖ) :=
      { toFun := fun u => fad u (fun _ => 0)
        map_add':=fun _ _=>funext (fad (fun _=>by simp only [Fin.addCases_left,Pi.add_apply])
         fun _=>by simp only [Fin.addCases_right,Pi.add_apply,add_zero])
        map_smul':=fun _ _=>funext (fad (fun _=>by simp only [Fin.addCases_left,Pi.smul_apply]; rfl)
         fun _=>by simp only [Fin.addCases_right,Pi.smul_apply,smul_zero]) }
     let inr: (Fin Y.1→Rᵐᵒᵖ) →ₗ[Rᵐᵒᵖ] (Fin (X.1+Y.1)→Rᵐᵒᵖ) :=
      { toFun := fun v => fad (fun _ => 0) v
        map_add':=fun _ _=>funext (fad (fun _=>by simp only [Fin.addCases_left,
         Pi.add_apply,add_zero]) fun _=>by simp only [Fin.addCases_right,Pi.add_apply])
        map_smul':=fun _ _=>funext (fad (fun _=>by simp only [Fin.addCases_left,
         Pi.smul_apply,smul_zero]) fun _=>by simp only [Fin.addCases_right,Pi.smul_apply]; rfl) }
     refine ⟨Z,⟨inl,?_⟩,⟨inr,?_⟩,trivial⟩
     · refine lxt fun u => ?_
       change X.2 (fun i=>inl u (Fin.castAdd Y.1 i)) +
        Y.2 (fun j=>inl u (Fin.natAdd X.1 j))=X.2 u
       have h1: (fun i=>inl u (Fin.castAdd Y.1 i))=u:=funext fun _=>by simp [inl]
       have h2: (fun j=>inl u (Fin.natAdd X.1 j))=0:=funext fun _=>by simp [inl]
       rw [h1,h2,map_zero,add_zero]
     · refine lxt fun v => ?_
       change X.2 (fun i=>inr v (Fin.castAdd Y.1 i)) +
        Y.2 (fun j=>inr v (Fin.natAdd X.1 j))=Y.2 v
       have h1: (fun i=>inr v (Fin.castAdd Y.1 i))=0:=funext fun _=>by simp [inr]
       have h2: (fun j=>inr v (Fin.natAdd X.1 j))=v:=funext fun _=>by simp [inr]
       rw [h1,h2,map_zero,zero_add]
    cocone_maps:=fun {X Y} f g => by
     let rel: Fin X.1→Fin Y.1→Rᵐᵒᵖ:=fun s=>(f.1 - g.1) (Pi.single s 1)
     have hrel: ∀ s: Fin X.1,Y.2 (rel s)=0 := by
      intro s; simp only [rel,LinearMap.sub_apply,map_sub]
      have hf:=congrArg (fun k=>k (Pi.single s 1)) f.2
      have hg:=congrArg (fun k=>k (Pi.single s 1)) g.2
      exact sub_eq_zero.2 (hf.trans hg.symm)
     obtain ⟨k,v,w,hvw,hvrel⟩:=wq hM X.1 Y.1 rel Y.2 hrel; refine ⟨⟨k,w⟩,⟨v,hvw⟩,?_⟩
     suffices hmap: v.comp f.1=v.comp g.1 from
      (show ∀ {a b: ws _ _},a.1=b.1→a=b from
       fun h=>sxt h) hmap
     refine lxt fun u => ?_
     have hu: u=∑ s: Fin X.1,u s•(Pi.single s (1: Rᵐᵒᵖ): Fin X.1→Rᵐᵒᵖ) :=
      funext fun i=>by simp [single_apply]
     rw [← sub_eq_zero]; change v (f.1 u) - v (g.1 u)=0
     rw [← map_sub]; change v ((f.1 - g.1) u)=0; rw [hu,map_sum,map_sum]
     exact fsz fun s _=>by rw [map_smul,map_smul,hvrel s,smul_zero] }
 have: IsFiltered (wr M) :=
  { toIsFilteredOrEmpty := inferInstance
    nonempty:=⟨⟨0,0⟩⟩ }
 let D: wr M ⥤ ModuleCat.{u} Rᵐᵒᵖ :=
  { obj := fun X => mco Rᵐᵒᵖ (Fin X.1 → Rᵐᵒᵖ)
    map:=fun f=>moh f.1
    map_id:=fun _=>rfl
    map_comp:=fun _ _=>rfl }
 let coc: Cocone D :=
  { pt := M
    ι := { app := fun X => moh X.2
           naturality:=fun _ _ f=>by
            simp only [fco,Functor.const_obj_map,cci]
            exact mhe f.2 } }
 let desc: fcl.{u, u} D ⟶ M:=fcd.{u, u} D coc
 have hbij: Bijective desc := by
  refine ⟨?_,?_⟩
  · intro a b hab; rw [← sub_eq_zero]; obtain ⟨X,u,hu⟩:=fms D (a - b); rw [← hu]
    have hXu: X.2 u=0:=(congrArg (fun k: D.obj X ⟶ M=>k.hom u)
      ((fci.{u,u} D).fac coc X)).symm.trans
      (by change desc.hom (fmk D ⟨X,u⟩)=0
          rw [hu,map_sub]; exact sub_eq_zero.2 hab)
    let oneObj: wr M:=⟨1,0⟩; let f1: oneObj ⟶ X :=
     ⟨{ toFun := fun c => c 0 • u
        map_add':=fun c1 c2=>add_smul (c1 0) (c2 0) _
        map_smul':=fun r c=>mul_smul r (c 0) _ },
      by ext c; simp [oneObj,map_smul,hXu]⟩
    let f2: oneObj ⟶ X:=⟨0,by ext c; simp [oneObj]⟩
    let Z:=IsFiltered.coeq f1 f2; let e: X ⟶ Z:=IsFiltered.coeqHom f1 f2
    have he: e.1 u=0 := by
     have hc: e.1 (f1.1 (fun _=>1))=e.1 (f2.1 (fun _=>1)) :=
      congrArg (fun k: oneObj ⟶ Z=>k.1 (fun _=>1)) (icc f1 f2)
     change e.1 ((1: Rᵐᵒᵖ)•u)=e.1 0 at hc; rwa [one_smul,map_zero] at hc
    rw [← fmm D e u]; change fmk D ⟨Z,e.1 u⟩=0; rw [he]
    exact Eq.symm <| fcz D Z
  · intro x; let X: wr M :=
     ⟨1, { toFun := fun c => c 0 • x
           map_add':=fun c1 c2=>add_smul (c1 0) (c2 0) _
           map_smul':=fun r c=>mul_smul r (c 0) _ }⟩
    refine ⟨fmk D ⟨X,fun _=>1⟩,?_⟩
    exact (congrArg (fun k: D.obj X ⟶ M=>k.hom (fun _=>1)) ((fci.{u,u} D).fac coc X)).trans
     (one_smul Rᵐᵒᵖ x)
 let eqv: (fcl.{u,u} D: Type u) ≃ₗ[Rᵐᵒᵖ] M:=obij desc.hom hbij
 have hcol: fcl.{u, u} D∈colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) :=
  hcl.2.1.2.2.1 (wr M) D (fun X=>hfree X.1) (fcc.{u,u} D) ⟨fci.{u,u} D⟩
 exact hcl.2.1.1 hcol ⟨eqv.toModuleIso⟩

/-- Unconditional baseline inclusions and noncommutative Govorov-Lazard equality: for every unital
ring `R` and every class `𝒜` of right `R`-modules, `{M | IsFlatRight M} ⊆ colimitClosure 𝒜` and
`colimitClosure 𝒜 ⊆ leftOrth (rightOrth 𝒜)`, with equality at `𝒜 = ∅`. -/
theorem colimitClosure_subset_galoisClosure {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    {M : ModuleCat.{u} Rᵐᵒᵖ | IsFlatRight M} ⊆ colimitClosure 𝒜 ∧
      colimitClosure 𝒜 ⊆ leftOrth (rightOrth 𝒜) ∧
      colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) =
        leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
 have hsub: colimitClosure 𝒜 ⊆ leftOrth (rightOrth 𝒜):=ssi ⟨qw 𝒜,wo (rightOrth 𝒜)⟩
 have hmono: colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))⊆colimitClosure 𝒜 :=
  fun M hM K0 h𝒞 => hM K0 ⟨esb _,h𝒞.2⟩
 have hflat_eq:=(tensorOrth_galoisConnection R).2.2.2.1
 have hempty: colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) =
  leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
  refine ssa (ssi ⟨esb _,wo _⟩) ?_; rw [hflat_eq]; exact fun M hM=>wv hM
 exact ⟨fun M hM=>hmono (wv hM),hsub,hempty⟩
open Mathoverflow424900 renaming colimitClosure_subset_galoisClosure -> csg

/-! ### Lenzing factorization theorem for `colimitClosure 𝒜` -/

private lemma ww {R : Type u} [Ring R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
 mco Rᵐᵒᵖ ((Fin 0 → R) × ∀ k : Fin 0, (fe0 k : ModuleCat.{u} Rᵐᵒᵖ)) ∈ AddGen A9 :=
 ⟨0, 0, fe0, fun k=>fe0 k, ⟨irf _⟩⟩
private lemma wz {R : Type u} [Ring R] {A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)}
 {P1 P2 : ModuleCat.{u} Rᵐᵒᵖ} (h₁ : P1 ∈ AddGen A9) (h₂ : P2 ∈ AddGen A9) :
 mco Rᵐᵒᵖ (P1 × P2) ∈ AddGen A9 := by
 obtain ⟨b1, a1, F₁, hF₁, ⟨e1⟩⟩:=h₁; obtain ⟨b2, a2, F₂, hF₂, ⟨e2⟩⟩:=h₂
 let F: Fin (a1+a2)→ModuleCat.{u} Rᵐᵒᵖ := fad F₁ F₂
 have hF: ∀ k, F k∈A9:=fad (motive:=fun k=>F k∈A9)
  (fun i=>by dsimp [F]; rw [Fin.addCases_left]; exact hF₁ i)
  (fun j=>by dsimp [F]; rw [Fin.addCases_right]; exact hF₂ j)
 have hL: ∀ i, F (Fin.castAdd a2 i)=F₁ i:=Fin.addCases_left
 have hR: ∀ j, F (Fin.natAdd a1 j)=F₂ j:=Fin.addCases_right
 let cL: ∀ (i: Fin a1), ↥(F₁ i) ≃ₗ[Rᵐᵒᵖ] ↥(F (Fin.castAdd a2 i)) :=
  fun i=>(hL i).symm ▸ LinearEquiv.refl Rᵐᵒᵖ _
 let cR: ∀ (j: Fin a2), ↥(F₂ j) ≃ₗ[Rᵐᵒᵖ] ↥(F (Fin.natAdd a1 j)) :=
  fun j=>(hR j).symm ▸ LinearEquiv.refl Rᵐᵒᵖ _
 let e1l:=e1.toLinearEquiv; let e2l:=e2.toLinearEquiv
 let eqv: (↥P1 × ↥P2) ≃ₗ[Rᵐᵒᵖ] ((Fin (b1+b2)→R) × ∀ k: Fin (a1+a2), ↥(F k)) :=
  { toFun := fun p =>
     (fad (e1l p.1).1 (e2l p.2).1,fad (motive:=fun k=>↥(F k))
       (fun i=>cL i ((e1l p.1).2 i)) (fun j=>cR j ((e2l p.2).2 j)))
    invFun:=fun q =>
     (e1l.symm (fun i=>q.1 (Fin.castAdd b2 i),fun i=>(cL i).symm (q.2 (Fin.castAdd a2 i))),
      e2l.symm (fun j=>q.1 (Fin.natAdd b1 j),fun j=>(cR j).symm (q.2 (Fin.natAdd a1 j))))
    map_add':=fun _ _=>Prod.ext
     (funext (fad (fun _=>by simp) (fun _=>by simp)))
     (funext (fad (fun _=>by simp) (fun _=>by simp)))
    map_smul':=fun _ _=>Prod.ext
     (funext (fad (fun _=>by simp) (fun _=>by simp)))
     (funext (fad (fun _=>by simp) (fun _=>by simp)))
    left_inv:=fun _=>Prod.ext (by simp) (by simp)
    right_inv:=fun q=>Prod.ext
     (funext (fad (fun _=>by simp) (fun _=>by simp)))
     (funext (fad (fun _=>by simp) (fun _=>by simp))) }
 exact ⟨b1+b2, a1+a2, F, hF, ⟨eqv.toModuleIso⟩⟩
private lemma va {R : Type u} [Ring R] {A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)} :
 ∀ (m : ℕ) (P : Fin m → ModuleCat.{u} Rᵐᵒᵖ), (∀ k, P k ∈ AddGen A9) →
  mco Rᵐᵒᵖ (∀ k: Fin m, P k)∈AddGen A9
 | 0, P, _ => by
  obtain ⟨b, a, F, hF, ⟨e⟩⟩:=ww (R:=R) A9; let eqv: (∀ k: Fin 0, ↥(P k)) ≃ₗ[Rᵐᵒᵖ]
   ((Fin 0 → R) × ∀ k : Fin 0, ↥(fe0 k : ModuleCat.{u} Rᵐᵒᵖ)) :=
   { toFun := fun _ => (fun k => k.elim0, fun k => k.elim0)
     invFun:=fun _=>fun k=>fe0 k
     map_add':=fun _ _=>by ext k <;> exact fe0 k
     map_smul':=fun _ _=>by ext k <;> exact fe0 k
     left_inv:=fun g=>by ext k; exact fe0 k
     right_inv:=fun _=>Prod.ext (funext fun k=>k.elim0) (funext fun k=>k.elim0) }
  exact ⟨b, a, F, hF, ⟨eqv.toModuleIso ≪≫ e⟩⟩
 | m+1, P, hP => by
  have hih:=va m (fun k=>P k.castSucc) (fun k=>hP k.castSucc)
  obtain ⟨b, a, F, hF, ⟨e⟩⟩:=wz (hP (Fin.last m)) hih; let eqv: (∀ k: Fin (m+1), ↥(P k)) ≃ₗ[Rᵐᵒᵖ]
   (↥(P (Fin.last m)) × ∀ k: Fin m, ↥(P k.castSucc)) :=
   { toFun := fun g => (g (Fin.last m), fun k => g k.castSucc)
     invFun:=fun p=>Fin.lastCases (motive:=fun k=>↥(P k)) p.1 p.2
     map_add':=fun _ _=>rfl
     map_smul':=fun _ _=>rfl
     left_inv:=fun _=>funext (Fin.lastCases Fin.lastCases_last fun _=>Fin.lastCases_castSucc _)
     right_inv:=fun _=>Prod.ext (by dsimp; exact Fin.lastCases_last) (funext fun _=>by simp) }
  exact ⟨b, a, F, hF, ⟨eqv.toModuleIso ≪≫ e⟩⟩
private lemma vb {R : Type u} [Ring R]
 (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : AddGen A9 ⊆ colimitClosure A9 := by
 have hcl:=(hsp (R:=R)).2.2 A9; have hR: rrm R∈colimitClosure A9 :=
  ((hsp (R:=R)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
 rintro P ⟨b, a, F, hF, ⟨e⟩⟩; have hb: mco Rᵐᵒᵖ (Fin b→R)∈colimitClosure A9 :=
  zt hcl.2.1.1 hcl.2.1.2.1 (fun _: Fin b=>rrm R) fun _=>hR
 have ha: mco Rᵐᵒᵖ (∀ k: Fin a,F k)∈colimitClosure A9 :=
  zt hcl.2.1.1 hcl.2.1.2.1 F fun k=>hcl.1 (hF k)
 exact hcl.2.1.1 (zu hcl.2.1 hb ha) ⟨e.symm⟩
private lemma vc {S : Type u} [Ring S]
 (J : Type u) [SmallCategory J] [IsFiltered J] (F : J ⥤ ModuleCat.{u} S)
 (V : ModuleCat.{u} S) [MFP S V]
 (u : V ⟶ fcl.{u, u} F) :
 ∃ (j : J) (uj : V ⟶ F.obj j), uj ≫ fcm.{u, u} F j = u := by
 obtain ⟨n,m,p,q,hpsurj,hpq⟩:=fpe S V; let C:=fcl.{u, u} F
 let ι : ∀ j: J, F.obj j ⟶ C:=fcm.{u, u} F; have hlift_fin: ∀ (k: ℕ) (x: Fin k→C),
  ∃ (j: J) (y: Fin k→F.obj j),∀ i: Fin k,ι j (y i)=x i := by
  intro k
  induction k with
  | zero=>exact fun _=>⟨IsFiltered.nonempty.some,fe0,fun i=>fe0 i⟩
  | succ k ih =>
   intro x; obtain ⟨j1,y1,hy₁⟩:=ih (fun i=>x i.castSucc)
   obtain ⟨j2,y2,hy₂⟩:=fms F (x (Fin.last k)); let j₃:=ifm j1 j2
   let u1: j1 ⟶ j₃:=ltm j1 j2; let u2: j2 ⟶ j₃:=rtm j1 j2
   refine ⟨j₃,Fin.lastCases (F.map u2 y2) (fun i=>F.map u1 (y1 i)),fun i => ?_⟩
   refine Fin.lastCases ?_ (fun i0 => ?_) i
   · simp only [Fin.lastCases_last]; exact (fmm F u2 y2).trans hy₂
   · simp only [Fin.lastCases_castSucc]; exact (fmm F u1 (y1 i0)).trans (hy₁ i0)
 obtain ⟨j1,y,hy⟩:=hlift_fin n (fun i=>u (p (Pi.single i 1)))
 let lift₁: (Fin n→S) →ₗ[S] F.obj j1 :=
  { toFun := fun c => ∑ i : Fin n,c i • y i
    map_add':=fun c1 c2=>by simp only [Pi.add_apply,add_smul,sum_add_distrib]
    map_smul':=fun r c=>by simp [mul_smul,smul_sum] }
 have hlift₁: (ι j1).hom.comp lift₁=u.hom.comp p:=lxt fun c => by
  have hc: c=∑ i: Fin n,c i•(Pi.single i (1: S): Fin n→S) := by
   ext i; simp [single_apply]
  conv_lhs=>rw [hc]
  conv_rhs=>rw [hc]
  simp only [LinearMap.comp_apply,map_sum,map_smul,lift₁,LinearMap.coe_mk,AddHom.coe_mk]
  refine fsc rfl fun i _ => ?_
  congr 1
  rw [fss i (fun b _ hb=>by simp [single_eq_of_ne hb]) (fun hi=>(hi (mem_univ _)).elim)]
  simpa using hy i
 have hkill: ∀ (k: ℕ) (z: Fin k→F.obj j1), (∀ s: Fin k, ι j1 (z s)=0) →
  ∃ (j2: J) (w: j1 ⟶ j2),∀ s: Fin k,F.map w (z s)=0 := by
  intro k
  induction k with
  | zero=>exact fun _ _=>⟨j1,𝟙 j1,fun s=>fe0 s⟩
  | succ k ih =>
   intro z hz; obtain ⟨j2,w,hw⟩:=ih (fun s=>z s.castSucc) (fun s=>hz s.castSucc)
   have hlast: fmk F ⟨j2,F.map w (z (Fin.last k))⟩ =
    fmk F ⟨j2,0⟩ := by
    rw [fmm F w (z (Fin.last k))]; exact (hz (Fin.last k)).trans (fcz F j2)
   obtain ⟨j₃,v1,v2,hv⟩:=(zz F _ _).1 hlast; rw [map_zero] at hv; refine ⟨j₃,w≫v1,fun s => ?_⟩
   refine Fin.lastCases ?_ (fun s₀ => ?_) s
   · simpa [F.map_comp] using hv
   · simp [F.map_comp,hw s₀]
 obtain ⟨j2,w,hw⟩:=hkill m (fun s=>lift₁ (q (Pi.single s 1))) (fun s => by
  change ((ι j1).hom.comp lift₁) (q (Pi.single s 1))=0
  rw [hlift₁,LinearMap.comp_apply,hpq.apply_apply_eq_zero,map_zero])
 let lift₂: (Fin n→S) →ₗ[S] F.obj j2:=(F.map w).hom.comp lift₁
 have hker: ∀ c: Fin n→S, p c=0→lift₂ c=0 := by
  intro c hc; obtain ⟨d,rfl⟩:=(hpq c).1 hc
  have hd: d=∑ s: Fin m,d s•(Pi.single s 1: Fin m→S) := by ext s; simp [single_apply]
  rw [hd,map_sum,map_sum]; refine fsz fun s _ => ?_
  rw [map_smul,map_smul]; exact smul_eq_zero_of_right _ (hw s)
 let uj: V →ₗ[S] F.obj j2 :=
  { toFun := fun v => lift₂ (Classical.choose (hpsurj v))
    map_add':=fun v1 v2=>by
     rw [← sub_eq_zero,← map_add,← map_sub]; apply hker
     rw [map_sub,map_add,Classical.choose_spec (hpsurj (v1+v2)),Classical.choose_spec (hpsurj
       v1),Classical.choose_spec (hpsurj v2),sub_self]
    map_smul':=fun r v=>by
     dsimp; rw [← sub_eq_zero,← map_smul,← map_sub]; apply hker
     rw [map_sub,map_smul,Classical.choose_spec (hpsurj (r•v)),Classical.choose_spec (hpsurj
       v),sub_self] }
 refine ⟨j2,moh uj,?_⟩; ext v
 obtain ⟨c,rfl⟩:=hpsurj v
 have heq: uj (p c)=lift₂ c := by
  rw [← sub_eq_zero]; change lift₂ _ - lift₂ c=0; rw [← map_sub]; apply hker
  rw [map_sub,Classical.choose_spec (hpsurj (p c)),sub_self]
 change ι j2 (uj (p c))=u (p c); rw [heq]
 change fmk F ⟨j2,F.map w (lift₁ c)⟩=u (p c); rw [fmm F w (lift₁ c)]
 exact congrArg (fun k=>k c) hlift₁

/-- Lenzing factorization theorem for `colimitClosure 𝒜`: over any unital ring `R`, every morphism
from a finitely presented right `R`-module `V` into a member `X ∈ colimitClosure 𝒜` factors through
a finite direct sum in `AddGen 𝒜`. In particular, a finitely presented right `R`-module lies in
`colimitClosure 𝒜` if and only if it is a direct summand of a module in `AddGen 𝒜`. -/
theorem lenzing_factorization_colimitClosure {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    (∀ X ∈ colimitClosure 𝒜, ∀ (V : ModuleCat.{u} Rᵐᵒᵖ) [Module.FinitePresentation Rᵐᵒᵖ V]
      (u : V ⟶ X), ∃ P ∈ AddGen 𝒜, ∃ (v : V ⟶ P) (w : P ⟶ X), v ≫ w = u) ∧
    (∀ (V : ModuleCat.{u} Rᵐᵒᵖ) [Module.FinitePresentation Rᵐᵒᵖ V],
      V ∈ colimitClosure 𝒜 ↔ ∃ P ∈ AddGen 𝒜, IsDirectSummandMod V P) := by
 let ℒ : Set (ModuleCat.{u} Rᵐᵒᵖ) := {X | ∀ (V: ModuleCat.{u} Rᵐᵒᵖ), MFP Rᵐᵒᵖ V →
   ∀ u: V ⟶ X, ∃ P∈AddGen 𝒜, ∃ (v: V ⟶ P) (w: P ⟶ X), v≫w=u}
 have h𝒜ℒ : 𝒜 ⊆ ℒ := by
  intro M hM V _ u
  have hMadd: M∈AddGen 𝒜 := by
   let F: Fin 1→ModuleCat.{u} Rᵐᵒᵖ := fun _=>M
   let eqv: M ≃ₗ[Rᵐᵒᵖ] (Fin 0→R) × (∀ k: Fin 1,F k) :=
    { toFun := fun m => (fe0, fun _ => m)
      invFun:=fun p=>p.2 0
      map_add':=fun _ _ => by refine Prod.ext (funext fun k=>k.elim0) rfl
      map_smul':=fun _ _ => by refine Prod.ext (funext fun k=>k.elim0) rfl
      left_inv:=fun _=>rfl
      right_inv:=fun p=>Prod.ext (funext fun k=>k.elim0) (funext fun k => by fin_cases k; rfl) }
   exact ⟨0, 1, F, fun _=>hM, ⟨eqv.toModuleIso⟩⟩
  exact ⟨M,hMadd,u,𝟙 M,cci u⟩
 have hRℒ : rrm R ∈ ℒ := by
  intro V _ u
  have hRadd: rrm R∈AddGen 𝒜 := by
   let eqv: (rrm R: Type u) ≃ₗ[Rᵐᵒᵖ]
    ((Fin 1→R) × ∀ k: Fin 0, ↥(fe0 k: ModuleCat.{u} Rᵐᵒᵖ)) :=
    { toFun := fun r => (fun _ => r, fun k => k.elim0)
      invFun:=fun p=>p.1 0
      map_add':=fun _ _ => by refine Prod.ext rfl (funext fun k=>k.elim0)
      map_smul':=fun _ _ => by refine Prod.ext rfl (funext fun k=>k.elim0)
      left_inv:=fun _=>rfl
      right_inv:=fun p=>Prod.ext (funext fun k => by fin_cases k; rfl) (funext fun k=>k.elim0) }
   exact ⟨1, 0, fe0, fun k=>fe0 k, ⟨eqv.toModuleIso⟩⟩
  exact ⟨rrm R,hRadd,u,𝟙 _,cci u⟩
 have hiso: ∀ ⦃M N: ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ ℒ → Nonempty (M ≅ N)→N ∈ ℒ := by
  intro M N hM ⟨e⟩ V hfp u; obtain ⟨P,hP,v,w,hvw⟩:=hM V hfp (u≫e.inv)
  exact ⟨P,hP,v,w≫e.hom,by rw [← cas,hvw,cas,e.inv_hom_id,
   cci]⟩
 have hℒclosed: ICS ℒ := by
  refine ⟨hiso, ?_, ?_, ?_, ⟨rrm R,hRℒ,ze R⟩⟩
  · intro ι F hF c ⟨hc⟩
    classical
    let e: mco Rᵐᵒᵖ (⨁ i, ↥(F i)) ≅ c.pt:=cpu (zj F) hc; refine hiso ?_ ⟨e⟩; intro V hfp u
    let:=hfp; obtain ⟨n,_,p,_,hpsurj,_⟩:=fpe Rᵐᵒᵖ V
    let S: Finset ι := Finset.univ.biUnion fun k: Fin n=>(u (p (Pi.single k 1))).support
    have hsupp: ∀ x: V, (u x).support⊆S := by
     intro x i hi; obtain ⟨c,rfl⟩:=hpsurj x
     have hc: c=∑ k: Fin n, c k•(Pi.single k 1: Fin n→Rᵐᵒᵖ) := by
      ext k; simp [single_apply]
     have hne: (u (p c)) i ≠ 0:=DFinsupp.mem_support_iff.1 hi; rw [hc,map_sum,map_sum,dsa] at hne
     obtain ⟨k,_,hk⟩:=Finset.exists_ne_zero_of_sum_ne_zero hne; rw [map_smul,map_smul,dsm] at hk
     refine Finset.mem_biUnion.2 ⟨k,mem_univ k,DFinsupp.mem_support_iff.2 ?_⟩
     intro h0; exact hk (by rw [h0,smul_zero])
    let eS:=S.equivFin
    have hfac: ∀ k: Fin S.card, ∃ P∈AddGen 𝒜, ∃ (v: V ⟶ P) (w: P ⟶ F (eS.symm k).1),
      v≫w=u≫moh (DirectSum.component Rᵐᵒᵖ ι (fun j=>↥(F j)) (eS.symm k).1) :=
     fun k=>hF (eS.symm k).1 V hfp _
    let Pk: Fin S.card→ModuleCat.{u} Rᵐᵒᵖ := fun k=>Classical.choose (hfac k)
    have hPk: ∀ k, Pk k∈AddGen 𝒜 := fun k=>(Classical.choose_spec (hfac k)).1
    let vk: ∀ k, V ⟶ Pk k:=fun k=>Classical.choose (Classical.choose_spec (hfac k)).2
    let wk: ∀ k,Pk k ⟶ F (eS.symm k).1:=
      fun k=>Classical.choose (Classical.choose_spec (Classical.choose_spec (hfac k)).2)
    have hvwk: ∀ k, vk k≫wk k =
     u≫moh (DirectSum.component Rᵐᵒᵖ ι (fun j=>↥(F j)) (eS.symm k).1) :=
     fun k=>Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (hfac k)).2)
    let Ptot:=mco Rᵐᵒᵖ (∀ k: Fin S.card,Pk k); let vtot: V ⟶ Ptot:=moh
     { toFun := fun x k => vk k x
       map_add':=fun _ _ => by ext k; simp
       map_smul':=fun _ _ => by ext k; simp }
    let wtot: Ptot ⟶ mco Rᵐᵒᵖ (⨁ i, ↥(F i)):=moh
     { toFun := fun g => ∑ k : Fin S.card,
        lof Rᵐᵒᵖ ι (fun j=>↥(F j)) (eS.symm k).1 (wk k (g k))
       map_add':=fun g₁ g2 => by simp only [Pi.add_apply,map_add,sum_add_distrib]
       map_smul':=fun r g => by simp only [Pi.smul_apply,map_smul,smul_sum]; rfl }
    refine ⟨Ptot,va S.card Pk hPk,vtot,wtot,?_⟩; ext x i
    change (∑ k: Fin S.card,
     lof Rᵐᵒᵖ ι (fun j=>↥(F j)) (eS.symm k).1 ((vk k≫wk k) x)) i=(u x) i
    simp_rw [hvwk]; rw [dsa]; by_cases hi: i∈S
    · rw [fss (eS ⟨i,hi⟩) (fun k _ hk=>zk
        (fun h=>hk (eS.symm.injective (by simpa using sxt h))) _)
       (fun h=>(h (mem_univ _)).elim)]
      rw [Equiv.symm_apply_apply]; exact zl (S:=Rᵐᵒᵖ) (β := fun j=>↥(F j)) i _
    · rw [fsz fun k _ => ?_]
      · exact (nms.1 fun h=>hi (hsupp x h)).symm
      · have hne: (eS.symm k).1 ≠ i:=fun h=>hi (h ▸ (eS.symm k).2)
        exact zk (S:=Rᵐᵒᵖ) (β := fun j=>↥(F j)) hne _
  · intro J _ _ F hF c ⟨hc⟩; let e: fcl.{u, u} F ≅ c.pt:=cpu (fci.{u,u} F) hc
    refine hiso ?_ ⟨e⟩; intro V hfp u; let:=hfp; obtain ⟨j,uj,huj⟩:=vc J F V u
    obtain ⟨P,hP,v,w,hvw⟩:=hF j V hfp uj
    exact ⟨P,hP,v,w≫fcm.{u,u} F j,by rw [← cas,hvw,huj]⟩
  · intro M N i r hir hM V hfp u; obtain ⟨P,hP,v,w,hvw⟩:=hM V hfp (u≫i)
    exact ⟨P,hP,v,w≫r,by rw [← cas,hvw,cas,hir,cci]⟩
 have hsub: colimitClosure 𝒜 ⊆ ℒ := ssi ⟨h𝒜ℒ,hℒclosed⟩
 refine ⟨fun X hX V hfp u=>hsub hX V hfp u,fun V hfp => ?_⟩
 refine ⟨fun hV => ?_, fun ⟨P,hP,i,r,hir⟩=>(zv 𝒜).2.2.2.1 i r hir (vb 𝒜 hP)⟩
 obtain ⟨P,hP,v,w,hvw⟩:=hsub hV V hfp (𝟙 V); exact ⟨P,hP,v,w,hvw⟩

/-! ## Section 2: Universal Exact Reformulations of Both Galois Closure Operators -/

/-- Underlying additive group of Pontryagin characters `Hom_ℤ(M, ℚ/ℤ)` of a right `R`-module `M`,
equipped with its canonical left `R`-module structure `(r • φ)(m) = φ(m · r)`. -/
def RightCharCarrier (R : Type u) [Ring R] (M : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M] :
    Type u :=
  M →+ AddCircle (1 : ℚ)
instance instAddCommGroupRightCharCarrier (R : Type u) [Ring R] (M : Type u)
    [AddCommGroup M] [Module Rᵐᵒᵖ M] : AddCommGroup (RightCharCarrier R M) :=
  AddMonoidHom.instAddCommGroup
instance instFunLikeRightCharCarrier (R : Type u) [Ring R] (M : Type u)
    [AddCommGroup M] [Module Rᵐᵒᵖ M] : FunLike (RightCharCarrier R M) M (AddCircle (1 : ℚ)) :=
  AddMonoidHom.instFunLike
instance instAddMonoidHomClassRightCharCarrier (R : Type u) [Ring R] (M : Type u)
    [AddCommGroup M] [Module Rᵐᵒᵖ M] :
    AddMonoidHomClass (RightCharCarrier R M) M (AddCircle (1 : ℚ)) :=
  AddMonoidHom.instAddMonoidHomClass
instance instModuleRightCharCarrier (R : Type u) [Ring R] (M : Type u)
    [AddCommGroup M] [Module Rᵐᵒᵖ M] : Module R (RightCharCarrier R M) where
  smul r φ :=
    { toFun := fun m => φ (MulOpposite.op r • m)
      map_zero' := (congrArg φ (smul_zero (MulOpposite.op r))).trans (map_zero φ)
      map_add' := fun m₁ m₂ =>
        (congrArg φ (smul_add (MulOpposite.op r) m₁ m₂)).trans (map_add φ _ _) }
  one_smul φ := DFunLike.ext _ _ fun m => congrArg φ (one_smul Rᵐᵒᵖ m)
  mul_smul r s φ := DFunLike.ext _ _ fun m =>
    congrArg φ ((MulOpposite.op_mul r s).symm ▸ mul_smul (MulOpposite.op s) (MulOpposite.op r) m)
  smul_zero _ := DFunLike.ext _ _ fun _ => rfl
  smul_add _ _ _ := DFunLike.ext _ _ fun _ => rfl
  add_smul r s φ := DFunLike.ext _ _ fun m =>
    (congrArg φ (add_smul (MulOpposite.op r) (MulOpposite.op s) m)).trans (map_add φ _ _)
  zero_smul φ := DFunLike.ext _ _ fun m =>
    (congrArg φ (zero_smul Rᵐᵒᵖ m)).trans (map_zero φ)

/-- Underlying additive group of Pontryagin characters `Hom_ℤ(N, ℚ/ℤ)` of a left `R`-module `N`,
equipped with its canonical right `R`-module structure `(ψ · r)(n) = ψ(r · n)`. -/
def LeftCharCarrier (R : Type u) [Ring R] (N : Type u) [AddCommGroup N] [Module R N] :
    Type u :=
  N →+ AddCircle (1 : ℚ)
instance instAddCommGroupLeftCharCarrier (R : Type u) [Ring R] (N : Type u)
    [AddCommGroup N] [Module R N] : AddCommGroup (LeftCharCarrier R N) :=
  AddMonoidHom.instAddCommGroup
instance instFunLikeLeftCharCarrier (R : Type u) [Ring R] (N : Type u)
    [AddCommGroup N] [Module R N] : FunLike (LeftCharCarrier R N) N (AddCircle (1 : ℚ)) :=
  AddMonoidHom.instFunLike
instance instAddMonoidHomClassLeftCharCarrier (R : Type u) [Ring R] (N : Type u)
    [AddCommGroup N] [Module R N] :
    AddMonoidHomClass (LeftCharCarrier R N) N (AddCircle (1 : ℚ)) :=
  AddMonoidHom.instAddMonoidHomClass
instance instModuleLeftCharCarrier (R : Type u) [Ring R] (N : Type u)
    [AddCommGroup N] [Module R N] : Module Rᵐᵒᵖ (LeftCharCarrier R N) where
  smul r ψ :=
    { toFun := fun n => ψ (MulOpposite.unop r • n)
      map_zero' := (congrArg ψ (smul_zero (MulOpposite.unop r))).trans (map_zero ψ)
      map_add' := fun n₁ n₂ =>
        (congrArg ψ (smul_add (MulOpposite.unop r) n₁ n₂)).trans (map_add ψ _ _) }
  one_smul ψ := DFunLike.ext _ _ fun n => congrArg ψ (one_smul R n)
  mul_smul r s ψ := DFunLike.ext _ _ fun n =>
    congrArg ψ (mul_smul (MulOpposite.unop s) (MulOpposite.unop r) n)
  smul_zero _ := DFunLike.ext _ _ fun _ => rfl
  smul_add _ _ _ := DFunLike.ext _ _ fun _ => rfl
  add_smul r s ψ := DFunLike.ext _ _ fun n =>
    (congrArg ψ (add_smul (MulOpposite.unop r) (MulOpposite.unop s) n)).trans (map_add ψ _ _)
  zero_smul ψ := DFunLike.ext _ _ fun n =>
    (congrArg ψ (zero_smul R n)).trans (map_zero ψ)

/-- Pontryagin character left `R`-module `M⁺ = Hom_ℤ(M, ℚ/ℤ)` of a right `R`-module `M`. -/
abbrev rightCharMod {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : ModuleCat.{u} R :=
  ModuleCat.of R (RightCharCarrier R M)

/-- Pontryagin character right `R`-module `N⁺ = Hom_ℤ(N, ℚ/ℤ)` of a left `R`-module `N`. -/
abbrev leftCharMod {R : Type u} [Ring R] (N : ModuleCat.{u} R) : ModuleCat.{u} Rᵐᵒᵖ :=
  ModuleCat.of Rᵐᵒᵖ (LeftCharCarrier R N)

/-- Contravariant character map `φ⁺ : M₂⁺ ⟶ M₁⁺` of a right `R`-module morphism `φ : M₁ ⟶ M₂`. -/
def rightCharMap {R : Type u} [Ring R] {M₁ M₂ : ModuleCat.{u} Rᵐᵒᵖ} (φ : M₁ ⟶ M₂) :
    rightCharMod M₂ ⟶ rightCharMod M₁ :=
  ModuleCat.ofHom
    { toFun := fun χ =>
        { toFun := fun m => χ (φ m), map_zero' := (congrArg χ (map_zero φ.hom)).trans (map_zero χ)
          map_add' := fun a b => (congrArg χ (map_add φ.hom a b)).trans (map_add χ _ _) }
      map_add' := fun _ _ => DFunLike.ext _ _ fun _ => rfl
      map_smul' := fun r χ => DFunLike.ext _ _ fun m =>
        congrArg χ (φ.hom.map_smul (MulOpposite.op r) m).symm }

/-- Contravariant character map `f⁺ : B⁺ ⟶ A⁺` of a left `R`-module morphism `f : A ⟶ B`. -/
def leftCharMap {R : Type u} [Ring R] {A B : ModuleCat.{u} R} (f : A ⟶ B) :
    leftCharMod B ⟶ leftCharMod A :=
  ModuleCat.ofHom
    { toFun := fun ψ =>
        { toFun := fun a => ψ (f a), map_zero' := (congrArg ψ (map_zero f.hom)).trans (map_zero ψ)
          map_add' := fun a b => (congrArg ψ (map_add f.hom a b)).trans (map_add ψ _ _) }
      map_add' := fun _ _ => DFunLike.ext _ _ fun _ => rfl
      map_smul' := fun r ψ => DFunLike.ext _ _ fun a =>
        congrArg ψ (f.hom.map_smul (MulOpposite.unop r) a).symm }

/-- Canonical double-character evaluation morphism `η_M : M ⟶ M⁺⁺` of a right `R`-module `M`. -/
def rightDoubleCharEval {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) :
    M ⟶ leftCharMod (rightCharMod M) :=
  ModuleCat.ofHom
    { toFun := fun m =>
        { toFun := fun χ => χ m, map_zero' := rfl, map_add' := fun _ _ => rfl }
      map_add' := fun m₁ m₂ => DFunLike.ext _ _ fun χ => map_add χ m₁ m₂
      map_smul' := fun _ _ => DFunLike.ext _ _ fun _ => rfl }

/-- Canonical double-character evaluation morphism `η_N : N ⟶ N⁺⁺` of a left `R`-module `N`. -/
def leftDoubleCharEval {R : Type u} [Ring R] (N : ModuleCat.{u} R) :
    N ⟶ rightCharMod (leftCharMod N) :=
  ModuleCat.ofHom
    { toFun := fun n =>
        { toFun := fun ψ => ψ n, map_zero' := rfl, map_add' := fun _ _ => rfl }
      map_add' := fun n₁ n₂ => DFunLike.ext _ _ fun ψ => map_add ψ n₁ n₂
      map_smul' := fun _ _ => DFunLike.ext _ _ fun _ => rfl }

/-- Extension property `f ⧄ X`: every morphism `A ⟶ X` extends along `f : A ⟶ B` to `B ⟶ X`. -/
def HasExtensionAlong {S : Type u} [Ring S] {A B : ModuleCat.{u} S}
    (f : A ⟶ B) (X : ModuleCat.{u} S) : Prop :=
  ∀ α : A ⟶ X, ∃ β : B ⟶ X, f ≫ β = α

/-- A class `𝒞` of right `R`-modules is closed under isomorphisms, small coproducts, pure
submodules, and pure quotients, and contains a generator. -/
def IsPureSubcat {R : Type u} [Ring R] (𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ 𝒞 → Nonempty (M ≅ N) → N ∈ 𝒞) ∧
    (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i ∈ 𝒞) →
      ∀ c : Cofan F, Nonempty (IsColimit c) → c.pt ∈ 𝒞) ∧
    (∀ E : RightShortExact.{u} R, IsPureRight E → E.B ∈ 𝒞 → E.A ∈ 𝒞) ∧
    (∀ E : RightShortExact.{u} R, IsPureRight E → E.B ∈ 𝒞 → E.C ∈ 𝒞) ∧
    (∃ G ∈ 𝒞, IsSeparator G)

/-- Closure of `𝒜` under isomorphisms, a generator, small coproducts, pure submodules, and pure
quotients. -/
def pureClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsPureSubcat 𝒞}

/-- A class `𝒞` of right `R`-modules satisfies `IsPureSubcat 𝒞` and is also closed under pure
extensions `0 → A → B → C → 0` (`A, C ∈ 𝒞 → B ∈ 𝒞`). -/
def IsPureExtSubcat {R : Type u} [Ring R] (𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  IsPureSubcat 𝒞 ∧
    ∀ E : RightShortExact.{u} R, IsPureRight E → E.A ∈ 𝒞 → E.C ∈ 𝒞 → E.B ∈ 𝒞

/-- Closure of `𝒜` under isomorphisms, a generator, small coproducts, pure submodules, pure
quotients, and pure extensions. -/
def pureExtClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsPureExtSubcat 𝒞}

/-- A class `ℳ` of short exact sequences of left `R`-modules contains all pure short exact
sequences and is closed under pushouts, small coproducts, countable `ℕ`-indexed directed chain
compositions, and left-cancellation (`f ≫ h` in `ℳ` implies `f` in `ℳ`). -/
def IsOmegaSOAClosed {R : Type u} [Ring R] (ℳ : Set (LeftShortExact.{u} R)) : Prop :=
  ({E : LeftShortExact.{u} R | IsPureLeft E} ⊆ ℳ) ∧
    (∀ (E E' : LeftShortExact.{u} R) (u : E.A ⟶ E'.A) (v : E.B ⟶ E'.B),
      E ∈ ℳ → IsPushout u E.f E'.f v → E' ∈ ℳ) ∧
    (∀ (ι : Type u) [DecidableEq ι] (E : ι → LeftShortExact.{u} R) (Etot : LeftShortExact.{u} R)
      (eA : ModuleCat.of R (⨁ i, ↥(E i).A) ≅ Etot.A)
      (eB : ModuleCat.of R (⨁ i, ↥(E i).B) ≅ Etot.B),
      (∀ i, E i ∈ ℳ) →
      (∀ i : ι, ModuleCat.ofHom (DirectSum.lof R ι (fun j => ↥(E j).A) i) ≫ eA.hom ≫ Etot.f =
        (E i).f ≫ ModuleCat.ofHom (DirectSum.lof R ι (fun j => ↥(E j).B) i) ≫ eB.hom) →
      Etot ∈ ℳ) ∧
    (∀ (F : ℕ ⥤ ModuleCat.{u} R) (step : ℕ → LeftShortExact.{u} R)
      (c : Cocone F) (_ : IsColimit c) (Eω : LeftShortExact.{u} R)
      (e0 : Eω.A ≅ F.obj 0) (ec : Eω.B ≅ c.pt),
      (∀ n : ℕ, step n ∈ ℳ ∧ ∃ (eA : (step n).A ≅ F.obj n) (eB : (step n).B ≅ F.obj (n + 1)),
        (step n).f ≫ eB.hom = eA.hom ≫ F.map (homOfLE (Nat.le_succ n))) →
      Eω.f ≫ ec.hom = e0.hom ≫ c.ι.app 0 →
      Eω ∈ ℳ) ∧
    (∀ (E₁ E₂ : LeftShortExact.{u} R) (eA : E₁.A ≅ E₂.A) (h : E₁.B ⟶ E₂.B),
      E₂ ∈ ℳ → E₁.f ≫ h = eA.hom ≫ E₂.f → E₁ ∈ ℳ)

/-- Countable Quillen small-object-argument closure of a class `ℬ` of short exact sequences of
left `R`-modules: the smallest class containing `ℬ` and all pure short exact sequences that is
closed under pushouts, small coproducts, countable `ℕ`-compositions, and left-cancellation. -/
def omegaSOAClosure {R : Type u} [Ring R] (ℬ : Set (LeftShortExact.{u} R)) :
    Set (LeftShortExact.{u} R) :=
  ⋂₀ {ℳ : Set (LeftShortExact.{u} R) | ℬ ⊆ ℳ ∧ IsOmegaSOAClosed ℳ}
open Mathoverflow424900 renaming rightCharMod -> rcm, leftCharMod -> lcm0, rightCharMap -> rcp,
  RightCharCarrier -> RCC, LeftCharCarrier -> LCC, HasExtensionAlong -> HEA, omegaSOAClosure -> osc

/-! ### Lambek character duality, injective cogenerator `R⁺`, and purity -/

private def vd {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) (N : ModuleCat.{u} R) :
 CharacterModule (BT R M N) ≃+ (N ⟶ rcm M) :=
 { toFun := fun ch => moh
    { toFun := fun n =>
       { toFun := fun m => ch (balancedTmul R m n)
         map_zero' := by rw [qd,map_zero]
         map_add':=fun m1 m2 => by rw [qb,map_add] }
      map_add':=fun n1 n2=>dxt _ _ fun m => by
       change ch (balancedTmul R m (n1+n2))=_; rw [qc,map_add]; rfl
      map_smul':=fun r n=>dxt _ _ fun m => by
       change ch (balancedTmul R m (r•n))=ch (balancedTmul R (op r•m) n); rw [qa] }
   invFun:=fun α =>
    qk (amk (fun m=>amk (fun n=>(α n: RCC R M) m) (fun n1 n2 => by
        change (α.hom (n1+n2): RCC R M) m=_; rw [map_add]; rfl))
      (fun m1 m2=>axt fun n=>map_add (α n: RCC R M) m1 m2))
     (fun r m n => by
      change (α.hom n: RCC R M) (op r•m)=(α.hom (r•n): RCC R M) m; rw [α.hom.map_smul]; rfl)
   left_inv:=fun ch=>qj fun _ _=>rfl
   right_inv:=fun _=>rfl
   map_add':=fun _ _=>rfl }
private lemma ve {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) (E : LeftShortExact.{u} R) :
 TensorExact M E ↔ HEA E.f (rcm M) := by
 rw [txi]; let fZ: BT R M E.A →ₗ[ℤ] BT R M E.B:=(balancedLTensor M E.f.hom).toIntLinearMap
 have hinj: Injective (balancedLTensor M E.f.hom)↔Surjective (CharacterModule.dual fZ) :=
  (CharacterModule.dual_surjective_iff_injective (f:=fZ)).symm
 rw [hinj]; let eA:=vd M E.A; let eB:=vd M E.B; constructor
 · intro hsurj α; obtain ⟨χB,hχB⟩:=hsurj (eA.symm α); refine ⟨eB χB,?_⟩; apply eA.symm.injective
   rw [← hχB]; exact qj fun _ _=>rfl
 · intro hext χA; obtain ⟨β,hβ⟩:=hext (eA χA); refine ⟨eB.symm β,?_⟩; apply eA.injective
   rw [← hβ]; exact mhe <| lxt fun _=>dxt _ _ fun _=>rfl
private lemma vg (R : Type u) [Ring R] :
 MIj R (rcm (rrm R)) := by
 rw [Module.injective_iff]; intro X Y _ _ _ _ f hf g; let E:=qv (A:=mco R X) (B:=mco R Y) (moh f) hf
 have htex: TensorExact (rrm R) E:=(txi _ E).2 (zf R E.f hf)
 obtain ⟨β,hβ⟩:=(ve (rrm R) E).1 htex (moh g)
 exact ⟨β.hom,fun x=>congrArg (fun k: mco R X ⟶ _=>k x) hβ⟩
private lemma vh {R : Type u} [Ring R] (A : ModuleCat.{u} R) {a : A} (ha : a ≠ 0) :
 ∃ ph : A ⟶ rcm (rrm R), ph a ≠ 0 := by
 obtain ⟨c,hc⟩:=ecz ha; let ph: A ⟶ rcm (rrm R):=moh
  { toFun := fun x =>
     { toFun := fun r => c (r • x)
       map_zero' := by simp
       map_add':=fun r s=>by rw [add_smul,map_add] }
    map_add':=fun x y=>dxt _ _ fun r=>by change c (r•(x+y))=c (r•x)+c (r•y); rw [smul_add,map_add]
    map_smul':=fun s x=>dxt _ _ fun r=>by
     change c (r•(s•x))=c ((r*s)•x); rw [mul_smul] }
 refine ⟨ph,fun h0=>hc ?_⟩; have h1: c ((1: R)•a)=0:=congrArg (fun ps: RCC R (rrm R)=>ps (1: R)) h0
 rwa [one_smul] at h1
private lemma vi {R : Type u} [Ring R] (N : ModuleCat.{u} R) : Injective (leftDoubleCharEval N) ∧
  ∀ M : ModuleCat.{u} Rᵐᵒᵖ, Injective (balancedLTensor M (leftDoubleCharEval N).hom) := by
 refine ⟨?_,?_⟩
 · intro x y hxy; rw [← sub_eq_zero]; by_contra hne; obtain ⟨c,hc⟩:=ecz hne
   have h0: (leftDoubleCharEval N (x - y): RCC R (lcm0 N)) c=0 := by
    rw [map_sub,hxy,sub_self]; rfl
   exact hc h0
 · intro M z₁ z2 hz; rw [← sub_eq_zero]; by_contra hne; obtain ⟨ch,hch⟩:=ecz hne
   let θ: BT R M (rcm (lcm0 N)) →+ AddCircle (1: ℚ):=qk (amk (fun m=>amk
       (fun (Ph: RCC R (lcm0 N)) =>
        Ph { toFun := fun n => ch (balancedTmul R m n)
             map_zero' := by rw [qe,map_zero]
             map_add':=fun n1 n2=>by rw [qc,map_add] })
       (fun _ _=>rfl))
      (fun m1 m2=>axt fun Ph =>
       (congrArg Ph (dxt _ _ fun n =>
        (congrArg ch (qb m1 m2 n)).trans (map_add ch _ _))).trans
        (map_add Ph _ _)))
     (fun r m Ph=>congrArg Ph (dxt _ _ fun n=>congrArg ch (qa r m n)))
   have hcomp: θ.comp (balancedLTensor M (leftDoubleCharEval N).hom)=ch:=qj fun _ _=>rfl
   exact hch ((dcf hcomp (z₁ - z2)).symm.trans (by
    change θ (balancedLTensor M (leftDoubleCharEval N).hom (z₁ - z2))=0
    rw [map_sub,hz,sub_self,map_zero]))
private lemma vj {R : Type u} [Ring R] (E : RightShortExact.{u} R) (hE : IPR E) :
 (∃ s : rcm E.A ⟶ rcm E.B, s ≫ rcp E.f = 𝟙 _) ∧ (∃ r : rcm E.B ⟶ rcm E.C, rcp E.g ≫ r = 𝟙 _) ∧
  Nonempty (rcm E.B ≅ mco R (rcm E.A × rcm E.C)) := by
 have hext: ∀ N: ModuleCat.{u} R, ∀ α : E.A ⟶ lcm0 N,
  ∃ β: E.B ⟶ lcm0 N,E.f ≫ β = α := by
  intro N α; let fZ: BT R E.A N →ₗ[ℤ] BT R E.B N:=(balancedRTensor E.f.hom N).toIntLinearMap
  have hsurj: Surjective (CharacterModule.dual fZ) :=
   (CharacterModule.dual_surjective_iff_injective (f:=fZ)).2 (hE N)
  let χA: CharacterModule (BT R E.A N):=qk (amk (fun a=>amk (fun n=>(α a: LCC R N) n)
      (fun n1 n2=>(α a: LCC R N).map_add n1 n2))
     (fun a1 a2=>axt fun n=>by change (α (a1+a2): LCC R N) n=_; rw [map_add]; rfl))
    (fun r a n=>by
     change (α (op r•a): LCC R N) n=(α a: LCC R N) (r•n); rw [map_smul]; rfl)
  obtain ⟨χB,hχB⟩:=hsurj χA; let β: E.B ⟶ lcm0 N:=moh
   { toFun := fun b =>
      { toFun := fun n => χB (balancedTmul R b n)
        map_zero' := by rw [qe,map_zero]
        map_add':=fun n1 n2=>by rw [qc,map_add] }
     map_add':=fun b1 b2=>dxt _ _ fun n=>by
      change χB (balancedTmul R (b1+b2) n)=_; rw [qb,map_add]; rfl
     map_smul':=fun r b=>dxt _ _ fun n=>congrArg χB (qa (unop r) b n) }
  exact ⟨β,mhe <| lxt fun a=>dxt _ _ fun n =>
   congrArg (fun c: CharacterModule (BT R E.A N)=>c (balancedTmul R a n)) hχB⟩
 obtain ⟨β,hβ⟩:=hext (rcm E.A) (rightDoubleCharEval E.A); let s: rcm E.A ⟶ rcm E.B:=moh
  { toFun := fun ch =>
     { toFun := fun b => (β b : LCC R (rcm E.A)) ch
       map_zero' := by change (β.hom 0: LCC R _) ch=0; rw [map_zero]; rfl
       map_add':=fun b1 b2=>by change (β.hom (b1+b2): LCC R _) ch=_; rw [map_add]; rfl }
    map_add':=fun χ₁ χ₂=>dxt _ _ fun b=>map_add (β b: LCC R (rcm E.A)) χ₁ χ₂
    map_smul':=fun r ch=>dxt _ _ fun b=>by
     change (β.hom b: LCC R _) (r•ch)=(β.hom (op r•b): LCC R _) ch; rw [β.hom.map_smul]; rfl }
 have hs: s≫rcp E.f = 𝟙 (rcm E.A):=mhe <| lxt fun ch=>dxt _ _ fun a =>
   congrArg (fun k: E.A ⟶ lcm0 (rcm E.A)=>(k a: LCC R _) ch) hβ
 have hg_inj: Injective (rcp E.g) := by
  intro ψ₁ ψ₂ h; refine dxt _ _ fun c => ?_
  obtain ⟨b,rfl⟩:=E.surjective_g c; exact congrArg (fun ph: RCC R E.B=>ph b) h
 have hker: ∀ ph: rcm E.B, rcp E.f ph=0 →
  ∃ ps: rcm E.C,rcp E.g ps=ph := by
  intro ph hφ
  have hvan: ∀ b: E.B,E.g b=0→(ph: RCC R E.B) b=0 := by
   intro b hb; obtain ⟨a,rfl⟩:=(E.exact_fg b).1 hb; exact congrArg (fun ch: RCC R E.A=>ch a) hφ
  let ps: RCC R E.C :=
   { toFun := fun c => (ph : RCC R E.B) (Classical.choose (E.surjective_g c))
     map_zero':=hvan _ (Classical.choose_spec (E.surjective_g 0))
     map_add':=fun c1 c2=>by
      rw [← sub_eq_zero,← map_add,← map_sub]; apply hvan
      rw [map_sub,map_add,Classical.choose_spec (E.surjective_g (c1+c2)),Classical.choose_spec
        (E.surjective_g c1),
       Classical.choose_spec (E.surjective_g c2),sub_self] }
  refine ⟨ps,dxt _ _ fun b => ?_⟩
  change (ph: RCC R E.B) (Classical.choose (E.surjective_g (E.g b)))=(ph: RCC R E.B) b
  rw [← sub_eq_zero,← map_sub]; apply hvan
  rw [map_sub,Classical.choose_spec (E.surjective_g (E.g b)),sub_self]
 have hfg0: rcp E.g≫rcp E.f=0:=mhe <| lxt fun ps=>dxt _ _ fun a => by
   change (ps: RCC R E.C) (E.g (E.f a))=0; rw [E.exact_fg.apply_apply_eq_zero,map_zero]
 have hr_ex: ∀ ph: rcm E.B,
  ∃! ps: rcm E.C,rcp E.g ps=ph - s (rcp E.f ph) := by
  intro ph
  have hk: rcp E.f (ph - s (rcp E.f ph))=0 := by
   rw [map_sub]; have hsφ:=congrArg (fun k: rcm E.A ⟶ rcm E.A=>k (rcp E.f ph)) hs
   change rcp E.f ph - (s≫rcp E.f) (rcp E.f ph)=0; rw [hsφ]; exact sub_self _
  obtain ⟨ps,hps⟩:=hker _ hk; exact ⟨ps,hps,fun ψ' hψ'=>hg_inj (hψ'.trans hps.symm)⟩
 let r: rcm E.B ⟶ rcm E.C:=moh
  { toFun := fun ph => Classical.choose (hr_ex ph)
    map_add':=fun φ₁ φ₂=>hg_inj (by
     rw [map_add (rcp E.g).hom,(Classical.choose_spec (hr_ex (φ₁ + φ₂))).1,
      (Classical.choose_spec (hr_ex φ₁)).1,(Classical.choose_spec (hr_ex φ₂)).1,
      map_add (rcp E.f).hom,map_add s.hom]; abel)
    map_smul':=fun c ph=>hg_inj (by
     dsimp; rw [map_smul (rcp E.g).hom,(Classical.choose_spec (hr_ex (c•ph))).1,
      (Classical.choose_spec (hr_ex ph)).1,map_smul (rcp E.f).hom,
      map_smul s.hom,smul_sub]) }
 have hr: rcp E.g≫r = 𝟙 (rcm E.C) := by
  ext ps
  apply hg_inj
  change rcp E.g (Classical.choose (hr_ex (rcp E.g ps)))=rcp E.g ps
  rw [(Classical.choose_spec (hr_ex (rcp E.g ps))).1]
  have h0: rcp E.f (rcp E.g ps)=0:=congrArg (fun k: rcm E.C ⟶ rcm E.A=>k ps) hfg0
  rw [h0,map_zero,sub_zero]
 let splitEqv: (rcm E.B: Type u) ≃ₗ[R]
  (↥(rcm E.A) × ↥(rcm E.C)) :=
  { toFun := fun ph => (rcp E.f ph,r ph)
    invFun:=fun p=>s p.1+rcp E.g p.2
    map_add':=fun φ₁ φ₂ => by simp
    map_smul':=fun c ph=>by simp
    left_inv:=fun ph=>by
     change s (rcp E.f ph)+rcp E.g (Classical.choose (hr_ex ph))=ph
     rw [(Classical.choose_spec (hr_ex ph)).1]; abel
    right_inv:=fun p=>by
     refine Prod.ext ?_ ?_
     · dsimp; rw [map_add (rcp E.f).hom]
       have h1: rcp E.f (s p.1)=p.1:=congrArg (fun k: rcm E.A ⟶ rcm E.A=>k p.1) hs
       have h2: rcp E.f (rcp E.g p.2)=0:=congrArg (fun k: rcm E.C ⟶ rcm E.A=>k p.2) hfg0
       rw [h1,h2,add_zero]
     · dsimp; rw [map_add r.hom]
       have h2: r (rcp E.g p.2)=p.2:=congrArg (fun k: rcm E.C ⟶ rcm E.C=>k p.2) hr
       have h1: r (s p.1)=0 := by
        apply hg_inj
        rw [map_zero]; exact (Classical.choose_spec (hr_ex (s p.1))).1.trans (by
         have hsf: rcp E.f (s p.1)=p.1:=congrArg (fun k: rcm E.A ⟶ rcm E.A=>k p.1) hs
         rw [hsf,sub_self])
       rw [h1,h2,zero_add] }
 exact ⟨⟨s,hs⟩, ⟨r,hr⟩, ⟨splitEqv.toModuleIso⟩⟩
private lemma vl {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : Injective
 (rightDoubleCharEval M) ∧
  IPR (qv (rightDoubleCharEval M) (by
   intro x y hxy; rw [← sub_eq_zero]; by_contra hne; obtain ⟨c,hc⟩:=ecz hne
   have h0: (rightDoubleCharEval M (x - y): LCC R (rcm M))
    (c: RCC R M)=0 := by
    rw [map_sub (rightDoubleCharEval M).hom,sub_eq_zero.2 hxy]; rfl
   exact hc h0)) := by
 have hinj: Injective (rightDoubleCharEval M) := by
  intro x y hxy; rw [← sub_eq_zero]; by_contra hne; obtain ⟨c,hc⟩:=ecz hne
  have h0: (rightDoubleCharEval M (x - y): LCC R (rcm M))
   (c: RCC R M)=0 := by
   rw [map_sub (rightDoubleCharEval M).hom,sub_eq_zero.2 hxy]; rfl
  exact hc h0
 refine ⟨hinj,fun N z₁ z2 hz => ?_⟩
 rw [← sub_eq_zero]; by_contra hne; obtain ⟨ch,hch⟩:=ecz hne
 let θ : BT R (lcm0 (rcm M)) N →+ AddCircle (1: ℚ):=qk (amk (fun (Ph: LCC R (rcm M))=>amk
     (fun n => Ph { toFun := fun m => ch (balancedTmul R (M := M) (N := N) m n)
                    map_zero':=(congrArg ch (qd n)).trans (map_zero ch)
                    map_add':=fun m1 m2=>(congrArg ch (qb m1 m2 n)).trans (map_add ch _ _) })
     (fun n1 n2=>(congrArg Ph (dxt _ _ fun m =>
      (congrArg ch (qc m n1 n2)).trans (map_add ch _ _))).trans
      (map_add Ph _ _)))
    (fun _ _=>axt fun _=>rfl))
   (fun r Ph n=>congrArg Ph (dxt _ _ fun m=>congrArg ch (qa (M:=M) (N:=N) r m n)))
 have hcomp : θ.comp (balancedRTensor (rightDoubleCharEval M).hom N)=ch:=qj fun _ _=>rfl
 have hsub: balancedRTensor (rightDoubleCharEval M).hom N (z₁ - z2)=0 :=
  (map_sub (balancedRTensor (rightDoubleCharEval M).hom N) z₁ z2).trans (sub_eq_zero.2 hz)
 exact hch ((dcf hcomp (z₁ - z2)).symm.trans ((congrArg θ hsub).trans (map_zero θ)))

/-- Pontryagin-Lambek character duality for the tensor-exactness relation over any unital ring `R`:
(1) `M ⊥ E` holds iff `E.f ⧄ M⁺`; (2) `R_R⁺` is an injective cogenerator of `R-Mod`; (3) `E` is
left-pure iff `E.f⁺ : E.B⁺ ⟶ E.A⁺` is a split epimorphism; and (4) the canonical evaluation
`η_N : N ⟶ N⁺⁺` is a pure monomorphism. -/
theorem tensorExact_iff_charMod_lifting (R : Type u) [Ring R] :
    (∀ (M : ModuleCat.{u} Rᵐᵒᵖ) (E : LeftShortExact.{u} R),
      TensorExact M E ↔ HasExtensionAlong E.f (rightCharMod M)) ∧
    (Module.Injective R (rightCharMod (regularRightMod R)) ∧
      ∀ (A : ModuleCat.{u} R) (a : A), a ≠ 0 →
        ∃ φ : A ⟶ rightCharMod (regularRightMod R), φ a ≠ 0) ∧
    (∀ E : LeftShortExact.{u} R,
      IsPureLeft E ↔ ∃ s : leftCharMod E.A ⟶ leftCharMod E.B, s ≫ leftCharMap E.f = 𝟙 _) ∧
    (∀ N : ModuleCat.{u} R, Function.Injective (leftDoubleCharEval N) ∧
      ∀ E : LeftShortExact.{u} R,
        E.A = N → E.B = rightCharMod (leftCharMod N) →
        HEq E.f (leftDoubleCharEval N) → IsPureLeft E) := by
 refine ⟨fun M E=>ve M E, ⟨vg R,fun A a ha=>vh A ha⟩, fun E => ?_, fun N=>⟨(vi N).1,?_⟩⟩
 · constructor
   · intro hE; obtain ⟨β,hβ⟩:=(ve (lcm0 E.A) E).1 (hE (lcm0 E.A)) (leftDoubleCharEval E.A)
     let s: lcm0 E.A ⟶ lcm0 E.B:=moh
      { toFun := fun ps =>
         { toFun := fun b => (β b : RCC R (lcm0 E.A)) ps
           map_zero' := by change (β 0: RCC R _) ps=0; rw [map_zero]; rfl
           map_add':=fun b1 b2 => by change (β (b1+b2): RCC R _) ps=_; rw [map_add]; rfl }
        map_add':=fun ψ₁ ψ₂=>dxt _ _ fun b=>map_add (β b: RCC R (lcm0 E.A)) ψ₁ ψ₂
        map_smul':=fun r ps=>dxt _ _ fun b => by
         change (β.hom b: RCC R _) (r•ps)=(β.hom (unop r•b): RCC R _) ps; rw [β.hom.map_smul]; rfl }
     exact ⟨s, mhe <| lxt fun ps=>dxt _ _ fun a =>
      congrArg (fun k: E.A ⟶ rcm (lcm0 E.A)=>(k a: RCC R _) ps) hβ⟩
   · rintro ⟨s,hs⟩ M; rw [ve]; intro α
     let mkA: M→LCC R E.A:=fun m =>
      { toFun := fun a => (α.hom a : RCC R M) m
        map_zero' := by rw [map_zero]; rfl
        map_add':=fun a1 a2 => by rw [map_add]; rfl }
     have hmk0: mkA 0=0:=dxt _ _ fun a=>map_zero (α.hom a)
     have hmkA: ∀ m1 m2, mkA (m1+m2)=mkA m1+mkA m2 :=
      fun m1 m2=>dxt _ _ fun a=>map_add (α.hom a) m1 m2
     have hmkS: ∀ (r: R) m, mkA (op r•m)=op r•mkA m:=fun r m=>dxt _ _ fun a => by
       change (α.hom a) (op r•m)=(α.hom (r•a)) m; rw [α.hom.map_smul]; rfl
     let β : E.B ⟶ rcm M:=moh
      { toFun := fun b =>
         { toFun := fun m => (s.hom (mkA m)) b
           map_zero' := by rw [hmk0,map_zero]; rfl
           map_add':=fun m1 m2 => by rw [hmkA,map_add]; rfl }
        map_add':=fun b1 b2=>dxt _ _ fun m=>map_add (s.hom (mkA m)) b1 b2
        map_smul':=fun r b=>dxt _ _ fun m => by
         have:=congrArg (fun φ : LCC R E.B => φ b) (s.hom.map_smul (op r) (mkA m))
         exact this.symm.trans (congrArg (fun ps: LCC R E.A=>(s.hom ps) b) (hmkS r m).symm) }
     exact ⟨β, mhe <| lxt fun a=>dxt _ _ fun m =>
      congrArg (fun k: lcm0 E.A ⟶ lcm0 E.A=>(k.hom (mkA m)) a) hs⟩
 · rintro ⟨A,B,C,f,g,hf',hfg,hg⟩ hA hB hf M
   dsimp at hA hB hf; subst hA; subst hB; cases eq_of_heq hf
   exact (txi M _).2 ((vi A).2 M)
private noncomputable def vm {R : Type u} [Ring R] {ι : Type u} (F : ι → ModuleCat.{u} Rᵐᵒᵖ) :
 (rcm (mco Rᵐᵒᵖ (⨁ i, ↥(F i))) : Type u) ≃ₗ[R] (∀ i : ι, rcm (F i)) := by
 classical
 exact
  { toFun := fun ch i =>
     { toFun := fun m => ch (lof Rᵐᵒᵖ ι (fun j => ↥(F j)) i m)
       map_zero':=(congrArg ch (map_zero _)).trans (map_zero ch)
       map_add':=fun a b=>(congrArg ch (map_add _ a b)).trans (map_add ch _ _) }
    invFun:=fun g=>toAddMonoid fun i=>(g i: ↥(F i) →+ AddCircle (1: ℚ))
    map_add':=fun _ _=>rfl
    map_smul':=fun r ch=>funext fun i=>dxt _ _ fun m =>
     congrArg ch ((lof Rᵐᵒᵖ ι (fun j=>↥(F j)) i).map_smul (op r) m).symm
    left_inv:=fun ch=>dxt _ _ fun x =>
     dio x ((map_zero _).trans (map_zero ch).symm)
      (fun i m=>tao (fun j=>(_: ↥(F j) →+ AddCircle (1: ℚ))) i m)
      (fun a b ha hb=>((map_add _ a b).trans (congrArg₂ (· + ·) ha hb)).trans
       (map_add ch a b).symm)
    right_inv:=fun g=>funext fun i=>dxt _ _ fun m =>
     tao (fun j=>(g j: ↥(F j) →+ AddCircle (1: ℚ))) i m }
private lemma vn {R : Type u} [Ring R] {A B X Y : ModuleCat.{u} R}
 {f : A ⟶ B} (hY : HEA f Y) (hXY : IsDirectSummandMod X Y) :
 HasExtensionAlong f X := by
 obtain ⟨i,r,hir⟩:=hXY; intro α; obtain ⟨β,hβ⟩:=hY (α ≫ i)
 exact ⟨β ≫ r,by rw [← cas,hβ,cas,hir,cci]⟩
private lemma vo {R : Type u} [Ring R] {A B : ModuleCat.{u} R} {f : A ⟶ B}
 {ι : Type u} {X : ι → ModuleCat.{u} R} (hX : ∀ i, HEA f (X i)) :
 HEA f (mco R (∀ i, X i)) := by
 intro α; have hext: ∀ i : ι, ∃ βi: B ⟶ X i,
  f ≫ βi=moh
   { toFun := fun a => α.hom a i
     map_add':=fun a b=>congrFun (α.hom.map_add a b) i
     map_smul':=fun r a=>congrFun (α.hom.map_smul r a) i }:=fun i=>hX i _
 let β : B ⟶ mco R (∀ i,X i):=moh
  { toFun := fun b i => Classical.choose (hext i) b
    map_add':=fun _ _=>by ext i; simp
    map_smul':=fun _ _=>by ext i; simp }
 refine ⟨β,?_⟩; ext a i
 exact congrArg (fun k: A ⟶ X i=>k a) (Classical.choose_spec (hext i))

/-- **Theorem A (Exact Universal Module-Side Galois Closure)**: over any unital associative ring `R`
and for any small set `𝒜` of right `R`-modules and any right `R`-module `N`, the following four
conditions are equivalent:
(1) `N ∈ leftOrth (rightOrth 𝒜)`;
(2) `N⁺` is a direct summand of a small product `∏ i, (F i)⁺` with `F i ∈ 𝒜 ∪ {R_R}`;
(3) `N⁺` is a direct summand of `(⨁ i, ↥(F i))⁺` for a small family `F i ∈ 𝒜 ∪ {R_R}`;
(4) `N⁺` is a direct summand of `E × ∏ j, (F j)⁺` for an injective left `R`-module `E` and a small
family `F j ∈ 𝒜`. -/
theorem galoisClosure_mod_tfae {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) [Small.{u} 𝒜] (N : ModuleCat.{u} Rᵐᵒᵖ) :
    List.TFAE
      [N ∈ leftOrth (rightOrth 𝒜),
       ∃ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ),
         (∀ i, F i ∈ 𝒜 ∨ F i = regularRightMod R) ∧
           IsDirectSummandMod (rightCharMod N)
             (ModuleCat.of R (∀ i, rightCharMod (F i))),
       ∃ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ),
         (∀ i, F i ∈ 𝒜 ∨ F i = regularRightMod R) ∧
           IsDirectSummandMod (rightCharMod N)
             (rightCharMod (ModuleCat.of Rᵐᵒᵖ (⨁ i, ↥(F i)))),
       ∃ (E : ModuleCat.{u} R) (κ : Type u) (F : κ → ModuleCat.{u} Rᵐᵒᵖ),
         Module.Injective R E ∧ (∀ j, F j ∈ 𝒜) ∧
           IsDirectSummandMod (rightCharMod N)
             (ModuleCat.of R (E × ∀ j, rightCharMod (F j)))] := by
 tfae_have 1→2 := by
  intro hN; let α₀: Type u:=Shrink.{u} 𝒜; let eα : α₀ ≃ 𝒜 := (equivShrink.{u} 𝒜).symm
  let idx₀: Type u:=Sum α₀ (ULift.{u} Unit)
  let M₀: idx₀→ModuleCat.{u} Rᵐᵒᵖ := Sum.elim (fun a=>(eα a).1) (fun _=>rrm R)
  have hM₀: ∀ a: idx₀, M₀ a ∈ 𝒜 ∨ M₀ a=rrm R:=fun a =>
   match a with
   | Sum.inl a=>Or.inl (eα a).2
   | Sum.inr _=>Or.inr rfl
  let ι : Type u := Σ a: idx₀, (rcm N ⟶ rcm (M₀ a)); let F : ι → ModuleCat.{u} Rᵐᵒᵖ := fun i=>M₀ i.1
  let P: ModuleCat.{u} R:=mco R (∀ i : ι, rcm (F i)); let diag: rcm N ⟶ P:=moh
   { toFun := fun x i => i.2.hom x
     map_add':=fun a b=>funext fun i=>i.2.hom.map_add a b
     map_smul':=fun r a=>funext fun i=>i.2.hom.map_smul r a }
  have hdiag_inj: Injective diag := by
   intro x y hxy; rw [← sub_eq_zero]; by_contra hne; obtain ⟨ph,hφ⟩:=vh (rcm N) hne
   have h0: ph (x - y)=0 := by
    rw [map_sub,sub_eq_zero]; exact congrArg (fun g: ∀ i : ι,rcm (F i)=>g ⟨Sum.inr ⟨()⟩,ph⟩) hxy
   exact hφ h0
  let Ediag: LeftShortExact.{u} R:=qv diag hdiag_inj
  have hEdiag: Ediag∈rightOrth 𝒜 := by
   intro M hM; rw [ve]; intro ps; let a : α₀:=eα.symm ⟨M,hM⟩
   have ha: M₀ (Sum.inl a)=M:=congrArg sbv (eα.apply_symm_apply ⟨M,hM⟩)
   let ψ': rcm N ⟶ rcm (M₀ (Sum.inl a)):=ha.symm ▸ ps; let i0 : ι := ⟨Sum.inl a,ψ'⟩
   let proj: P ⟶ rcm (M₀ (Sum.inl a)):=moh
    { toFun := fun g => g i0
      map_add':=fun _ _=>rfl
      map_smul':=fun _ _=>rfl }
   let eM: rcm (M₀ (Sum.inl a)) ≅ rcm M:=eqToIso (congrArg rcm ha); refine ⟨proj≫eM.hom,?_⟩
   have hrec: ∀ (X: ModuleCat.{u} Rᵐᵒᵖ) (hX: M₀ (Sum.inl a)=X) (et: rcm N ⟶ rcm X),
    diag ≫ (moh { toFun := fun g : P => g ⟨Sum.inl a, hX.symm ▸ et⟩
                  map_add':=fun _ _=>rfl
                  map_smul':=fun _ _=>rfl } : P ⟶ _) ≫
     (eqToIso (congrArg rcm hX)).hom=et := by
    rintro _ rfl et; ext x; rfl
   exact hrec M ha ps
  obtain ⟨ret,hret⟩:=(ve N Ediag).1 (hN Ediag hEdiag) (𝟙 (rcm N))
  exact ⟨ι,F,fun i=>hM₀ i.1,diag,ret,hret⟩
 tfae_have 2↔3 := by
  constructor
  · rintro ⟨ι,F,hF,i,r,hir⟩; let e:=(vm F).toModuleIso
    exact ⟨ι, F, hF, i≫e.inv, e.hom≫r, by
     rw [cas,← cas e.inv,e.inv_hom_id,cic,hir]⟩
  · rintro ⟨ι,F,hF,i,r,hir⟩; let e:=(vm F).toModuleIso
    exact ⟨ι, F, hF, i≫e.hom, e.inv≫r, by
     rw [cas,← cas e.hom,e.hom_inv_id,cic,hir]⟩
 tfae_have 2→4 := by
  rintro ⟨ι,F,hF,i,r,hir⟩
  classical
  let κ : Type u := {x : ι // F x ∈ 𝒜}; let tu: Type u := {x : ι // F x ∉ 𝒜}
  have hτ : ∀ t: tu, F t.1=rrm R:=fun t=>(hF t.1).resolve_left t.2
  let E: ModuleCat.{u} R:=mco R (∀ _: tu, rcm (rrm R))
  have hEinj: MIj R E := by
   let: MIj R (rcm (rrm R)):=vg R
   exact Module.Injective.pi R (fun _: tu=>(rcm (rrm R): Type u))
  let eqv: (∀ x : ι, rcm (F x)) ≃ₗ[R]
   E × (∀ j : κ, rcm (F j.1)) :=
   { toFun := fun g =>
      (fun t=>cast (congrArg (fun X=>(rcm X: Type u)) (hτ t)) (g t.1), fun j=>g j.1)
     invFun:=fun p x =>
      if hx: F x ∈ 𝒜 then p.2 ⟨x,hx⟩
      else cast (congrArg (fun X=>(rcm X: Type u)) (hτ ⟨x,hx⟩).symm) (p.1 ⟨x,hx⟩)
     map_add':=fun g₁ g2=>Prod.ext (funext fun t =>
      (show ∀ {X Y: ModuleCat.{u} Rᵐᵒᵖ} (h: X=Y) (u v: rcm X),
       (congrArg (fun Z=>(rcm Z: Type u)) h).mp (u+v)=(congrArg (fun Z=>(rcm Z: Type u)) h).mp u +
        (congrArg (fun Z=>(rcm Z: Type u)) h).mp v from
       fun h _ _ => by subst h; rfl) (hτ t) (g₁ t.1) (g2 t.1)) rfl
     map_smul':=fun c g=>Prod.ext (funext fun t =>
      (show ∀ {X Y: ModuleCat.{u} Rᵐᵒᵖ} (h: X=Y) (u: rcm X),
       (congrArg (fun Z=>(rcm Z: Type u)) h).mp (c•u) =
        c•(congrArg (fun Z=>(rcm Z: Type u)) h).mp u from
       fun h _ => by subst h; rfl) (hτ t) (g t.1)) rfl
     left_inv:=fun g => by
      ext x
      by_cases hx: F x ∈ 𝒜
      · simp [hx]
      · simp [hx]
     right_inv:=fun p=>Prod.ext (funext fun t => by
       dsimp; rw [dif_neg t.2]; exact (show ∀ {X Y: ModuleCat.{u} Rᵐᵒᵖ} (h: X=Y) (v: rcm Y),
        (congrArg (fun Z=>(rcm Z: Type u)) h).mp ((congrArg (fun Z=>
          (rcm Z: Type u)) h).mpr v)=v from
        fun h _ => by subst h; rfl) (hτ t) (p.1 t))
      (funext fun j => by dsimp; rw [dif_pos j.2]) }
  let e:=eqv.toModuleIso
  exact ⟨E, κ, fun j=>F j.1, hEinj, fun j=>j.2, i≫e.hom, e.inv≫r, by
   rw [cas,← cas e.hom,e.hom_inv_id,cic,hir]⟩
 tfae_have 4→1 := by
  rintro ⟨E,κ,F,hEinj,hF,hsum⟩ S hS; rw [ve]; refine vn ?_ hsum
  have hEext: HEA S.f E:=fun α => by
   obtain ⟨h,hh⟩:=hEinj.out S.f.hom S.injective_f α.hom; exact ⟨moh h,mhe (lxt hh)⟩
  have hPext: HEA S.f (mco R (∀ j, rcm (F j))):=vo fun j=>(ve (F j) S).1 (hS (F j) (hF j))
  intro α; obtain ⟨β₁,hβ₁⟩:=hEext (α ≫ moh (lfs R E _))
  obtain ⟨β₂,hβ₂⟩:=hPext (α ≫ moh (lsn R E _)); refine ⟨moh (LinearMap.prod β₁.hom β₂.hom),?_⟩
  exact mhe <| lxt fun a=>Prod.ext (congrArg (fun k: S.A ⟶ E=>k.hom a) hβ₁)
   (congrArg (fun k: S.A ⟶ _=>k.hom a) hβ₂)
 tfae_finish
private lemma vp {R : Type u} [Ring R]
 (J : Type u) [SmallCategory J] [IsFiltered J] (F : J ⥤ ModuleCat.{u} Rᵐᵒᵖ) :
 ∃ E : RightShortExact.{u} R, IPR E ∧ E.B = mco Rᵐᵒᵖ (⨁ j, F.obj j) ∧ E.C = fcl.{u, u} F := by
 let B:=mco Rᵐᵒᵖ (⨁ j,F.obj j); let C:=fcl.{u, u} F
 classical
 let gLin: (⨁ j,F.obj j) →ₗ[Rᵐᵒᵖ] C:=toModule Rᵐᵒᵖ J C fun j=>(fcm.{u,u} F j).hom
 have hgsurj: Surjective gLin:=fun c => by
  obtain ⟨j,x,rfl⟩:=fms F c
  exact ⟨lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j x,by simp only [gLin,toModule_lof]; rfl⟩
 let K:=ker gLin; let E: RightShortExact.{u} R :=
  { A := mco Rᵐᵒᵖ K
    B:=B
    C:=C
    f:=moh K.subtype
    g:=moh gLin
    injective_f:=K.injective_subtype
    exact_fg:=fun b=>⟨fun hb=>⟨⟨b,hb⟩,rfl⟩,fun ⟨a,ha⟩=>ha ▸ a.2⟩
    surjective_g:=hgsurj }
 refine ⟨E,fun N z₁ z2 hz => ?_,rfl,rfl⟩
 have hsub: balancedRTensor K.subtype N (z₁ - z2)=0 := by rw [map_sub]; exact sub_eq_zero.2 hz
 suffices h0: z₁ - z2=0 by exact sub_eq_zero.1 h0
 have hrep: ∀ w: BT R K N, ∃ (m: ℕ) (k: Fin m→K) (n: Fin m→N),
   w=∑ t: Fin m,balancedTmul R (k t) (n t) :=
  qi ⟨0,fe0,fe0,Finset.sum_empty.symm⟩
   (fun k n=>⟨1,fun _=>k,fun _=>n,(Fin.sum_univ_one fun _=>_).symm⟩)
   (fun w1 w2 ⟨m1,k1,n1,hw₁⟩ ⟨m2,k2,n2,hw₂⟩ =>
    ⟨m1+m2,fad k1 k2,fad n1 n2,by
     rw [hw₁,hw₂,Fin.sum_univ_add]; simp only [Fin.addCases_left,Fin.addCases_right]⟩)
 obtain ⟨m,kv,nv,hw⟩:=hrep (z₁ - z2)
 let S: Finset J:=Finset.univ.biUnion fun t: Fin m=>(kv t).1.support
 have hcone_fin: ∀ T: Finset J, ∃ (j0: J), ∀ j∈T, Nonempty (j ⟶ j0) := by
  intro T
  induction T using fio with
  | empty=>exact ⟨IsFiltered.nonempty.some,fun _ h=>(Finset.notMem_empty _ h).elim⟩
  | @insert a s ha ih =>
   obtain ⟨j0,hj₀⟩:=ih; refine ⟨ifm a j0,fun j hj => ?_⟩
   rcases Finset.mem_insert.1 hj with rfl | hjs
   · exact ⟨ltm j j0⟩
   · exact ⟨(hj₀ j hjs).some≫rtm a j0⟩
 obtain ⟨j0,hj₀⟩:=hcone_fin S; let u0: ∀ j∈S, j ⟶ j0:=fun j hj=>(hj₀ j hj).some
 have hsum_zero: ∀ t: Fin m, fmk F
   ⟨j0,∑ j∈S.attach,F.map (u0 j.1 j.2) ((kv t).1 j.1)⟩=0 := by
  intro t; have hmem: ∀ (T: Finset {j // j∈S}),fmk F
    ⟨j0,∑ j∈T,F.map (u0 j.1 j.2) ((kv t).1 j.1)⟩ =
    ∑ j∈T,gLin (lof Rᵐᵒᵖ J (fun i=>F.obj i) j.1 ((kv t).1 j.1)) := by
   intro T
   induction T using fio with
   | empty=>simp only [Finset.sum_empty]; exact (fcz F j0).symm
   | @insert a s ha ih =>
    rw [sum_insert ha,sum_insert ha,← ih]
    have hadd: fmk F ⟨j0,F.map (u0 a.1 a.2) ((kv t).1 a.1) +
      ∑ j∈s,F.map (u0 j.1 j.2) ((kv t).1 j.1)⟩ =
     fmk F ⟨j0,F.map (u0 a.1 a.2) ((kv t).1 a.1)⟩ +
      fmk F ⟨j0,∑ j∈s,F.map (u0 j.1 j.2) ((kv t).1 j.1)⟩ :=
     (by have h:=(fca F ⟨j0,F.map (u0 a.1 a.2) ((kv t).1 a.1)⟩
          ⟨j0,∑ j∈s,F.map (u0 j.1 j.2) ((kv t).1 j.1)⟩ j0 (𝟙 j0) (𝟙 j0)).symm
         simpa [F.map_id] using h)
    rw [hadd]; congr 1
    simp only [gLin,toModule_lof]; exact fmm F (u0 a.1 a.2) ((kv t).1 a.1)
  refine (hmem fuv).trans ?_
  refine (sum_attach S (fun j=>gLin (lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j ((kv t).1 j)))).trans ?_
  have hdecomp: (kv t).1 =
   ∑ j∈S,DirectSum.lof Rᵐᵒᵖ J (fun i=>F.obj i) j ((kv t).1 j) := by
   ext j
   rw [dsa]; by_cases hj: j∈S
   · rw [fss j (fun b _ hb=>zk hb _) (fun h=>(h hj).elim),zl]
   · rw [fsz fun b hb=>zk (fun h=>hj (by subst h; exact hb)) _]
     exact nms.1 fun h=>hj (Finset.mem_biUnion.2 ⟨t,mem_univ t,h⟩)
  rw [← map_sum,← hdecomp]; exact (kv t).2
 have hkill: ∀ (r: ℕ) (x: Fin r→F.obj j0),
  (∀ t: Fin r,fmk F ⟨j0,x t⟩=0) →
  ∃ (j1: J) (v: j0 ⟶ j1),∀ t: Fin r,F.map v (x t)=0 := by
  intro r
  induction r with
  | zero=>exact fun _ _=>⟨j0,𝟙 j0,fun t=>fe0 t⟩
  | succ r ih =>
   intro x hx; obtain ⟨j1,v,hv⟩:=ih (fun t=>x t.castSucc) (fun t=>hx t.castSucc)
   have hlast: fmk F ⟨j1,F.map v (x (Fin.last r))⟩ =
    fmk F ⟨j1,0⟩ := by
    rw [fmm F v]; exact (hx (Fin.last r)).trans (fcz F j1)
   obtain ⟨j2,w1,_,hw₁⟩:=(zz F _ _).1 hlast; rw [map_zero] at hw₁
   refine ⟨j2,v≫w1,fun t=>Fin.lastCases ?_ (fun t₀ => ?_) t⟩
   · simpa [F.map_comp] using hw₁
   · simp [F.map_comp,hv t₀]
 obtain ⟨j1,v,hv⟩:=hkill m
  (fun t=>∑ j∈S.attach,F.map (u0 j.1 j.2) ((kv t).1 j.1)) hsum_zero
 let rF: ∀ j: J, ↥(F.obj j) →ₗ[Rᵐᵒᵖ] ↥K:=fun j =>
  if hj: j∈S then
   { toFun := fun x =>
      ⟨lof Rᵐᵒᵖ J (fun i=>F.obj i) j x -
       lof Rᵐᵒᵖ J (fun i=>F.obj i) j1 (F.map (u0 j hj≫v) x),by
       simp only [K,mem_ker,map_sub,gLin,toModule_lof]
       change fmk F ⟨j,x⟩ -
        fmk F ⟨j1,F.map (u0 j hj≫v) x⟩=0
       rw [fmm F (u0 j hj≫v) x,sub_self]⟩
     map_add':=fun x1 x₂ => by apply sxt; change _=(_ - _)+(_ - _); simp only [map_add]; abel
     map_smul':=fun r x=>by apply sxt; simp [smul_sub] }
  else 0
 let rh: (⨁ j,F.obj j) →ₗ[Rᵐᵒᵖ] K:=toModule Rᵐᵒᵖ J K rF
 have hρk: ∀ t: Fin m, rh (K.subtype (kv t))=kv t := by
  intro t; apply sxt
  have hdecomp: (kv t).1 =
   ∑ j∈S,lof Rᵐᵒᵖ J (fun i=>F.obj i) j ((kv t).1 j) := by
   ext j
   rw [dsa]; by_cases hj: j∈S
   · rw [fss j (fun b _ hb=>zk hb _) (fun h=>(h hj).elim),zl]
   · rw [fsz fun b hb=>zk (fun h=>hj (by subst h; exact hb)) _]
     exact nms.1 fun h=>hj (Finset.mem_biUnion.2 ⟨t,mem_univ t,h⟩)
  have hsum1: (rh (kv t).1).1=∑ j∈S.attach,
   (lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j.1 ((kv t).1 j.1) - lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j1
     (F.map v (F.map (u0 j.1 j.2) ((kv t).1 j.1)))) := by
   have h1: rh (kv t).1=∑ j∈S.attach,
    rh (lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j.1 ((kv t).1 j.1)) := by
    conv_lhs=>rw [show (kv t).1=_ from hdecomp]
    rw [map_sum,← sum_attach S]
   exact (congrArg K.subtype h1).trans ((map_sum K.subtype _ _).trans (fsc rfl fun j _=>by
     have hρ1: (rh (lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j.1 ((kv t).1 j.1))).1 =
      (rF j.1 ((kv t).1 j.1)).1 :=
      congrArg sbv (zh rF j.1 ((kv t).1 j.1))
     have hρ2: (rF j.1 ((kv t).1 j.1)).1=lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j.1 ((kv t).1 j.1) -
       lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j1 (F.map (u0 j.1 j.2≫v) ((kv t).1 j.1)) := by
      exact congrArg (fun g: ↥(F.obj j.1) →ₗ[Rᵐᵒᵖ] ↥K=>(g ((kv t).1 j.1)).1)
       (show rF j.1=_ from dif_pos j.2)
     exact hρ1.trans (hρ2.trans (by rw [F.map_comp]; rfl))))
  exact hsum1.trans (by
   rw [sum_sub_distrib,← map_sum,← map_sum,hv t,map_zero,sub_zero,
    sum_attach S (fun j=>lof Rᵐᵒᵖ J (fun i=>↥(F.obj i)) j ((kv t).1 j))]
   exact hdecomp.symm)
 have hret:=congrArg (balancedRTensor rh N) hsub; rw [map_zero,hw,map_sum,map_sum] at hret
 have hfix: (∑ t: Fin m,
  balancedRTensor rh N (balancedRTensor K.subtype N (balancedTmul R (kv t) (nv t)))) =
  ∑ t: Fin m,balancedTmul R (kv t) (nv t) :=
  fsc rfl fun t _=>by rw [qh,qh,hρk t]
 rw [hfix,← hw] at hret; exact hret
private lemma vq {R : Type u} [Ring R]
 {K0 : Set (ModuleCat.{u} Rᵐᵒᵖ)} (h𝒞 : IsPureSubcat K0) : ICS K0 := by
 refine ⟨h𝒞.1,h𝒞.2.1,?_,?_,h𝒞.2.2.2.2⟩
 · intro J _ _ F hF c ⟨hc⟩; obtain ⟨E,hEpure,hEB,hEC⟩:=vp J F
   have hB: E.B∈K0:=hEB ▸ h𝒞.2.1 J F.obj hF (zg F.obj) ⟨zj F.obj⟩
   have hC: fcl.{u,u} F∈K0:=hEC ▸ h𝒞.2.2.2.1 E hEpure hB
   let e: fcl.{u,u} F ≅ c.pt:=cpu (fci.{u,u} F) hc; exact h𝒞.1 hC ⟨e⟩
 · intro M N i r hir hM
   have hi: Injective i:=fun x y hxy=>by
    have h1:=congrArg r hxy; have hx:=congrArg (fun k: N ⟶ N=>k x) hir
    have hy:=congrArg (fun k: N ⟶ N=>k y) hir
    exact hx.symm.trans (h1.trans hy)
   let E: RightShortExact.{u} R:=qv i hi
   have hEpure: IPR E:=fun P z₁ z2 hz=>by
    have h1:=congrArg (balancedRTensor r.hom P) hz
    change ((balancedRTensor r.hom P).comp (balancedRTensor i.hom P)) z₁ =
     ((balancedRTensor r.hom P).comp (balancedRTensor i.hom P)) z2 at h1
    rw [← qq] at h1
    have hcomp: r.hom.comp i.hom=LinearMap.id:=lxt fun x=>congrArg (fun k: N ⟶ N=>k x) hir
    rw [hcomp,qp] at h1; exact h1
   exact h𝒞.2.2.1 E hEpure hM

/-- Unconditional hidden purity closures and five-tier inclusion hierarchy: for every unital ring
`R` and every (not necessarily small) class `𝒜` of right `R`-modules, `leftOrth (rightOrth 𝒜)` is
closed under pure submodules, pure quotients, and pure extensions, reflects double-character
membership (`N⁺⁺ ∈ ⊥(𝒜⊥) → N ∈ ⊥(𝒜⊥)`), and satisfies
`{M | IsFlatRight M} ⊆ colimitClosure 𝒜 ⊆ pureClosure 𝒜 ⊆ pureExtClosure 𝒜 ⊆ leftOrth (rightOrth
  𝒜)`. -/
theorem galoisClosure_mod_purity_closures {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    (∀ E : RightShortExact.{u} R, IsPureRight E →
      E.B ∈ leftOrth (rightOrth 𝒜) →
      E.A ∈ leftOrth (rightOrth 𝒜) ∧ E.C ∈ leftOrth (rightOrth 𝒜)) ∧
    (∀ E : RightShortExact.{u} R, IsPureRight E →
      E.A ∈ leftOrth (rightOrth 𝒜) → E.C ∈ leftOrth (rightOrth 𝒜) →
      E.B ∈ leftOrth (rightOrth 𝒜)) ∧
    (∀ N : ModuleCat.{u} Rᵐᵒᵖ,
      leftCharMod (rightCharMod N) ∈ leftOrth (rightOrth 𝒜) → N ∈ leftOrth (rightOrth 𝒜)) ∧
    ({M : ModuleCat.{u} Rᵐᵒᵖ | IsFlatRight M} ⊆ colimitClosure 𝒜 ∧
      colimitClosure 𝒜 ⊆ pureClosure 𝒜 ∧
      pureClosure 𝒜 ⊆ pureExtClosure 𝒜 ∧
      pureExtClosure 𝒜 ⊆ leftOrth (rightOrth 𝒜)) := by
 have hsubquot: ∀ E: RightShortExact.{u} R, IPR E→E.B∈leftOrth (rightOrth 𝒜) →
  E.A∈leftOrth (rightOrth 𝒜)∧E.C∈leftOrth (rightOrth 𝒜) := by
  intro E hE hB; obtain ⟨⟨s,hs⟩, ⟨r,hr⟩, _⟩:=vj E hE; refine ⟨fun S hS => ?_,fun S hS => ?_⟩
  · rw [ve]; exact vn ((ve E.B S).1 (hB S hS)) ⟨s,rcp E.f,hs⟩
  · rw [ve]; exact vn ((ve E.B S).1 (hB S hS)) ⟨rcp E.g,r,hr⟩
 have hext: ∀ E: RightShortExact.{u} R, IPR E →
  E.A∈leftOrth (rightOrth 𝒜)→E.C∈leftOrth (rightOrth 𝒜) →
  E.B∈leftOrth (rightOrth 𝒜) := by
  intro E hE hA hC S hS; obtain ⟨_,_,⟨e⟩⟩:=vj E hE; rw [ve]
  refine vn ?_ ⟨e.hom,e.inv,e.hom_inv_id⟩; intro α
  obtain ⟨β₁,hβ₁⟩:=(ve E.A S).1 (hA S hS) (α ≫ moh (lfs R _ _))
  obtain ⟨β₂,hβ₂⟩:=(ve E.C S).1 (hC S hS) (α ≫ moh (lsn R _ _))
  refine ⟨moh (LinearMap.prod β₁.hom β₂.hom),?_⟩
  exact mhe <| lxt fun a=>Prod.ext (congrArg (fun k: S.A ⟶ _=>k.hom a) hβ₁)
   (congrArg (fun k: S.A ⟶ _=>k.hom a) hβ₂)
 have hrefl: ∀ N: ModuleCat.{u} Rᵐᵒᵖ,
  lcm0 (rcm N)∈leftOrth (rightOrth 𝒜)→N∈leftOrth (rightOrth 𝒜) := by
  intro N hNN; obtain ⟨hinj,hpure⟩:=vl N
  exact (hsubquot (qv (rightDoubleCharEval N) hinj) hpure hNN).1
 have hcol:=wo (rightOrth 𝒜); have hgalPureExt: IsPureExtSubcat (leftOrth (rightOrth 𝒜)) :=
  ⟨⟨hcol.1, hcol.2.1, fun E hE hB=>(hsubquot E hE hB).1,
   fun E hE hB=>(hsubquot E hE hB).2, hcol.2.2.2.2⟩, hext⟩
 exact ⟨hsubquot, hext, hrefl, (csg 𝒜).1, fun M hM K0 h𝒞 => hM K0 ⟨h𝒞.1,vq h𝒞.2⟩,
  fun M hM K0 h𝒞 => hM K0 ⟨h𝒞.1,h𝒞.2.1⟩,
  ssi ⟨qw 𝒜,hgalPureExt⟩⟩

/-! ### Theorem B: Dual sequence-side Galois closure via countable Quillen small object argument -/

private def vr0 {R : Type u} [Ring R] (Z W : ModuleCat.{u} R) :
 BT R (lcm0 Z) W →+ CharacterModule (W ⟶ Z) :=
  qk (amk (fun (ps: LCC R Z)=>amk (fun w =>
      { toFun := fun h=>ps (h.hom w), map_zero':=map_zero ps
        map_add':=fun h₁ h₂=>map_add ps (h₁.hom w) (h₂.hom w) })
     (fun w1 w2=>axt fun h => by
      change ps (h.hom (w1+w2))=ps (h.hom w1)+ps (h.hom w2); rw [map_add,map_add]))
    (fun _ _=>axt fun _=>axt fun _=>rfl))
   (fun r ps w=>axt fun h=>congrArg ps (h.hom.map_smul r w).symm)
private lemma vr1 {R : Type u} [Ring R] (Z : ModuleCat.{u} R) (n : ℕ) :
 Bijective (vr0 Z (mco R (Fin n → R))) := by
  let evMap:=vr0 Z; let W:=mco R (Fin n→R); let inv: CharacterModule (W ⟶ Z) →+ BT R (lcm0 Z) W :=
   { toFun := fun Lm => ∑ i : Fin n,
      balancedTmul R
       ({ toFun := fun z =>
           Lm (moh
            { toFun := fun c => c i • z
              map_add':=fun c1 c2=>add_smul (c1 i) (c2 i) z
              map_smul':=fun r c=>mul_smul r (c i) z })
          map_zero' := by
           have h0: moh
            ({ toFun := fun _ : Fin n → R => (0 : Z)
               map_add':=fun _ _=>(add_zero 0).symm
               map_smul':=fun _ _=>(smul_zero _).symm }: (Fin n→R) →ₗ[R] Z) =
            (0: W ⟶ Z):=rfl
           rw [← map_zero Lm,← h0]; exact congrArg Lm (mhe (lxt fun c=>smul_zero (c i)))
          map_add':=fun z₁ z2=>by
           rw [← map_add Lm]; exact congrArg Lm (mhe (lxt fun c=>smul_add (c i) z₁ z2)) }: LCC R Z)
       (Pi.single i 1: Fin n→R)
     map_zero' := by
      refine fsz fun i _ => ?_
      refine (congrArg (fun ph: LCC R Z =>
       balancedTmul R (M:=lcm0 Z) ph (Pi.single i 1: Fin n→R))
        (dxt _ _ fun _=>rfl: _=(0: LCC R Z))).trans
        (qd _)
     map_add':=fun Λ₁ Λ₂ =>
      let mkφ (Lm: CharacterModule (W ⟶ Z)) (i: Fin n): LCC R Z :=
       { toFun := fun z => Lm (moh
          { toFun := fun c : Fin n → R => c i • z
            map_add':=fun c1 c2=>add_smul (c1 i) (c2 i) z
            map_smul':=fun r c=>mul_smul r (c i) z })
         map_zero':=(congrArg Lm (mhe (lxt fun c=>smul_zero (c i)))).trans (map_zero Lm)
         map_add':=fun z₁ z2=>(congrArg Lm (mhe
          (lxt fun c=>smul_add (c i) z₁ z2))).trans (map_add Lm _ _) }
      (fsc rfl fun i _ =>
       qb (M:=lcm0 Z) (N:=W) (mkφ Λ₁ i) (mkφ Λ₂ i) (Pi.single i 1)).trans sum_add_distrib }
  have hli: ∀ t: BT R (lcm0 Z) W,inv (evMap W t)=t := by
   refine qi (by rw [map_zero,map_zero]) ?_ (fun x y hx hy=>by rw [map_add,map_add,hx,hy])
   intro ps c; have hc: c=∑ i: Fin n,c i•(Pi.single i 1: Fin n→R) := by ext i; simp [single_apply]
   have htmul_sum: ∀ (S: Finset (Fin n)),
    balancedTmul R ps (∑ i∈S,c i•(Pi.single i 1: Fin n→R)) =
     ∑ i∈S,balancedTmul R (op (c i)•ps) (Pi.single i 1: Fin n→R) := by
    intro S
    classical
    induction S using fio with
    | empty=>rw [Finset.sum_empty,Finset.sum_empty,qe]
    | insert a s ha ih =>
     rw [sum_insert ha,sum_insert ha,qc,ih,qa]
   conv_rhs=>rw [hc,htmul_sum fuv]
   simp only [inv,AddMonoidHom.coe_mk,ZeroHom.coe_mk]
   refine fsc rfl fun i _=>congrArg (fun ph: LCC R Z =>
     balancedTmul R (M:=lcm0 Z) (N:=W) ph (Pi.single i 1: Fin n→R))
    (dxt _ _ fun z=>by change ps ((c i)•z)=((op (c i))•ps) z; rfl)
  have hri: ∀ Lm: CharacterModule (W ⟶ Z),evMap W (inv Lm)=Lm := by
   intro Lm; refine axt fun h => ?_
   simp only [inv,AddMonoidHom.coe_mk,ZeroHom.coe_mk,map_sum]; let gi: Fin n→(W ⟶ Z):=fun i=>moh
    { toFun := fun c : Fin n → R => c i • h.hom (Pi.single i 1)
      map_add':=fun c1 c2=>add_smul (c1 i) (c2 i) _
      map_smul':=fun r c=>mul_smul r (c i) _ }
   have hsg: ∀ i∈(fuv: Finset (Fin n)),(evMap W) (balancedTmul R (M:=lcm0 Z) (N:=W)
     (amk (fun z=>Lm (moh
      { toFun := fun c : Fin n → R => c i • z
        map_add':=fun c1 c2=>add_smul (c1 i) (c2 i) z
        map_smul':=fun r c=>mul_smul r (c i) z }))
      fun z₁ z2=>(congrArg Lm (mhe (lxt fun c=>smul_add (c i) z₁ z2))).trans (map_add Lm _ _))
     (Pi.single i 1: Fin n→R)) h=Lm (gi i) :=
    fun i _=>congrArg Lm (mhe (lxt fun _=>rfl))
   have happ: ∀ (T: Finset (Fin n)) (g: Fin n→CharacterModule (W ⟶ Z)),
    (∑ i∈T,g i) h=∑ i∈T,g i h:=fun T g=>by
    induction T using fio with
    | empty=>rfl
    | insert a t ha ih =>
     rw [sum_insert ha,sum_insert ha]; exact congrArg (g a h + ·) ih
   refine (happ fuv _).trans ((fsc rfl hsg).trans ?_); rw [← map_sum]
   refine congrArg Lm (mhe (lxt fun c => ?_))
   have hc: c=∑ i: Fin n,c i•(Pi.single i 1: Fin n→R) := by ext i; simp [single_apply]
   have hl: (∑ i: Fin n,gi i).hom c=∑ i: Fin n,c i•h.hom (Pi.single i 1) := by
    have hhs: ∀ s: Finset (Fin n),(∑ i∈s,gi i).hom c =
     ∑ i∈s,c i•h.hom (Pi.single i 1):=fun s=>by
     classical
     refine fio s rfl fun a t ha ih => ?_
     rw [sum_insert ha,sum_insert ha]; exact congrArg (c a•h.hom (Pi.single a 1) + ·) ih
    exact hhs fuv
   have hr: h.hom c=∑ i: Fin n,c i•h.hom (Pi.single i 1) := by
    conv_lhs=>rw [hc]
    rw [map_sum]; exact fsc rfl fun i _=>h.hom.map_smul (c i) (Pi.single i 1)
   exact hl.trans hr.symm
  exact ⟨fun x y h=>by rw [← hli x,← hli y,h],fun Lm=>⟨inv Lm,hri Lm⟩⟩
private lemma vr {R : Type u} [Ring R] (Z A B : ModuleCat.{u} R) [MFP R A] (f : A ⟶ B)
 (hext : HEA f Z) : Injective (balancedLTensor (lcm0 Z) f.hom) := by
 let evMap:=vr0 Z; have hev_fin:=vr1 Z
 have hevA: Injective (evMap A) := by
  obtain ⟨n,m,p,q,hpsurj,hpq⟩:=fpe R A; let Fn:=mco R (Fin n→R)
  let Fm:=mco R (Fin m→R); intro t1 t2 ht
  have hsub: evMap A (t1 - t2)=0 := by rw [map_sub,ht,sub_self]
  suffices h0: t1 - t2=0 by exact sub_eq_zero.1 h0
  obtain ⟨u,hu⟩:=qs (lcm0 Z) hpsurj (t1 - t2); let pcomp: (A ⟶ Z) →ₗ[ℤ] (Fn ⟶ Z) :=
   { toFun := fun h => moh p ≫ h
     map_add':=fun _ _=>Preadditive.comp_add _ _ _ _ _ _
     map_smul':=fun _ _=>Preadditive.comp_zsmul _ _ _ }
  let qcomp: (Fn ⟶ Z) →ₗ[ℤ] (Fm ⟶ Z) :=
   { toFun := fun h => moh q ≫ h
     map_add':=fun _ _=>Preadditive.comp_add _ _ _ _ _ _
     map_smul':=fun _ _=>Preadditive.comp_zsmul _ _ _ }
  have hev_p: CharacterModule.dual pcomp (evMap Fn u)=0 := by
   have hcomm: (CharacterModule.dual pcomp).toAddMonoidHom.comp (evMap Fn) =
    (evMap A).comp (balancedLTensor (lcm0 Z) p) :=
    qj fun _ _=>axt fun _=>rfl
   exact (dcf hcomm u).trans (by change evMap A _=0; rw [hu,hsub])
  let Kq:=ker qcomp
  have hpcomp_range: range pcomp=Kq := by
   ext h
   simp only [mem_range,Kq,mem_ker,pcomp,qcomp]; constructor
   · rintro ⟨hA,rfl⟩; refine mhe <| lxt fun d => ?_
     change hA.hom (p (q d))=0; rw [hpq.apply_apply_eq_zero,map_zero]
   · intro hqh
     have hker: ∀ c: Fin n→R,p c=0→h c=0 := by
      intro c hc; obtain ⟨d,rfl⟩:=(hpq c).1 hc; exact congrArg (fun k: Fm ⟶ Z=>k d) hqh
     let hA: A ⟶ Z:=moh
      { toFun := fun a => h (Classical.choose (hpsurj a))
        map_add':=fun a1 a2=>by
         rw [← sub_eq_zero,← map_add,← map_sub]; apply hker
         rw [map_sub,map_add,Classical.choose_spec (hpsurj (a1+a2)),Classical.choose_spec (hpsurj
           a1),Classical.choose_spec (hpsurj a2),sub_self]
        map_smul':=fun r a=>by
         dsimp; rw [← sub_eq_zero,← map_smul,← map_sub]; apply hker
         rw [map_sub,map_smul,Classical.choose_spec (hpsurj (r•a)),Classical.choose_spec (hpsurj
           a),sub_self] }
     refine ⟨hA,?_⟩; refine mhe <| lxt fun c => ?_
     change h.hom (Classical.choose (hpsurj (p c)))=h.hom c; rw [← sub_eq_zero,← map_sub]
     apply hker
     rw [map_sub,Classical.choose_spec (hpsurj (p c)),sub_self]
  let Im:=range qcomp
  have hvan: ∀ h: Fn ⟶ Z,qcomp h=0→evMap Fn u h=0 := by
   intro h hh; obtain ⟨hA,rfl⟩:=(SetLike.ext_iff.1 hpcomp_range h).2 hh
   exact congrArg (fun Lm: CharacterModule (A ⟶ Z)=>Lm hA) hev_p
  let χIm: CharacterModule Im :=
   { toFun := fun y =>
      evMap Fn u (Classical.choose (LinearMap.mem_range.1 y.2))
     map_zero':=hvan _ (Classical.choose_spec (LinearMap.mem_range.1 (0: Im).2))
     map_add':=fun y1 y2=>by
      rw [← sub_eq_zero,← map_add,← map_sub]; apply hvan
      rw [map_sub,map_add,Classical.choose_spec (LinearMap.mem_range.1 (y1+y2).2),
       Classical.choose_spec (LinearMap.mem_range.1 y1.2),
       Classical.choose_spec (LinearMap.mem_range.1 y2.2)]
      exact sub_self _ }
  obtain ⟨χFm,hχFm⟩:=(CharacterModule.dual_surjective_iff_injective
   (f:=Im.subtype)).2 Im.injective_subtype χIm
  obtain ⟨v,hv⟩:=(hev_fin m).2 χFm
  have huv: u=balancedLTensor (lcm0 Z) q v := by
   apply (hev_fin n).1
   have hcomm: (evMap Fn).comp (balancedLTensor (lcm0 Z) q) =
    (CharacterModule.dual qcomp).toAddMonoidHom.comp (evMap Fm) :=
    qj fun _ _=>axt fun _=>rfl
   have hcv:=congrArg (fun k=>k v) hcomm; dsimp at hcv; rw [hcv,hv]; refine axt fun h => ?_
   have h1: χFm (qcomp h) = χIm ⟨qcomp h,⟨h,rfl⟩⟩ :=
    congrArg (fun Lm: CharacterModule Im=>Lm ⟨qcomp h,⟨h,rfl⟩⟩) hχFm
   change (evMap Fn u) h = χFm (qcomp h); rw [h1]
   change evMap Fn u h=evMap Fn u (Classical.choose (LinearMap.mem_range.1 ⟨h,rfl⟩))
   rw [← sub_eq_zero,← map_sub]; apply hvan
   rw [map_sub,Classical.choose_spec (LinearMap.mem_range.1 ⟨h,rfl⟩),sub_self]
  rw [← hu,huv,← AddMonoidHom.comp_apply,← qo]
  have hpq0: p.comp q=0:=lxt fun d=>hpq.apply_apply_eq_zero d
  rw [hpq0]; exact qi (P:=fun w=>balancedLTensor (lcm0 Z) (0: Fm →ₗ[R] A) w=0) (map_zero _)
   (fun _ _=>by rw [qg,LinearMap.zero_apply,qe])
   (fun x y hx hy=>by rw [map_add,hx,hy,add_zero]) v
 let fcomp: (B ⟶ Z) →ₗ[ℤ] (A ⟶ Z) :=
  { toFun := fun β => f ≫ β
    map_add':=fun _ _=>Preadditive.comp_add _ _ _ _ _ _
    map_smul':=fun _ _=>Preadditive.comp_zsmul _ _ _ }
 have hfsurj: Surjective fcomp:=fun α => hext α
 have hdual_inj: Injective (CharacterModule.dual fcomp) :=
  dual_injective_of_surjective fcomp hfsurj
 have hnat: (evMap B).comp (balancedLTensor (lcm0 Z) f.hom) =
  (CharacterModule.dual fcomp).toAddMonoidHom.comp (evMap A) :=
  qj fun _ _=>axt fun _=>rfl
 intro t1 t2 ht; apply hevA; apply hdual_inj
 exact (dcf hnat t1).symm.trans ((congrArg (evMap B) ht).trans (dcf hnat t2))
private noncomputable def vs {R : Type u} [Ring R] (E : LeftShortExact.{u} R) {A' : ModuleCat.{u} R}
  (u : E.A ⟶ A') :
 Σ' (B' : ModuleCat.{u} R) (f' : A' ⟶ B') (v : E.B ⟶ B'), Injective f' ∧ IsPushout u E.f f' v := by
 let K: Submodule R (A' × E.B):=range (LinearMap.prod u.hom (-E.f.hom))
 let B': ModuleCat.{u} R:=mco R ((A' × E.B) ⧸ K); let f': A' ⟶ B':=moh ((mkQ K).comp (lin R A' E.B))
 let v: E.B ⟶ B':=moh ((mkQ K).comp (lir R A' E.B))
 have hf'_inj: Injective f' := by
  intro a1 a2 ha; rw [← sub_eq_zero]
  have hmem: (a1 - a2, (0: E.B))∈K := by
   apply (sez K).1
   change f' (a1 - a2)=0; rw [map_sub,ha,sub_self]
  obtain ⟨a,ha'⟩:=hmem; have hfa: E.f a=0:=neg_eq_zero.1 (congrArg Prod.snd ha')
  have ha0: a=0:=E.injective_f (hfa.trans (map_zero E.f.hom).symm)
  have hfst: u a=a1 - a2:=congrArg Prod.fst ha'; rw [ha0,map_zero] at hfst; exact hfst.symm
 have hw: u≫f'=E.f≫v := by
  ext a
  change smk (u a, (0: E.B))=smk ((0: A'), E.f a)
  apply (Submodule.Quotient.eq K).2
  exact ⟨a,by simp⟩
 have hpo: IsPushout u E.f f' v:=IsPushout.of_isColimit' ⟨hw⟩ (PushoutCocone.IsColimit.mk hw
    (fun s=>moh (Submodule.liftQ K (s.inl.hom.coprod s.inr.hom) (by
      rintro _ ⟨a,rfl⟩; change s.inl.hom (u.hom a)+s.inr.hom (-E.f.hom a)=0
      rw [map_neg,← sub_eq_add_neg]
      exact sub_eq_zero.2 (congrArg (fun k: E.A ⟶ s.pt=>k.hom a) s.condition))))
    (fun s=>mhe <| lxt fun a' => by
     change s.inl.hom a'+s.inr.hom 0=s.inl.hom a'; rw [map_zero,add_zero])
    (fun s=>mhe <| lxt fun b => by
     change s.inl.hom 0+s.inr.hom b=s.inr.hom b; rw [map_zero,zero_add])
    (fun s m h₁ h₂=>mhe <| lxt fun q => by
     obtain ⟨⟨a',b⟩, rfl⟩:=mkQ_surjective K q
     have hq: mkQ K (a',b)=f'.hom a'+v.hom b := by
      rw [show ((a',b): A' × E.B)=(a',0)+(0,b) by simp,map_add]; rfl
     have h1': m.hom (f'.hom a')=s.inl.hom a':=congrArg (fun k: A' ⟶ s.pt=>k.hom a') h₁
     have h2': m.hom (v.hom b)=s.inr.hom b:=congrArg (fun k: E.B ⟶ s.pt=>k.hom b) h₂
     exact (congrArg m.hom hq).trans ((map_add m.hom _ _).trans (by rw [h1',h2']; rfl))))
 exact ⟨B',f',v,hf'_inj,hpo⟩
private lemma vu {R : Type u} [Ring R]
 (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : IsOmegaSOAClosed (rightOrth A9) := by
 refine ⟨fun E hE M _=>hE M,?_,?_,?_,?_⟩
 · intro E E' u v hE hpo M hM; rw [ve]; intro α'; obtain ⟨β,hβ⟩:=(ve M E).1 (hE M hM) (u ≫ α')
   exact ⟨hpo.desc α' β hβ.symm,hpo.inl_desc α' β hβ.symm⟩
 · intro ι _ E Etot eA eB hE hf M hM; rw [ve]; intro α; have hext: ∀ i, ∃ βi: (E i).B ⟶ rcm M,
    (E i).f ≫ βi=moh (lof R ι (fun j=>↥(E j).A) i)≫eA.hom ≫ α :=
    fun i=>(ve M (E i)).1 (hE i M hM) _
   let β0: mco R (⨁ i,↥(E i).B) ⟶ rcm M:=moh
    (toModule R ι ↥(rcm M) fun i=>(Classical.choose (hext i)).hom)
   refine ⟨eB.inv ≫ β0,(Iso.cancel_iso_hom_left eA _ _).1 <| mhe <| DirectSum.linearMap_ext R fun
     i=>lxt fun a => ?_⟩
   have hi:=hf i =≫ eB.inv ≫ β0; simp only [cas,Iso.hom_inv_id_assoc] at hi
   have hb: moh (lof R ι (fun j=>↥(E j).B) i) ≫ β0=Classical.choose (hext i) :=
    mhe <| lxt fun b=>by
      simp only [β0,ModuleCat.hom_comp,ModuleCat.hom_ofHom,LinearMap.comp_apply,toModule_lof]
   rw [hb,Classical.choose_spec (hext i)] at hi; exact congrArg (fun k=>k.hom a) hi
 · intro F step c hc Ew e0 ec hstep hf M hM; rw [ve]; intro α₀
   have hnext: ∀ (n: ℕ) (α: F.obj n ⟶ rcm M),
    ∃ α': F.obj (n+1) ⟶ rcm M,F.map (hml (nls n)) ≫ α' = α := by
    intro n α; obtain ⟨hmem,eA,eB,hsf⟩:=hstep n
    obtain ⟨β,hβ⟩:=(ve M (step n)).1 (hmem M hM) (eA.hom ≫ α)
    refine ⟨eB.inv ≫ β,(Iso.cancel_iso_hom_left eA _ _).1 ?_⟩
    rw [← cas,← hsf,cas,eB.hom_inv_id_assoc,hβ]
   let seq: ∀ n: ℕ,F.obj n ⟶ rcm M :=
    Nat.rec (e0.inv ≫ α₀) fun n α => Classical.choose (hnext n α)
   have hseq_le: ∀ {m n: ℕ} (h: m ≤ n),F.map (hml h)≫seq n=seq m := by
    intro m n h; induction h with
    | refl=>simp
    | @step k hmk ih =>
     rw [show hml (Nat.le_succ_of_le hmk)=hml hmk≫hml (nls k) from rfl,
      F.map_comp,cas,Classical.choose_spec (hnext k (seq k)),ih]
   let coc: Cocone F :=
    { pt := rcm M
      ι := { app := seq,naturality := fun _ _ f => by
              dsimp; rw [cci]; exact hseq_le (loh f) } }
   refine ⟨ec.hom≫hc.desc coc,?_⟩
   rw [← cas,hf,cas,hc.fac coc 0]; exact e0.hom_inv_id_assoc α₀
 · intro E₁ E₂ eA h hE₂ hf M hM; rw [ve]; intro α
   obtain ⟨γ,hγ⟩:=(ve M E₂).1 (hE₂ M hM) (eA.inv ≫ α)
   exact ⟨h ≫ γ,by rw [← cas,hf,cas,hγ,eA.hom_inv_id_assoc]⟩

private lemma so1 {R : Type u} [Ring R] {ℬ : Set (LeftShortExact.{u} R)}
 (hcl : IsOmegaSOAClosed (osc ℬ)) {sg : Type u} (Es : sg → LeftShortExact.{u} R)
 (hEs : ∀ s : sg, Es s ∈ osc ℬ) (X : ModuleCat.{u} R) :
 ∃ (B' : ModuleCat.{u} R) (f' : X ⟶ B') (hf' : Injective f'), qv f' hf' ∈ osc ℬ ∧
  ∀ (s: sg) (u: (Es s).A ⟶ X), ∃ w: (Es s).B ⟶ B', (Es s).f ≫ w=u ≫ f' := by
 classical
 let ι : Type u := Σ s: sg, ((Es s).A ⟶ X); let fam: ι→LeftShortExact.{u} R:=fun i=>Es i.1
 let dA: ModuleCat.{u} R:=mco R (⨁ i: ι,(fam i).A)
 let dB: ModuleCat.{u} R:=mco R (⨁ i: ι,(fam i).B)
 let df: dA ⟶ dB:=moh (toModule R ι dB fun i=>(lof R ι (fun j=>↥(fam j).B) i).comp (fam i).f.hom)
 have hdf: Injective df:=fun x y hxy=>dfe fun i=>(fam i).injective_f <| by
  have hc: ∀ z: ⨁ j: ι,(fam j).A,(df z) i=(fam i).f (z i):=fun z =>
   DirectSum.induction_on z (by simp [df])
    (fun j a=>by
     change (toModule R ι (⨁ t: ι,(fam t).B)
      (fun s=>(lof R ι (fun t=>↥(fam t).B) s).comp (fam s).f.hom)
      (lof R ι (fun t=>↥(fam t).A) j a)) i=_; rw [toModule_lof,LinearMap.comp_apply]
     by_cases hji: j=i
     · subst hji; change (lof R ι (fun t=>↥(fam j).B) j ((fam j).f a)) j =
        (fam j).f ((lof R ι (fun t=>↥(fam t).A) j a) j); rw [zl,zl]
     · change (lof R ι (fun t=>↥(fam t).B) j ((fam j).f a)) i =
        (fam i).f ((lof R ι (fun t=>↥(fam t).A) j a) i); rw [zk hji,zk hji,map_zero])
    fun p q hp hq=>by
     change (df.hom (p+q)) i=(fam i).f ((p+q) i)
     rw [map_add,DirectSum.add_apply,DirectSum.add_apply,map_add]; exact congrArg₂ (· + ·) hp hq
  have hi: (df x) i=(df y) i:=congrArg (fun g: ⨁ j: ι,(fam j).B=>g i) hxy; rwa [hc,hc] at hi
 let Et: LeftShortExact.{u} R:=qv df hdf
 have hEt: Et∈osc ℬ:=hcl.2.2.1 ι fam Et (irf _) (irf _) (fun i=>hEs i.1) fun i=>mhe <| lxt fun a =>
  zh (S:=R) (β:=fun j=>↥(fam j).A) (fun j=>(lof R ι (fun t=>↥(fam t).B) j).comp (fam j).f.hom) i a
 let ev: dA ⟶ X:=moh (toModule R ι X fun i=>i.2.hom)
 obtain ⟨B',f',v',hfi,hpo⟩:=vs Et ev
 refine ⟨B',f',hfi,hcl.2.1 Et (qv f' hfi) ev v' hEt hpo,fun s u => ?_⟩
 let i0: ι:=⟨s,u⟩; let inB: (Es s).B ⟶ dB:=moh (lof R ι (fun j=>↥(fam j).B) i0)
 let inA: (Es s).A ⟶ dA:=moh (lof R ι (fun j=>↥(fam j).A) i0)
 have h1: (Es s).f≫inB=inA≫Et.f:=mhe <| lxt fun a=>(zh (S:=R) (β:=fun j=>↥(fam j).A)
  (fun j=>(lof R ι (fun t=>↥(fam t).B) j).comp (fam j).f.hom) i0 a).symm
 have h2: inA≫ev=u:=mhe <| lxt fun a=>zh (S:=R) (β:=fun j=>↥(fam j).A) (fun j=>j.2.hom) i0 a
 exact ⟨inB≫v',((cas _ _ _).symm.trans (congrArg (· ≫ v') h1)).trans
  ((cas _ _ _).trans ((congrArg (inA ≫ ·) hpo.w.symm).trans
   ((cas _ _ _).symm.trans (congrArg (· ≫ f') h2))))⟩

/-- **Theorem B (Exact Universal Sequence-Side Galois Closure — Countable Quillen Small Object
Argument)**: over any unital associative ring `R` and for any class `ℬ` of short exact sequences of
left `R`-modules, `omegaSOAClosure ℬ` itself contains `ℬ ∪ {E | IsPureLeft E}`, is closed under
pushouts, small coproducts, countable `ℕ`-compositions, and left-cancellation, and satisfies
`omegaSOAClosure ℬ ⊆ rightOrth (leftOrth ℬ)`. Moreover, whenever `ℬ` is small and every `E ∈ ℬ`
has finitely presented left term `E.A` (with `E.B` and `E.C` completely arbitrary),
`rightOrth (leftOrth ℬ) = omegaSOAClosure ℬ`. -/
theorem galoisClosure_ses_omega_soa {R : Type u} [Ring R]
    (ℬ : Set (LeftShortExact.{u} R)) :
    (ℬ ⊆ omegaSOAClosure ℬ ∧
      IsOmegaSOAClosed (omegaSOAClosure ℬ) ∧
      omegaSOAClosure ℬ ⊆ rightOrth (leftOrth ℬ)) ∧
    (Small.{u} ℬ → (∀ E ∈ ℬ, Module.FinitePresentation R E.A) →
      rightOrth (leftOrth ℬ) = omegaSOAClosure ℬ) := by
 have hcl: IsOmegaSOAClosed (osc ℬ):=⟨fun E hE K1 hℳ => hℳ.2.1 hE,
   fun E E' u v hE hpo K1 hℳ => hℳ.2.2.1 E E' u v (hE K1 hℳ) hpo,
   fun ι _ E Etot eA eB hE hf K1 hℳ => hℳ.2.2.2.1 ι E Etot eA eB (fun i=>hE i K1 hℳ) hf,
   fun F step c hc Ew e0 ec hstep hf K1 hℳ =>
    hℳ.2.2.2.2.1 F step c hc Ew e0 ec (fun n=>⟨(hstep n).1 K1 hℳ,(hstep n).2⟩) hf,
   fun E₁ E₂ eA h hE₂ hf K1 hℳ => hℳ.2.2.2.2.2 E₁ E₂ eA h (hE₂ K1 hℳ) hf⟩
 have hsub: osc ℬ ⊆ rightOrth (leftOrth ℬ):=ssi ⟨qx ℬ,vu (leftOrth ℬ)⟩
 have hmem : ℬ ⊆ osc ℬ := fun E hE K1 hℳ => hℳ.1 hE
 refine ⟨⟨hmem,hcl,hsub⟩, fun hsm hfp=>ssa ?_ hsub⟩
 let: Small.{u} ℬ := hsm; let sg: Type u:=Shrink.{u} ℬ
 let eσ : sg ≃ ℬ := (equivShrink.{u} ℬ).symm; let Es: sg→LeftShortExact.{u} R:=fun s=>(eσ s).1
 have hEs_mem: ∀ s: sg, Es s∈osc ℬ := fun s=>hmem (eσ s).2
 let nextStep: ∀ X: ModuleCat.{u} R, Σ' (B': ModuleCat.{u} R) (f': X ⟶ B') (hf': Injective f'),
   qv f' hf'∈osc ℬ ∧ ∀ (s: sg) (u: (Es s).A ⟶ X), ∃ w: (Es s).B ⟶ B', (Es s).f≫w=u≫f':=fun X =>
  let h0:=so1 hcl Es hEs_mem X; let h1:=Classical.choose_spec h0
  let h2:=Classical.choose_spec h1; let h3:=Classical.choose_spec h2
  ⟨Classical.choose h0,Classical.choose h1,Classical.choose h2,h3.1,h3.2⟩
 intro E hE; let chainObj: ℕ→ModuleCat.{u} R:=Nat.rec E.A fun _ X=>(nextStep X).1
 let chainStep: ∀ n: ℕ, LeftShortExact.{u} R:=fun n =>
  qv (nextStep (chainObj n)).2.1 (nextStep (chainObj n)).2.2.1
 let chainMap: ∀ n: ℕ, chainObj n ⟶ chainObj (n+1):=fun n=>(nextStep (chainObj n)).2.1
 let chainMapLE: ∀ {m n: ℕ}, m ≤ n→(chainObj m ⟶ chainObj n):=fun {m n} =>
  Nat.rec (motive:=fun k=>m ≤ k→(chainObj m ⟶ chainObj k))
   (fun h=>eqToHom (congrArg chainObj (eq_zero_of_le_zero h)))
   (fun k ih h => if hmk: m ≤ k then ih hmk≫chainMap k
    else eqToHom (congrArg chainObj (by omega: m=k+1))) n
 have hle_refl: ∀ n: ℕ, chainMapLE (nlr n) = 𝟙 (chainObj n):=fun n => by
  cases n <;> simp [chainMapLE]
 have hle_succ: ∀ {m n: ℕ} (h: m ≤ n),
  chainMapLE (Nat.le_succ_of_le h)=chainMapLE h≫chainMap n:=fun h=>dif_pos h
 have hle_comp: ∀ {a b c: ℕ} (h₁: a ≤ b) (h₂: b ≤ c),
  chainMapLE (Nat.le_trans h₁ h₂)=chainMapLE h₁≫chainMapLE h₂ := by
  intro a b c h₁ h₂
  induction h₂ with
  | refl=>exact (cci _).symm.trans (congrArg (_ ≫ ·) (hle_refl b).symm)
  | @step k hbk ih =>
   exact (hle_succ (Nat.le_trans h₁ hbk)).trans (by rw [ih,hle_succ hbk,cas])
 have hle_inj: ∀ {m n: ℕ} (h: m ≤ n), Injective (chainMapLE h).hom := by
  intro m n h
  induction h with
  | refl =>
   have hr: chainMapLE (Nat.le.refl: m ≤ m) = 𝟙 (chainObj m):=hle_refl m
   rw [hr]; exact injective_id
  | @step k hmk ih =>
   have hs: chainMapLE (Nat.le.step hmk)=chainMapLE hmk≫chainMap k:=hle_succ hmk
   rw [hs,ModuleCat.hom_comp]; exact (chainStep k).injective_f.comp ih
 let F: ℕ ⥤ ModuleCat.{u} R :=
  { obj := chainObj
    map:=fun f=>chainMapLE (loh f)
    map_id:=fun n=>hle_refl n
    map_comp:=fun f g=>hle_comp (loh f) (loh g) }
 let F': ULift.{u} ℕ ⥤ ModuleCat.{u} R :=
  { obj := fun n => F.obj n.down
    map:=fun f=>F.map (hml f.down.down)
    map_id:=fun n=>F.map_id n.down
    map_comp:=fun f g=>F.map_comp (hml f.down.down) (hml g.down.down) }
 have: IsFilteredOrEmpty (ULift.{u} ℕ) :=
  { cocone_objs := fun a b =>
     ⟨⟨max a.down b.down⟩, ULift.up (PLift.up (Nat.le_max_left a.down b.down)),
      ULift.up (PLift.up (Nat.le_max_right a.down b.down)), trivial⟩
    cocone_maps:=fun {a b} _ _=>⟨b,𝟙 b,sbl _ _⟩ }
 have: IsFiltered (ULift.{u} ℕ) :=
  { toIsFilteredOrEmpty := inferInstance
    nonempty:=⟨⟨0⟩⟩ }
 let Xw: ModuleCat.{u} R:=fcl.{u, u} F'; let ιω : ∀ n: ℕ, F.obj n ⟶ Xw:=fun n=>fcm.{u, u} F' ⟨n⟩
 have hιω_nat: ∀ {m n: ℕ} (h: m ≤ n), F.map (hml h) ≫ ιω n = ιω m:=fun h => by
  ext x
  exact fmm F' (ULift.up (PLift.up h)) x
 have hιω_inj: ∀ n: ℕ, Injective (ιω n).hom := by
  intro n x y hxy; obtain ⟨⟨k⟩, u1, u2, hu⟩:=(zz F' _ _).1 hxy
  have hu': (chainMapLE u1.down.down).hom x=(chainMapLE u1.down.down).hom y := by
   have heq: u1=u2:=sbl _ _; subst heq; exact hu
  exact hle_inj u1.down.down hu'
 let cocF: Cocone F :=
  { pt := Xw
    ι := { app := ιω
           naturality:=fun _ _ f => by
            simp only [fco,Functor.const_obj_map,cci]
            exact hιω_nat (loh f) } }
 let hcocF: IsColimit cocF :=
  { desc := fun s =>
     fcd.{u, u} F'
      { pt := s.pt
        ι := { app := fun n => s.ι.app n.down
               naturality:=fun _ _ f=>s.ι.naturality (hml f.down.down) } }
    fac:=fun s n=>fid.{u, u} F' _ ⟨n⟩
    uniq:=fun s m hm =>
     (fci.{u,u} F').uniq
      { pt := s.pt
        ι := { app := fun n => s.ι.app n.down
               naturality:=fun _ _ f=>s.ι.naturality (hml f.down.down) } }
      m (fun n=>hm n.down) }
 let j: E.A ⟶ Xw := ιω 0; let Ej: LeftShortExact.{u} R:=qv j (hιω_inj 0)
 have hEj: Ej∈osc ℬ := hcl.2.2.2.1 F chainStep cocF hcocF Ej (irf _) (irf _)
   (fun n=>⟨(nextStep (chainObj n)).2.2.2.1, irf _, irf _, by
    simp only [Iso.refl_hom]; change chainMap n=chainMapLE (nls n)
    rw [hle_succ (nlr n),hle_refl,cic]⟩)
   (by simp [Ej,qv,cocF,j])
 have hXω_ext: ∀ s: sg, HEA (Es s).f Xw := by
  intro s u; have: MFP R (Es s).A:=hfp (Es s) (eσ s).2
  obtain ⟨⟨n⟩, un, hun⟩:=vc (ULift.{u} ℕ) F' (Es s).A u
  obtain ⟨w,hw⟩:=(nextStep (chainObj n)).2.2.2.2 s un; refine ⟨w ≫ ιω (n+1),?_⟩
  rw [← cas,hw,cas]
  have hstep_nat: (chainStep n).f ≫ ιω (n+1) = ιω n := by
   have h1:=hιω_nat (nls n)
   have h2: F.map (hml (nls n))=(chainStep n).f := by
    change chainMapLE (nls n)=chainMap n
    rw [hle_succ (nlr n),hle_refl,cic]
   rwa [h2] at h1
  exact (congrArg (un ≫ ·) hstep_nat).trans hun
 have hXω_char: lcm0 Xw∈leftOrth ℬ := by
  intro S hS; let s: sg:=eσ.symm ⟨S,hS⟩
  have hs: Es s=S:=congrArg sbv (eσ.apply_symm_apply ⟨S,hS⟩); rw [← hs,txi]
  let: MFP R (Es s).A:=hfp (Es s) (eσ s).2
  exact vr Xw (Es s).A (Es s).B (Es s).f (hXω_ext s)
 let et: Xw ⟶ rcm (lcm0 Xw):=leftDoubleCharEval Xw; have hη_pure:=vi Xw
 let Eη : LeftShortExact.{u} R:=qv et hη_pure.1
 have u4: Eη ∈ osc ℬ := hcl.1 fun M=>(txi M Eη).2 (hη_pure.2 M)
 let u3: LeftShortExact.{u} R:=qv (j≫et) (hη_pure.1.comp (hιω_inj 0))
 have u5: u3∈osc ℬ := by
  let Y:=rcm (lcm0 Xw); let twoObj: ℕ→ModuleCat.{u} R
   | 0=>E.A
   | 1=>Xw
   | _+2=>Y
  let twoStep: ℕ→LeftShortExact.{u} R
   | 0=>Ej
   | 1=>Eη
   | _+2=>qv (𝟙 Y) injective_id
  let twoMap: ∀ n: ℕ, twoObj n ⟶ twoObj (n+1)
   | 0=>j
   | 1=>et
   | _+2 => 𝟙 Y
  let twoMapLE: ∀ {m n: ℕ}, m ≤ n→(twoObj m ⟶ twoObj n):=fun {m n} h =>
   Nat.rec (motive:=fun t=>m ≤ t→(twoObj m ⟶ twoObj t))
    (fun hm=>eqToHom (congrArg twoObj (eq_zero_of_le_zero hm)))
    (fun k ih hm =>
     if hmk: m ≤ k then ih hmk≫twoMap k
     else eqToHom (congrArg twoObj (by omega: m=k+1))) n h
  have h2_eq: ∀ {m: ℕ} (h: m ≤ m), twoMapLE h = 𝟙 (twoObj m):=fun {m} _ => by
   cases m with
   | zero=>exact eqToHom_refl (twoObj 0) _
   | succ k =>
    have hne: ¬ (k+1 ≤ k) := by omega
    exact (dif_neg hne).trans (eqToHom_refl (twoObj (k+1)) _)
  have h2_refl: ∀ m: ℕ, twoMapLE (nlr m) = 𝟙 (twoObj m):=fun m=>h2_eq _
  have h2_succ: ∀ {m n: ℕ} (h: m ≤ n) (h': m ≤ n+1),
   twoMapLE h'=twoMapLE h≫twoMap n:=fun {m n} h _=>dif_pos h
  have h2_comp: ∀ {a b c: ℕ} (h₁: a ≤ b) (h₂: b ≤ c),
   twoMapLE (Nat.le_trans h₁ h₂)=twoMapLE h₁≫twoMapLE h₂ := by
   intro a b c h₁ h₂
   induction c with
   | zero =>
    cases (eq_zero_of_le_zero h₂); cases (eq_zero_of_le_zero h₁)
    rw [h2_eq,cci]
   | succ k ih =>
    rcases of_le_succ h₂ with hbk | rfl
    · exact (h2_succ (Nat.le_trans h₁ hbk) (Nat.le_trans h₁ h₂)).trans
       (by rw [ih hbk,cas,← h2_succ hbk h₂])
    · rw [h2_eq h₂,cci]
  let G: ℕ ⥤ ModuleCat.{u} R :=
   { obj := twoObj
     map:=fun f=>twoMapLE (loh f)
     map_id:=fun n=>h2_refl n
     map_comp:=fun f g=>h2_comp (loh f) (loh g) }
  let toY: ∀ n: ℕ, twoObj n ⟶ Y
   | 0=>j≫et
   | 1=>et
   | _+2 => 𝟙 Y
  have htoY: ∀ n: ℕ, twoMap n≫toY (n+1)=toY n
   | 0=>rfl
   | 1=>cci et
   | _+2=>cic (𝟙 Y)
  have htoY_le: ∀ {m n: ℕ} (h: m ≤ n), twoMapLE h≫toY n=toY m := by
   intro m n h
   induction n with
   | zero=>cases (eq_zero_of_le_zero h); rw [h2_eq,cic]
   | succ k ih =>
    rcases of_le_succ h with hmk | rfl
    · exact (congrArg (· ≫ toY (k+1)) (h2_succ hmk h)).trans (by rw [cas,htoY k,ih hmk])
    · rw [h2_eq h,cic]
  let cocG: Cocone G :=
   { pt := Y
     ι := { app := toY
            naturality:=fun _ _ f => by
             simp only [fco,Functor.const_obj_map,cci]
             exact htoY_le (loh f) } }
  let hcocG: IsColimit cocG :=
   { desc := fun s => s.ι.app 2
     fac:=fun s n => by
      match n with
      | 0 =>
       have h01: twoMapLE (by omega: 0 ≤ 1)=j :=
        (h2_succ (nlr 0) (by omega: 0 ≤ 1)).trans
         (by rw [h2_eq (nlr 0)]; exact cic j)
       have h02: G.map (hml (by omega: 0 ≤ 2))=(j≫et: G.obj 0 ⟶ G.obj 2) :=
        (h2_succ (by omega: 0 ≤ 1) (by omega: 0 ≤ 2)).trans (congrArg (· ≫ twoMap 1) h01)
       have hn:=(s.ι.naturality (hml (by omega: 0 ≤ 2))).trans (cci _)
       dsimp only [fco] at hn; rwa [h02] at hn
      | 1 =>
       have h12: G.map (hml (by omega: 1 ≤ 2))=(et: G.obj 1 ⟶ G.obj 2) :=
        (h2_succ (nlr 1) (by omega: 1 ≤ 2)).trans
         (by rw [h2_eq (nlr 1)]; exact cic et)
       have hn:=(s.ι.naturality (hml (by omega: 1 ≤ 2))).trans (cci _)
       dsimp only [fco] at hn; rwa [h12] at hn
      | k+2 =>
       have hind: ∀ t: ℕ, s.ι.app (t+2)=s.ι.app 2:=fun t => by
        induction t with
        | zero=>rfl
        | succ t ih =>
         have hmap: G.map (hml (nls (t+2)))=(𝟙 Y: G.obj (t+2) ⟶ G.obj (t+3)) :=
          (h2_succ (nlr (t+2)) (nls (t+2))).trans
           (by rw [h2_eq (nlr (t+2))]; exact cic (𝟙 Y))
         have hn:=(s.ι.naturality (hml (nls (t+2)))).trans (cci _)
         dsimp only [fco] at hn
         rw [hmap,cic] at hn; exact hn.trans ih
       exact (cic (s.ι.app 2)).trans (hind k).symm
     uniq:=fun s m hm=>(cic m).symm.trans (hm 2) }
  have hid_mem: qv (𝟙 Y) injective_id∈osc ℬ := hcl.1 fun M=>(txi M _).2 (by
    change Injective (balancedLTensor M LinearMap.id); rw [qn]; exact injective_id)
  exact hcl.2.2.2.1 G twoStep cocG hcocG u3 (irf _) (irf _) (fun n => match n with
    | 0=>⟨hEj, irf _, irf _, (cci _).trans <|
     ((h2_succ (nlr 0) (nls 0)).trans
      (by rw [h2_eq (nlr 0)]; exact cic _)).symm.trans
      (cic _).symm⟩
    | 1=>⟨u4, irf _, irf _, (cci _).trans <|
     ((h2_succ (nlr 1) (nls 1)).trans
      (by rw [h2_eq (nlr 1)]; exact cic _)).symm.trans
      (cic _).symm⟩
    | t+2=>⟨hid_mem, irf _, irf _, (cci _).trans <|
     ((h2_succ (nlr (t+2)) (nls (t+2))).trans
      (by rw [h2_eq (nlr (t+2))]; exact cic _)).symm.trans
      (cic _).symm⟩) rfl
 obtain ⟨h,hh⟩:=(ve (lcm0 Xw) E).1 (hE _ hXω_char) (j≫et)
 exact hcl.2.2.2.2 E u3 (irf _) h u5 (by simpa [u3,qv] using hh)

/-! ## Section 3: Disproof of the Conjecture, Pure Extensions, and Non-Definability -/

/-- Equip any abelian group `A` with the augmentation right module structure over `DualNumber ℤ`
in which `a + b ε` acts via multiplication by the integer `a` (so `ε` acts as `0`). -/
def dualIntAugMod (A : Type) [AddCommGroup A] : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  letI : Module (DualNumber ℤ)ᵐᵒᵖ A := Module.compHom A
    { toFun := fun r => (MulOpposite.unop r).fst, map_one' := rfl
      map_mul' := fun a b => mul_comm (MulOpposite.unop b).fst (MulOpposite.unop a).fst
      map_zero' := rfl, map_add' := fun _ _ => rfl }
  ModuleCat.of (DualNumber ℤ)ᵐᵒᵖ A

/-- Product `∏_{p prime} ℤ_p` of all `p`-adic integer rings, viewed as a right module over
`DualNumber ℤ` with trivial `ε`-action. -/
noncomputable def padicProdDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod (∀ p : {p : ℕ // Nat.Prime p},
    @PadicInt p.1 ⟨p.2⟩)

/-- Countable family `{ℤ_p : p prime}` of individual `p`-adic integer rings as right modules over
`DualNumber ℤ` with trivial `ε`-action. -/
def padicFamilyDualClass : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) :=
  Set.range fun p : {p : ℕ // Nat.Prime p} =>
    dualIntAugMod (@PadicInt p.1 ⟨p.2⟩)

/-- Cyclic one-relator finitely presented augmentation right module `ℤ ≅ R/(ε)` over
`DualNumber ℤ`. -/
def cyclicAugDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod ℤ

/-- Countable family `{ℤ/pℤ : p prime}` of prime-order cyclic augmentation right modules over
`DualNumber ℤ`. -/
def primeFieldDualClass : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) :=
  Set.range fun p : {p : ℕ // Nat.Prime p} => dualIntAugMod (ZMod p.1)

/-- Product `∏_{p prime} ℤ/pℤ` of prime-order cyclic augmentation right modules over
`DualNumber ℤ`. -/
def primeFieldProdDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod (∀ p : {p : ℕ // Nat.Prime p}, ZMod p.1)

/-- The `2`-Pruefer group `ℤ(2^∞) = {x ∈ ℚ/ℤ | ∃ k, 2^k • x = 0}` as an augmentation right module
over `DualNumber ℤ`. -/
def pruferTwoSubgroup : AddSubgroup (AddCircle (1 : ℚ)) where
  carrier := {x | ∃ k : ℕ, (2 ^ k : ℕ) • x = 0}
  zero_mem' := ⟨0, smul_zero _⟩
  add_mem' := fun {a b} ⟨k₁, h₁⟩ ⟨k₂, h₂⟩ => ⟨k₁ + k₂,
    (pow_add 2 k₁ k₂).symm ▸ (smul_add (2 ^ k₁ * 2 ^ k₂) a b).trans
      ((congrArg₂ (· + ·) ((mul_comm (2 ^ k₁) (2 ^ k₂) ▸ mul_smul (2 ^ k₂) (2 ^ k₁) a).trans
        (h₁.symm ▸ smul_zero (2 ^ k₂)))
        ((mul_smul (2 ^ k₁) (2 ^ k₂) b).trans (h₂.symm ▸ smul_zero (2 ^ k₁)))).trans
        (add_zero 0))⟩
  neg_mem' := fun ⟨k, hk⟩ => ⟨k, (smul_neg (2 ^ k) _).trans (hk.symm ▸ neg_zero)⟩

/-- Pruefer `2`-group `ℤ(2^∞) ≤ ℚ/ℤ` viewed as an augmentation right module over
`DualNumber ℤ`. -/
def pruferTwoDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod pruferTwoSubgroup
open Mathoverflow424900 renaming dualIntAugMod -> dam, padicFamilyDualClass -> pfd,
  cyclicAugDualMod -> cad, primeFieldDualClass -> pfc, pruferTwoDualMod -> ptd
private def vv : (DualNumber ℤ)ᵐᵒᵖ := op (eps : DualNumber ℤ)
private lemma vw {A : Type} [AddCommGroup A] (x : dam A) :
 vv • x = 0 := by
 exact zero_smul ℤ (x: A)
private def vx {A B : Type} [AddCommGroup A] [AddCommGroup B] (f : A →+ B) :
 dam A ⟶ dam B :=
 letI: Module (DualNumber ℤ)ᵐᵒᵖ A:=(dam A).isModule
 letI: Module (DualNumber ℤ)ᵐᵒᵖ B:=(dam B).isModule
 moh
  { toFun := f, map_add' := f.map_add
    map_smul':=fun r a=>map_zsmul f (unop r).fst a }
private lemma vy {S : Type u} [CommRing S]
 {A B C : Type u} [AddCommGroup A] [Module S A] [AddCommGroup B] [Module S B]
 [AddCommGroup C] [Module S C] [Flat S C]
 {f : A →ₗ[S] B} {g : B →ₗ[S] C}
 (hf : Injective f) (hfg : Exact f g) (hg : Surjective g)
 (W : Type u) [AddCommGroup W] [Module S W] :
 Injective (rTensor W f) := by
 let F:=W →₀ S; let π : F →ₗ[S] W:=linearCombination S id
 have hπ : Surjective π := fun w =>
  ⟨fsg w 1,(linearCombination_single (R:=S) (v:=id) (1: S) w).trans (one_smul S w)⟩
 let ι : ker π →ₗ[S] F:=(ker π).subtype
 have hKex: Exact ι π := fun x=>⟨fun hx=>⟨⟨x,hx⟩, rfl⟩, fun ⟨k,hk⟩=>hk ▸ k.2⟩
 refine (injective_iff_map_eq_zero _).2 fun z hz => ?_
 obtain ⟨u,rfl⟩:=lTensor_surjective A hπ z
 obtain ⟨v,hv⟩:=(lTensor_exact (R:=S) (M:=↥(ker π)) (N:=F) (P:=W)
  B hKex hπ (rTensor F f u)).1 (by
  change ((lTensor B π).comp (rTensor F f)) u=0; rwa [show (lTensor B π).comp (rTensor F f) =
   (rTensor W f).comp (lTensor A π) from TensorProduct.ext' fun _ _=>rfl])
 have hgv: rTensor (ker π) g v=0:=Module.Flat.lTensor_preserves_injective_linearMap (M:=C) ι (ker
   π).injective_subtype (by
    rw [map_zero]; change ((lTensor C ι).comp (rTensor _ g)) v=0
    rw [show (lTensor C ι).comp (rTensor _ g)=(rTensor F g).comp (lTensor B ι) from
      TensorProduct.ext' fun _ _=>rfl,LinearMap.comp_apply,hv,
     ← LinearMap.comp_apply,← LinearMap.rTensor_comp,
     show g.comp f=0 from lxt hfg.apply_apply_eq_zero,
     LinearMap.rTensor_zero,LinearMap.zero_apply])
 obtain ⟨w,hw⟩:=(rTensor_exact (ker π) hfg hg v).1 hgv
 have huw: u=lTensor A ι w:=Module.Flat.rTensor_preserves_injective_linearMap (M:=F) f hf (by
   rw [← hv,← hw]
   exact dcf (TensorProduct.ext' fun _ _=>rfl: (lTensor B ι).comp (rTensor (ker π) f) =
     (rTensor F f).comp (lTensor A ι)) w)
 rw [huw, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp,
  show π.comp ι = 0 from lxt fun k=>k.2,LinearMap.lTensor_zero,LinearMap.zero_apply]
private lemma vz (r : DualNumber ℤ) : r = (r.fst : DualNumber ℤ) + (r.snd : DualNumber ℤ) * eps :=
 txe (by change r.fst=r.fst+r.snd*0; rw [mul_zero,add_zero]) (by change r.snd=0+(r.snd*1+0*0); ring)
private lemma ka {A B C : Type} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
 (f : A →+ B) (g : B →+ C)
 (hf : Injective f) (hfg : Exact f g) (hg : Surjective g)
 (htf : ∀ (n : ℤ) (c : C), n ≠ 0 → n • c = 0 → c = 0) :
 IPR
  ({ A := dam A, B := dam B, C := dam C
     f:=vx f, g:=vx g
     injective_f:=hf, exact_fg:=hfg, surjective_g:=hg } :
   RightShortExact.{0} (DualNumber ℤ)) := by
 have: Flat ℤ C:=(Module.Flat.flat_iff_torsion_eq_bot_of_isBezout (R := ℤ) (M:=C)).2 <|
   eq_bot_iff.2 fun c ⟨⟨n,hn⟩, hnc⟩=>htf n c (mem_nonZeroDivisors_iff_ne_zero.1 hn) hnc
 intro N; let epsN: AddSubgroup N:=AddSubgroup.closure (Set.range fun y: N=>(eps: DualNumber ℤ)•y)
 let qN: N →+ N ⧸ epsN:=agk epsN
 let eqv: ∀ (X: Type) [AddCommGroup X],BT (DualNumber ℤ) (dam X) N ≃+ TensorProduct ℤ X (N ⧸
   epsN):=fun X _ =>
   let toZ: BT (DualNumber ℤ) (dam X) N →+ TensorProduct ℤ X (N ⧸ epsN):=qk (M:=dam X) (N:=N) (amk
     (fun x: X=>amk (fun n=>tmul ℤ x (qN n)) fun _ _=>by rw [map_add,tmul_add])
     fun x1 x₂=>axt fun n=>add_tmul x1 x₂ (qN n))
     fun r x n=>by
      have hq: qN (r•n)=r.fst•qN n := by
       conv_lhs=>rw [vz r,add_smul,map_add,mul_comm,mul_smul]
       have he0: qN ((eps: DualNumber ℤ)•((r.snd: DualNumber ℤ)•n))=0:=
         (eq_zero_iff _).2 (sbc ⟨_,rfl⟩)
       rw [he0,add_zero]; change qN ((r.fst: DualNumber ℤ)•n)=r.fst•qN n
       rw [Int.cast_smul_eq_zsmul (DualNumber ℤ) r.fst n]; exact map_zsmul qN r.fst n
      change tmul ℤ (r.fst•x) (qN n)=tmul ℤ x (qN (r•n)); rw [hq,TensorProduct.smul_tmul]
   let frZ: TensorProduct ℤ X (N ⧸ epsN) →+ BT (DualNumber ℤ) (dam X) N:=
      liftAddHom (amk (fun x: X=>agl epsN
      (amk (balancedTmul (DualNumber ℤ) (M:=dam X) x) (qc (M:=dam X) x))
      ((AddSubgroup.closure_le _).2 fun _ ⟨y,hy⟩ => by
       subst hy; exact (qa (M:=dam X) eps x y).symm.trans
        (by exact (congrArg (fun v=>balancedTmul (DualNumber ℤ) (M:=
             dam X) v y) (zero_smul ℤ x)).trans
             (qd y))))
     fun x1 x₂=>axt fun q=>by obtain ⟨n,rfl⟩:=ags q; exact qb (M:=dam X) x1 x₂ n)
     fun k x q=>by
      obtain ⟨n,rfl⟩:=ags q; exact (qa (M:=dam X) (k: DualNumber ℤ) x n).trans
       (congrArg (fun v=>balancedTmul (DualNumber ℤ) (M:=
         dam X) x v) (Int.cast_smul_eq_zsmul (DualNumber ℤ) k n))
   { toFun := toZ, invFun := frZ, map_add' := toZ.map_add'
     left_inv:=fun z=>dcf (qj fun _ _=>rfl: frZ.comp toZ=AddMonoidHom.id _) z
     right_inv:=fun t=>TensorProduct.induction_on t (by rw [map_zero,map_zero])
      (fun _ q=>by obtain ⟨_,rfl⟩:=ags q; rfl)
      fun _ _ h₁ h₂ => by rw [map_add,map_add,h₁,h₂] }
 have hcomm: (eqv B).toAddMonoidHom.comp (balancedRTensor (vx f).hom N) =
  (rTensor (N ⧸ epsN) f.toIntLinearMap).toAddMonoidHom.comp (eqv A).toAddMonoidHom :=
  qj fun _ _=>rfl
 intro z₁ z2 hz; apply (eqv A).injective
 refine vy (f:=f.toIntLinearMap) (g:=g.toIntLinearMap) hf hfg hg (N ⧸ epsN) ?_
 exact (dcf hcomm z₁).symm.trans (by dsimp; rw [hz]; exact congrArg (· z2) hcomm)
private lemma kb {p q : ℕ} [Fact p.Prime] (hq : q.Prime) (hne : q ≠ p) :
 IsUnit ((q : ℤ) : ℤ_[p]) := by
 have hu: IsUnit (q: ℤ_[p]) := by
  rw [PadicInt.isUnit_iff]; by_contra h
  have hlt: ‖(q: ℤ_[p])‖<1:=lt_of_le_of_ne (PadicInt.norm_le_one _) h
  have hdvd: p∣q := by
   have hd: (p: ℤ)∣(q: ℤ) := by rw [← PadicInt.norm_int_lt_one_iff_dvd]; simpa using hlt
   exact Int.ofNat_dvd.1 hd
  rcases hq.eq_one_or_self_of_dvd p hdvd with hp1 | hpq
  · exact (Fact.out: p.Prime).ne_one hp1
  · exact hne hpq.symm
 simpa using hu
private noncomputable def kc :
 ℤ →+ ∀ p : {p : ℕ // NPr p}, @PadicInt p.1 ⟨p.2⟩ where
 toFun m p:=@Int.cast (@PadicInt p.1 ⟨p.2⟩) _ m
 map_zero':=funext fun p => by have: Fact p.1.Prime:=⟨p.2⟩; exact cast_zero
 map_add' a b:=funext fun p => by have: Fact p.1.Prime:=⟨p.2⟩; exact cast_add a b
private lemma ke : Injective kc := fun _ _ h => by
 have : Fact (NPr 2) := ⟨np2⟩
 exact Int.cast_injective (α := ℤ_[2]) (congrFun h ⟨2, np2⟩)
private lemma kf :
 IPR (qv (vx kc) ke) := by
 let P := ∀ p : {p: ℕ // NPr p}, @PadicInt p.1 ⟨p.2⟩; have hinj: Injective kc:=ke
 let H: AddSubgroup P:=kc.range
 have htf: ∀ (n: ℤ) (c: P ⧸ H), n ≠ 0→n•c=0→c=0 := by
  intro n c hn hnc; obtain ⟨x,rfl⟩:=ags c; obtain ⟨m,hm⟩:=(eq_zero_iff (n•x)).1 hnc
  have hprime_dvd: ∀ (a b: ℕ),0<a →
   (∀ p k,NPr p→p ^ k∣a→p ^ k∣b)→a∣b:=fun a b ha=>by
   induction a using Nat.strongRecOn generalizing b with
   | ind a ih =>
    intro hall; by_cases ha1: a=1
    · rw [ha1]; exact one_dvd b
    obtain ⟨p,hp,hpa⟩:=Nat.exists_prime_and_dvd ha1
    have hbdd: ∃ k,¬ p ^ (k+1)∣a:=⟨a,fun h =>
     Nat.not_le_of_gt (Nat.lt_pow_self hp.one_lt)
      (Nat.le_of_dvd ha (dvd_trans (Nat.pow_dvd_pow p (nls a)) h))⟩
    classical
    let k:=Nat.find hbdd; have hns: ¬ p ^ (k+1)∣a:=find_spec hbdd
    have hk_pos: 0<k:=Nat.pos_of_ne_zero fun h0 =>
     hns (by rw [h0,zero_add,pow_one]; exact hpa)
    have hka: p ^ k∣a := by
     obtain ⟨j,hj⟩:=Nat.exists_eq_succ_of_ne_zero hk_pos.ne'
     have hm:=Classical.not_not.1 (find_min hbdd (by omega: j<k)); rwa [hj]
    obtain ⟨c,hac⟩:=hka; have hc_pos: 0<c:=Nat.pos_of_ne_zero fun h0=>by simp [hac,h0] at ha
    have hpc: ¬ p∣c:=fun h=>hns (hac ▸ by rw [pow_succ]; exact Nat.mul_dvd_mul_left _ h)
    have hlt: c<a:=hac ▸ (Nat.lt_mul_iff_one_lt_left hc_pos).2
     (one_lt_pow hk_pos.ne' hp.one_lt)
    rw [hac]; exact (hp.coprime_iff_not_dvd.2 hpc |>.pow_left k).mul_dvd_of_dvd_of_dvd
     (hall p k hp (hac ▸ dvd_mul_right _ _))
     (ih c hlt b hc_pos fun q j hq hqc=>hall q j hq (hac ▸ dvd_mul_of_dvd_right hqc _))
  have hdvd_nat: n.natAbs∣m.natAbs := by
   refine hprime_dvd n.natAbs m.natAbs (Int.natAbs_pos.2 hn) fun p k hp hk => ?_
   let: Fact p.Prime:=⟨hp⟩
   have hcoord: (n: ℤ_[p])*x ⟨p,hp⟩=(m: ℤ_[p]) := by
    have h0: n•x ⟨p,hp⟩=(m: ℤ_[p]):=congrArg (fun g: P=>g ⟨p,hp⟩) hm.symm; rwa [zsmul_eq_mul] at h0
   have hpd: (p: ℤ_[p]) ^ k∣(m: ℤ_[p]) := by
    have hpn: ((p ^ k: ℕ): ℤ)∣n:=Int.ofNat_dvd_left.2 hk; obtain ⟨t,ht⟩:=hpn
    refine ⟨(t: ℤ_[p])*x ⟨p,hp⟩,?_⟩; rw [← hcoord,ht]; push_cast; ring
   have hpm: (p ^ k: ℤ)∣m:=(PadicInt.pow_p_dvd_int_iff k m).1 hpd
   exact Int.ofNat_dvd.1 (by simpa using Int.dvd_natAbs.2 hpm)
  have hdvd: n∣m:=Int.natAbs_dvd_natAbs.1 hdvd_nat; obtain ⟨q,rfl⟩:=hdvd; apply (eq_zero_iff x).2
  refine ⟨q,funext fun p => ?_⟩
  have: Fact p.1.Prime:=⟨p.2⟩
  have hcoord: (n: ℤ_[p.1])*x p=(n: ℤ_[p.1])*(q: ℤ_[p.1]) := by
   have h1: n•x p=((n*q: ℤ): ℤ_[p.1]):=congrArg (fun g: P=>g p) hm.symm
   rwa [zsmul_eq_mul,cast_mul] at h1
  have hnZ: (n: ℤ_[p.1])≠0:=fun h0 =>
   hn ((@PadicInt.intCast_eq p.1 ⟨p.2⟩ n 0).1 (by simpa using h0))
  exact (mul_left_cancel₀ hnZ hcoord).symm
 have hpure:=ka kc (agk H) hinj (fun b=>⟨fun hb=>(eq_zero_iff b).1 hb,
   fun ⟨a,ha⟩=>ha ▸ (eq_zero_iff _).2 ⟨a,rfl⟩⟩)
  ags htf
 exact hpure
private lemma kg (ph : (∀ p : {p : ℕ // NPr p}, @PadicInt p.1 ⟨p.2⟩) →+ ℤ) : ph = 0 := by
 classical
 ext x
 let p2 : {p: ℕ // NPr p} := ⟨2,np2⟩
 let x2: ∀ p : {p: ℕ // NPr p}, @PadicInt p.1 ⟨p.2⟩:=fun p => if h: p=p2 then h ▸ x p2 else 0
 let xrest: ∀ p : {p: ℕ // NPr p}, @PadicInt p.1 ⟨p.2⟩:=fun p => if p=p2 then 0 else x p
 have hx: x=x2+xrest := by
  ext p
  by_cases h: p=p2
  · subst h; simp [x2,xrest]
  · simp [x2,xrest,h]
 have hint_zero_of_pow_dvd: ∀ (q: ℕ) (z: ℤ), 1 < q →
  (∀ k: ℕ,((q: ℤ) ^ k)∣z)→z=0 := by
  intro q z hq hdvd; by_contra hz; have hlt: z.natAbs<q ^ z.natAbs:=Nat.lt_pow_self hq
  have hd: q ^ z.natAbs∣z.natAbs :=
   Int.ofNat_dvd.1 (by simpa using Int.dvd_natAbs.2 (hdvd z.natAbs))
  exact Nat.not_le_of_gt hlt (Nat.le_of_dvd (Int.natAbs_pos.2 hz) hd)
 have h1: ph x2=0 := by
  refine hint_zero_of_pow_dvd 3 (ph x2) (by omega) fun k => ?_
  have: Fact (NPr 2):=⟨np2⟩
  have hu: IsUnit ((3: ℤ) ^ k: ℤ_[2]):=(kb (p:=2) Nat.prime_three (by omega)).pow k
  obtain ⟨u,hu_eq⟩:=hu; let y: ∀ p : {p: ℕ // NPr p},@PadicInt p.1 ⟨p.2⟩ :=
   fun p=>if h: p=p2 then h ▸ ((↑u⁻¹: ℤ_[2])*x p2) else 0
  have hy: ((3: ℤ) ^ k)•y=x2 := by
   ext p
   by_cases h: p=p2
   · subst h; simp only [Pi.smul_apply,y,x2,dite_true,zsmul_eq_mul]; push_cast
     have hu': ((3: ℤ_[2]) ^ k)=(u: ℤ_[2]) := by simpa using hu_eq.symm
     rw [hu',← mul_assoc,umi,one_mul]
   · simp [y,x2,h]
  exact ⟨ph y,(congrArg ph hy.symm).trans (by rw [map_zsmul]; rfl)⟩
 have h2: ph xrest=0 := by
  refine hint_zero_of_pow_dvd 2 (ph xrest) (by omega) fun k => ?_
  have hinv: ∀ p : {p: ℕ // NPr p},p ≠ p2 →
   ∃ w: @PadicInt p.1 ⟨p.2⟩,((2: ℤ) ^ k)•w=x p := by
   intro p hp; have: Fact p.1.Prime:=⟨p.2⟩; have hne: 2≠p.1:=fun h=>hp (sxt h.symm)
   obtain ⟨u,hu_eq⟩:=(kb (p:=p.1) np2 hne).pow k; refine ⟨(↑u⁻¹: ℤ_[p.1])*x p,?_⟩
   rw [zsmul_eq_mul]; have hu': (((2: ℤ) ^ k: ℤ): ℤ_[p.1])=(u: ℤ_[p.1]) := by simpa using hu_eq.symm
   rw [hu',← mul_assoc,umi,one_mul]
  let y: ∀ p : {p: ℕ // NPr p},@PadicInt p.1 ⟨p.2⟩ :=
   fun p=>if h: p=p2 then 0 else Classical.choose (hinv p h)
  have hy: ((2: ℤ) ^ k)•y=xrest := by
   ext p
   by_cases h: p=p2
   · simp [y,xrest,h]
   · simp only [Pi.smul_apply,y,xrest,h,dite_false]; exact Classical.choose_spec (hinv p h)
  exact ⟨ph y,(congrArg ph hy.symm).trans (by rw [map_zsmul]; rfl)⟩
 change ph x=0; rw [hx,map_add,h1,h2,add_zero]

/-- **Theorem C1 (Singleton Disproof over `ℤ[ε]/(ε²)`)**: for the singleton class
`𝒜₁ = {padicProdDualMod}` over `R = DualNumber ℤ`, the cyclic one-relator finitely presented module
`cyclicAugDualMod ≅ R/(ε)` belongs to `pureClosure 𝒜₁` and hence to `leftOrth (rightOrth 𝒜₁)`, yet
does not belong to `colimitClosure 𝒜₁`. Thus `colimitClosure 𝒜₁ ⊂ pureClosure 𝒜₁` and
`leftOrth (rightOrth 𝒜₁) ≠ colimitClosure 𝒜₁`. -/
theorem dualInt_singleton_disproof :
    let 𝒜₁ : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) := {padicProdDualMod}
    Module.FinitePresentation (DualNumber ℤ)ᵐᵒᵖ cyclicAugDualMod ∧
      cyclicAugDualMod ∈ pureClosure 𝒜₁ ∧
      cyclicAugDualMod ∈ leftOrth (rightOrth 𝒜₁) ∧
      cyclicAugDualMod ∉ colimitClosure 𝒜₁ ∧
      colimitClosure 𝒜₁ ⊂ pureClosure 𝒜₁ ∧
      leftOrth (rightOrth 𝒜₁) ≠ colimitClosure 𝒜₁ := by
 intro 𝒜₁
 have hfp: MFP (DualNumber ℤ)ᵐᵒᵖ cyclicAugDualMod := by
  let: Module (DualNumber ℤ)ᵐᵒᵖ ℤ := cyclicAugDualMod.isModule
  let π : (DualNumber ℤ)ᵐᵒᵖ →ₗ[(DualNumber ℤ)ᵐᵒᵖ] ℤ :=
   { toFun := fun r => (unop r).fst
     map_add':=fun _ _=>rfl
     map_smul':=fun r s => by
      exact mul_comm (unop s).fst (unop r).fst }
  have hsurj: Function.Surjective π := fun n =>
   ⟨op (n: DualNumber ℤ),by change ((n: DualNumber ℤ)).fst=n; simp⟩
  have hker: (ker π).FG := by
   refine ⟨{vv},Submodule.ext fun r => ?_⟩
   rw [coe_singleton,Submodule.mem_span_singleton,mem_ker]
   exact ⟨fun ⟨s,hs⟩ => by rw [← hs]; exact zero_mul (unop s).fst,
    fun hr=>⟨op (((unop r).snd: ℤ): DualNumber ℤ), unj (txe
      (by change 0*(unop r).snd=(unop r).fst
          rw [zero_mul]; exact hr.symm)
      (by change (0: ℤ)*0+(1: ℤ)*(unop r).snd=(unop r).snd
          ring))⟩⟩
  exact Module.finitePresentation_of_surjective π hsurj hker
 have hpure_mem: cad∈pureClosure 𝒜₁ := by
  intro K0 h𝒞; exact h𝒞.2.2.2.1 (qv (vx kc) ke) kf (h𝒞.1 rfl)
 have htier:=(galoisClosure_mod_purity_closures 𝒜₁).2.2.2
 have hgal_mem: cad∈leftOrth (rightOrth 𝒜₁):=htier.2.2.2 (htier.2.2.1 hpure_mem)
 have hnot_col: cad ∉ colimitClosure 𝒜₁ := by
  let 𝒦 : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) := {X | ∀ (ph: X ⟶ cad) (x: X), vv•x=0→ph x=0}
  have hM𝒦 : padicProdDualMod ∈ 𝒦 := by
   intro ph x _; have h0:=kg ph.hom.toAddMonoidHom; exact congrArg (fun f=>f x) h0
  have hR𝒦 : rrm (DualNumber ℤ) ∈ 𝒦 := by
   intro ph x hx
   have hxfst: x.fst=0 := by
    have h2: (x*eps).snd=0:=congrArg tsn hx; change x.fst*1+x.snd*0=0 at h2; simpa using h2
   have hxeq: (x: rrm (DualNumber ℤ))=vv•((x.snd: DualNumber ℤ): rrm (DualNumber ℤ)) :=
    txe (by change x.fst=x.snd*0; rw [mul_zero]; exact hxfst)
     (by change x.snd=x.snd*1+0*0; ring)
   exact (congrArg ph.hom hxeq).trans ((ph.hom.map_smul vv _).trans (vw _))
  have hiso: ∀ ⦃M N: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ⦄,
   M ∈ 𝒦 → Nonempty (M ≅ N)→N ∈ 𝒦 := by
   intro M N hM ⟨e⟩ ph x hx; have h1: vv•e.inv x=0 := by rw [← map_smul,hx,map_zero]
   simpa using hM (e.hom≫ph) (e.inv x) h1
  have h𝒦cl: ICS 𝒦 := by
   refine ⟨hiso, ?_, ?_, ?_, ⟨rrm _,hR𝒦,ze _⟩⟩
   · intro ι F hF c ⟨hc⟩
     classical
     refine hiso ?_ ⟨cpu (zj F) hc⟩; intro ph x hx; let x' : ⨁ j, ↥(F j):=x
     have hdecomp:=zm (DualNumber ℤ)ᵐᵒᵖ x'
     refine (congrArg ph.hom hdecomp).trans ((map_sum ph.hom _ _).trans ?_); refine fsz fun i _=>?_
     have hxi: vv•x' i=0:=(dsm vv x' i).symm.trans
       ((congrArg (fun g : ⨁ j, ↥(F j)=>g i) hx).trans (DirectSum.zero_apply i))
     exact hF i (moh (lof _ ι (fun j=>↥(F j)) i)≫ph) (x' i) hxi
   · intro J _ _ F hF c ⟨hc⟩; refine hiso ?_ ⟨cpu (fci.{0,0} F) hc⟩; intro ph x hx
     obtain ⟨j,xj,rfl⟩:=fms F x; have h0: fmk F ⟨j,vv•xj⟩ =
      fmk F ⟨j,0⟩ := by
      exact (fcs F vv ⟨j,xj⟩).symm.trans (hx.trans (fcz F j))
     obtain ⟨k,u,_,hu⟩:=(zz F _ _).1 h0; rw [map_zero,map_smul] at hu; rw [← fmm F u xj]
     exact hF k (fcm.{0,0} F k≫ph) (F.map u xj) hu
   · intro M N i r hir hM ph x hx; have h1: vv•i x=0 := by rw [← map_smul,hx,map_zero]
     have h2:=hM (r≫ph) (i x) h1; have hri: r (i x)=x:=congrArg (fun k: N ⟶ N=>k.hom x) hir
     exact hri ▸ h2
  intro hV; have hV𝒦 : cad ∈ 𝒦 := hV 𝒦 ⟨s1s.2 hM𝒦,h𝒦cl⟩
  have h10: (1: ℤ)=0:=hV𝒦 (𝟙 cad) ((1: ℤ): cad) (vw ((1: ℤ): cad)); exact one_ne_zero h10
 have hssub: colimitClosure 𝒜₁ ⊂ pureClosure 𝒜₁:=Set.ssubset_iff_subset_ne.2
   ⟨htier.2.1,fun heq=>hnot_col (heq.symm ▸ hpure_mem)⟩
 have hne: leftOrth (rightOrth 𝒜₁) ≠ colimitClosure 𝒜₁:=fun heq=>hnot_col (heq ▸ hgal_mem)
 exact ⟨hfp,hpure_mem,hgal_mem,hnot_col,hssub,hne⟩

/-- **Main Disproof (MathOverflow 424900)**: it is false that for every ring `R` with unit and
every class `𝒜` of right `R`-modules, the tensor-exactness Galois closure `leftOrth (rightOrth 𝒜)`
equals the colimit closure `colimitClosure 𝒜`. -/
theorem mathoverflow_424900 :
    ¬ ∀ (R : Type) [Ring R] (𝒜 : Set (ModuleCat.{0} Rᵐᵒᵖ)),
      leftOrth (rightOrth 𝒜) = colimitClosure 𝒜 := by
 intro hall; exact dualInt_singleton_disproof.2.2.2.2.2 (hall (DualNumber ℤ) {padicProdDualMod})

/-! ### Theorem C2: Strict failure of even pure-submodule + pure-quotient augmentation -/

private lemma kh (Q : Type) [AddCommGroup Q] (htf : ∀ (n : ℕ) (x : Q), 0 < n → n • x = 0 → x = 0)
 (hdiv : ∀ (n : ℕ) (x : Q), 0 < n → ∃ y : Q, n • y = x) :
 dam Q ∈ pureClosure padicFamilyDualClass := by
 have huniq: ∀ (n: ℕ) (x: Q), 0 < n→∃! y: Q, n•y=x := by
  intro n x hn; obtain ⟨y,hy⟩:=hdiv n x hn; refine ⟨y,hy,fun y' hy' => ?_⟩
  rw [← sub_eq_zero]; apply htf n _ hn
  rw [smul_sub,hy',hy,sub_self]
 let divNat: ℕ→Q→Q:=fun n x => if hn: 0 < n then Classical.choose (huniq n x hn) else 0
 have hdivNat: ∀ {n: ℕ} (hn: 0 < n) (x: Q), n•divNat n x=x := by
  intro n hn x; simp only [divNat,hn,dite_true]; exact (Classical.choose_spec (huniq n x hn)).1
 have htf_eq: ∀ {n: ℕ} (hn: 0 < n) {u v: Q}, n•u=n•v→u=v :=
  fun {n} hn {_ _} h=>sub_eq_zero.1 (htf n _ hn (by rw [smul_sub,h,sub_self]))
 have hcancel: ∀ {m: ℕ} (hm: 0 < m) (k: ℤ) (z: Q),
  m•(k•divNat m z)=k•z:=fun {m} hm k z => by
  rw [← natCast_zsmul,smul_comm,natCast_zsmul,hdivNat hm]
 have hmul_cancel: ∀ (a b: ℕ) (hb: 0 < b) (k: ℤ) (z: Q),
  (a*b)•(k•divNat b z)=(a: ℤ)•(k•z):=fun a b hb k z=>by
  rw [mul_smul,hcancel hb,natCast_zsmul]
 let qsmul: ℚ→Q→Q:=fun q x=>q.num•divNat q.den x
 let: Module ℚ Q :=
  { smul := qsmul
    one_smul:=fun x=>by
     change (1: ℚ).num•divNat (1: ℚ).den x=x; rw [Rat.num_one,Rat.den_one,one_zsmul]
     simpa only [Nat.cast_one,one_smul] using hdivNat Nat.one_pos x
    mul_smul:=fun a b x=>htf_eq (Nat.mul_pos (a*b).pos (Nat.mul_pos a.pos b.pos)) (by
      change ((a*b).den*(a.den*b.den))•((a*b).num•divNat (a*b).den x) =
       ((a*b).den*(a.den*b.den))•(a.num•divNat a.den (b.num•divNat b.den x))
      have hL: ((a*b).den*(a.den*b.den))•((a*b).num•divNat (a*b).den x) =
       (((a.den*b.den: ℕ): ℤ)*(a*b).num)•x := by
       rw [mul_comm (a*b).den,hmul_cancel _ _ (a*b).pos,smul_smul]
      have hR: ((a*b).den*(a.den*b.den))•(a.num•divNat a.den (b.num•divNat b.den x)) =
       ((a.num*((a*b).den: ℤ))*b.num)•x := by
       rw [show (a*b).den*(a.den*b.den)=((a*b).den*b.den)*a.den by ring,
        hmul_cancel _ _ a.pos,smul_comm (((a*b).den*b.den: ℕ): ℤ) a.num,
        natCast_zsmul,hmul_cancel _ _ b.pos,smul_smul,smul_smul]
      rw [hL,hR]; refine congrArg (· • x) (by
       have h1: ((a*b).num: ℚ) / (a*b).den=(a.num*b.num: ℚ) / (a.den*b.den) := by
        rw [Rat.num_div_den,mul_div_mul_comm,Rat.num_div_den,Rat.num_div_den]
       rw [div_eq_div_iff (ncz.2 (a*b).pos.ne')
        (mul_ne_zero (ncz.2 a.pos.ne') (ncz.2 b.pos.ne'))] at h1
       have h2: (((((a.den*b.den: ℕ): ℤ)*(a*b).num): ℤ): ℚ) =
        ((((a.num*((a*b).den: ℤ))*b.num): ℤ): ℚ) := by push_cast; linarith
       exact Int.cast_injective h2))
    smul_zero:=fun q=>by
     change q.num•divNat q.den 0=0
     rw [htf_eq q.pos ((hdivNat q.pos 0).trans (smul_zero q.den).symm),smul_zero]
    smul_add:=fun q x y=>by
     change q.num•divNat q.den (x+y)=q.num•divNat q.den x+q.num•divNat q.den y
     have hxy: divNat q.den (x+y)=divNat q.den x+divNat q.den y :=
      htf_eq q.pos ((hdivNat q.pos (x+y)).trans
       ((congrArg₂ (· + ·) (hdivNat q.pos x).symm (hdivNat q.pos y).symm).trans
        (smul_add q.den _ _).symm))
     rw [hxy,smul_add]
    add_smul:=fun a b x=>htf_eq (Nat.mul_pos (a+b).pos (Nat.mul_pos a.pos b.pos)) (by
      change ((a+b).den*(a.den*b.den))•((a+b).num•divNat (a+b).den x) =
       ((a+b).den*(a.den*b.den))•(a.num•divNat a.den x+b.num•divNat b.den x)
      rw [smul_add,mul_comm,
       hmul_cancel _ _ (a+b).pos,
       show (a.den*b.den)*(a+b).den=((a+b).den*b.den)*a.den by ring,
       hmul_cancel _ _ a.pos,
       mul_right_comm,
       hmul_cancel _ _ b.pos,smul_smul,smul_smul,smul_smul,← add_smul]
      refine congrArg (· • x) (by exact_mod_cast (by
       have h1: ((a+b).num: ℚ) / (a+b).den=(a.num: ℚ) / a.den+(b.num: ℚ) / b.den :=
        by rw [Rat.num_div_den,Rat.num_div_den,Rat.num_div_den]
       have hda: (a.den: ℚ)≠0:=ncz.2 a.pos.ne'
       have hdb: (b.den: ℚ)≠0:=ncz.2 b.pos.ne'; rw [div_add_div _ _ hda hdb,
        div_eq_div_iff (ncz.2 (a+b).pos.ne') (mul_ne_zero hda hdb)] at h1
       push_cast at h1 ⊢; linarith :
       ((a.den*b.den: ℕ): ℚ)*(a+b).num =
        ((a+b).den*b.den: ℕ)*a.num+((a+b).den*a.den: ℕ)*b.num)))
    zero_smul:=fun x=>zero_zsmul _ }
 have: Fact (NPr 2):=⟨np2⟩
 have hQ2: dam ℚ_[2]∈colimitClosure padicFamilyDualClass := by
  have hcl:=(hsp (R:=DualNumber ℤ)).2.2 pfd
  have hZ2: dam ℤ_[2]∈colimitClosure padicFamilyDualClass:=hcl.1 ⟨⟨2,np2⟩,rfl⟩
  let mulPow: ℕ→(dam ℤ_[2] ⟶ dam ℤ_[2]):=fun d =>
   vx
    { toFun := fun x => ((2 : ℤ_[2]) ^ d) * x
      map_zero':=mul_zero _
      map_add':=mul_add _ }
  let D: ℕ ⥤ ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
   { obj := fun _ => dam ℤ_[2]
     map:=fun f=>mulPow (Classical.choose (Nat.le.dest (loh f)))
     map_id:=fun n=>by
      have h0: Classical.choose (Nat.le.dest (nlr n))=0 := by
       have:=Classical.choose_spec (Nat.le.dest (nlr n)); omega
      ext (x: ℤ_[2]); change (2: ℤ_[2]) ^ _*x=x; rw [h0,pow_zero,one_mul]
     map_comp:=fun {a b c} f g => by
      have hf:=Classical.choose_spec (Nat.le.dest (loh f))
      have hg:=Classical.choose_spec (Nat.le.dest (loh g))
      have hfg:=Classical.choose_spec (Nat.le.dest (loh (f≫g)))
      have hsum: Classical.choose (Nat.le.dest (loh (f≫g))) =
       Classical.choose (Nat.le.dest (loh f))+Classical.choose (Nat.le.dest (loh g)) := by omega
      ext (x: ℤ_[2])
      change (2: ℤ_[2]) ^ _*x=(2: ℤ_[2]) ^ _*((2: ℤ_[2]) ^ _*x)
      rw [hsum,pow_add,mul_comm ((2: ℤ_[2]) ^ _),mul_assoc] }
  have: IsFilteredOrEmpty ℕ :=
   { cocone_objs := fun a b =>
      ⟨max a b,hml (Nat.le_max_left a b),hml (Nat.le_max_right a b),trivial⟩
     cocone_maps:=fun {a b} _ _=>⟨b,𝟙 b,sbl _ _⟩ }
  have: IsFiltered ℕ := { toIsFilteredOrEmpty:=inferInstance,nonempty:=⟨0⟩ }
  let ιQ: ∀ n: ℕ,D.obj n ⟶ dam ℚ_[2]:=fun n =>
   vx
    { toFun := fun x => (x : ℚ_[2]) / ((2 : ℚ_[2]) ^ n)
      map_zero' := by simp
      map_add':=fun x y=>by rw [PadicInt.coe_add,add_div] }
  let coc: Cocone D :=
   { pt := dam ℚ_[2]
     ι := { app := ιQ
            naturality:=fun a b f=>by
             simp only [fco,Functor.const_obj_map,cci]
             have hf:=Classical.choose_spec (Nat.le.dest (loh f))
             set d:=Classical.choose (Nat.le.dest (loh f))
             ext x
             let x0: ℤ_[2]:=x; change (((2: ℤ_[2]) ^ d*x0: ℤ_[2]): ℚ_[2]) / (2: ℚ_[2]) ^ b =
              (x0: ℚ_[2]) / (2: ℚ_[2]) ^ a
             rw [show b=a+d from hf.symm,pow_add]
             have h2ne: (2: ℚ_[2]) ^ d≠0:=pow_ne_zero d (by norm_num)
             have hcoe: (((2: ℤ_[2]) ^ d*x0: ℤ_[2]): ℚ_[2]) =
              (2: ℚ_[2]) ^ d*(x0: ℚ_[2]) := by push_cast; rfl
             rw [hcoe,mul_comm ((2: ℚ_[2]) ^ a),mul_div_mul_left _ _ h2ne] } }
  let desc:=fcd.{0,0} D coc
  have hbij: Bijective desc := by
   refine ⟨?_,?_⟩
   · intro u v huv; rw [← sub_eq_zero]; obtain ⟨n,x,hx⟩:=fms D (u - v); rw [← hx]; let x0: ℤ_[2]:=x
     have h0: (x0: ℚ_[2]) / (2: ℚ_[2]) ^ n=0:=(congrArg (fun k: D.obj n ⟶ _=>k.hom x)
       ((fci.{0,0} D).fac coc n)).symm.trans
       (by change desc.hom (fmk D ⟨n,x⟩)=0
           rw [hx,map_sub]; exact sub_eq_zero.2 huv)
     have h2ne: (2: ℚ_[2]) ^ n≠0:=pow_ne_zero n (by norm_num)
     have hx0: x=0 := by
      apply sxt
      exact (div_eq_zero_iff.1 h0).resolve_right h2ne
     rw [hx0]; exact Eq.symm <| fcz D n
   · intro (y: ℚ_[2])
     have hex: ∃ n: ℕ,‖(2: ℚ_[2]) ^ n*y‖≤1 := by
      obtain ⟨n,hn⟩:=exists_pow_lt_of_lt_one (inv_pos.2 (by
        linarith [norm_nonneg y]: (0: ℝ)<1 + ‖y‖))
       (by norm_num: (2: ℝ)⁻¹<1)
      refine ⟨n,?_⟩
      rw [norm_mul,norm_pow,show ‖(2: ℚ_[2])‖ = (2: ℝ)⁻¹ from by
        simpa using @Padic.norm_p 2 ⟨np2⟩]
      have h1: ((2: ℝ)⁻¹) ^ n * ‖y‖≤((2: ℝ)⁻¹) ^ n*(1 + ‖y‖) := by gcongr; linarith
      have h2: ((2: ℝ)⁻¹) ^ n*(1 + ‖y‖)≤1 := by
       have hpos: (0: ℝ)<1 + ‖y‖ := by linarith [norm_nonneg y]
       calc (2: ℝ)⁻¹ ^ n*(1 + ‖y‖) ≤ (1 + ‖y‖)⁻¹ * (1 + ‖y‖) := by gcongr
         _=1:=inv_mul_cancel₀ hpos.ne'
      exact h1.trans h2
     obtain ⟨n,hn⟩:=hex; let x: ℤ_[2]:=⟨(2: ℚ_[2]) ^ n*y,hn⟩
     refine ⟨fmk D ⟨n,x⟩,?_⟩
     exact (congrArg (fun k: D.obj n ⟶ _=>k.hom x) ((fci.{0,0} D).fac coc n)).trans
      (mul_div_cancel_left₀ y (pow_ne_zero n (by norm_num)))
  have hcol: fcl.{0,0} D∈colimitClosure padicFamilyDualClass:=hcl.2.1.2.2.1 ℕ D (fun _=>hZ2)
    (fcc.{0,0} D)
    ⟨fci.{0,0} D⟩
  exact hcl.2.1.1 hcol ⟨(obij desc.hom hbij).toModuleIso⟩
 have hQ: dam ℚ∈colimitClosure padicFamilyDualClass := by
  have hcl:=(hsp (R:=DualNumber ℤ)).2.2 pfd; let castLin: ℚ →ₗ[ℚ] ℚ_[2] :=
   { toFun := fun q => (q : ℚ_[2])
     map_add':=Rat.cast_add
     map_smul':=fun a b=>Rat.cast_mul a b }
  have hinj: Injective castLin:=Rat.cast_injective
  obtain ⟨retQ,hretQ⟩:=LinearMap.exists_leftInverse_of_injective castLin
   (LinearMap.ker_eq_bot.2 hinj)
  refine hcl.2.1.2.2.2.1 (vx castLin.toAddMonoidHom) (vx retQ.toAddMonoidHom) ?_ hQ2; ext q
  exact congrArg (fun k: ℚ →ₗ[ℚ] ℚ=>k q) hretQ
 have hQ_col: dam Q∈colimitClosure padicFamilyDualClass := by
  classical
  have hcl:=(hsp (R:=DualNumber ℤ)).2.2 pfd; let B:=Module.Basis.ofVectorSpace ℚ Q
  let idx:=Module.Basis.ofVectorSpaceIndex ℚ Q
  let F: idx→ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ := fun _=>dam ℚ
  have hds: mco (DualNumber ℤ)ᵐᵒᵖ (⨁ _: idx,↥(dam ℚ))∈colimitClosure padicFamilyDualClass :=
   zs hcl.2.1 F fun _=>hQ
  let fiQ: ∀ i: idx,↥(F i) →+ Q:=fun i =>
   amk (fun q: ↥(F i)=>(show ℚ from q)•B i) (fun (q1 q2: ℚ)=>add_smul q1 q2 (B i))
  let toQ: (⨁ i: idx,↥(F i)) →+ Q:=toAddMonoid fiQ; let fromQ: Q →+ (⨁ _: idx,↥(dam ℚ)) :=
   { toFun := fun x =>
      Finsupp.sum (B.repr x) fun i q=>lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) i q
     map_zero' := by simp
     map_add':=fun x y=>by
      rw [map_add]; exact Finsupp.sum_add_index' (fun _=>map_zero _) (fun _=>map_add _) }
  have hli: ∀ z,fromQ (toQ z)=z:=fun z =>
   dio z (by simp [toQ,fromQ]) (fun i q=>by
     have hto: toQ (DirectSum.of (fun j: idx=>↥(F j)) i q)=(show ℚ from q)•B i :=
      tao fiQ i q
     rw [hto]; let q0: ℚ:=q
     have hq: B.repr (q0•B i)=fsg i q0 := by
      rw [map_smul,Module.Basis.repr_self,Finsupp.smul_single,smul_eq_mul,mul_one]
     have hs: ∀ f: idx→ℚ → ⨁ _: idx,↥(dam ℚ),
      (∀ j,f j 0=0)→(fsg i q0).sum f=f i q0 :=
      fun f hf=>Finsupp.sum_single_index (hf i)
     refine (congrArg (fun v=>Finsupp.sum v (fun j r=>lof _ idx (fun t=>↥(F t)) j r)) hq).trans ?_
     exact Finsupp.sum_single_index (map_zero _))
    (fun a b ha hb=>by rw [map_add,map_add,ha,hb])
  have hri: ∀ x,toQ (fromQ x)=x:=fun x=>by
   simp only [fromQ,AddMonoidHom.coe_mk,ZeroHom.coe_mk,Finsupp.sum,map_sum]
   have h1: (∑ i∈(B.repr x).support,
    toQ (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) i ((B.repr x) i))) =
    ∑ i∈(B.repr x).support,(B.repr x) i•B i :=
    fsc rfl fun i _=>by exact tao fiQ i ((B.repr x) i)
   rw [h1]; exact B.linearCombination_repr x
  let eqv: (⨁ _: idx,↥(dam ℚ)) ≃ₗ[(DualNumber ℤ)ᵐᵒᵖ] dam Q :=
   letI: Module (DualNumber ℤ)ᵐᵒᵖ Q:=(dam Q).isModule
   { toFun := toQ,invFun := fromQ,map_add' := toQ.map_add
     map_smul':=fun r z=>by
      have hz: r•z=(unop r).fst•z:=dio z
       (by rw [smul_zero,smul_zero])
       (fun i q=>by
        change r•lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) i q =
         (unop r).fst•lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) i q
        rw [← LinearMap.map_smul,← map_zsmul]; rfl)
       (fun a b ha hb=>by
        change r•(a+b)=(unop r).fst•(a+b); rw [smul_add,smul_add,ha,hb])
      exact (congrArg toQ hz).trans (map_zsmul toQ (unop r).fst z)
     left_inv:=hli,right_inv:=hri }
  exact hcl.2.1.1 hds ⟨eqv.toModuleIso⟩
 exact (galoisClosure_mod_purity_closures pfd).2.2.2.2.1 hQ_col
private lemma ki {A B : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ} (f : A ⟶ B) (hf : ∀ N : ModuleCat.{0}
  (DualNumber ℤ),
  Injective (balancedRTensor f.hom N))
 (l9 : ℕ) (x : A)
 (hsol : ∃ y' z' : B, vv • y' = 0 ∧
  f x - (l9: (DualNumber ℤ)ᵐᵒᵖ) • y' = vv • z') :
 ∃ y z : A, vv • y = 0 ∧ x - (l9 : (DualNumber ℤ)ᵐᵒᵖ) • y = vv • z := by
 let eps: DualNumber ℤ:=DualNumber.eps
 let imSub: ∀ M: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ, AddSubgroup (M × M):=fun M =>
  { carrier := {q | ∃ y z : M,
     q=(vv•y,(l9: (DualNumber ℤ)ᵐᵒᵖ)•y+vv•z)}
    zero_mem':=⟨0,0,Prod.ext (smul_zero _).symm (by simp only [smul_zero,add_zero]; rfl)⟩
    add_mem' := by
     rintro _ _ ⟨y1,z₁,rfl⟩ ⟨y2,z2,rfl⟩
     exact ⟨y1+y2,z₁+z2,Prod.ext (smul_add _ _ _).symm (by dsimp; rw [smul_add,smul_add]; abel)⟩
    neg_mem' := by
     rintro _ ⟨y,z,rfl⟩
     exact ⟨-y,-z,Prod.ext (smul_neg _ _).symm (by change -(_+_)=_; simp [add_comm])⟩ }
 let φ': ((DualNumber ℤ) × (DualNumber ℤ)) →ₗ[(DualNumber ℤ)] ((DualNumber ℤ) × (DualNumber ℤ)) :=
  { toFun := fun p => (eps * p.1,(l9 : (DualNumber ℤ)) * p.1 + eps * p.2)
    map_add':=fun p1 p₂ => by
     refine Prod.ext ?_ ?_ <;> simp only [fst_add,Prod.snd_add,mul_add]; ring
    map_smul':=fun r p=>Prod.ext (by dsimp; ring) (by dsimp; ring) }
 let K':=range φ'; let N': ModuleCat.{0} (DualNumber ℤ):=mco (DualNumber ℤ) (((DualNumber ℤ) ×
  (DualNumber ℤ)) ⧸ K')
 let toQ: ∀ M: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ, BT (DualNumber ℤ) M N' →+ (M × M) ⧸ imSub M:=fun M
  =>
  qk (agl K'.toAddSubgroup (amk (fun p: (DualNumber ℤ) × (DualNumber ℤ)=>amk
      (fun m: M=>agm (op p.1•m,op p.2•m))
      fun m1 m2=>by
       rw [← aga]; exact congrArg agm
        (Prod.ext (smul_add _ m1 m2) (smul_add _ m1 m2)))
     fun p1 p₂=>axt fun m=>by
      change agm (op (p1.1+p₂.1)•m,
       op (p1.2+p₂.2)•m)=agm _+agm _
      rw [← aga,moa,moa,add_smul,
       add_smul]; rfl)
    (by
     rintro _ ⟨⟨u,v⟩,rfl⟩; ext m
     refine (eq_zero_iff _).2 ⟨op u•m,op v•m,Prod.ext ?_ ?_⟩
     · exact zn eps u m
     · change op ((l9: (DualNumber ℤ))*u+eps*v)•m=_; rw [moa,add_smul,zn,zn]; rfl)).flip
   (fun r m q=>by
    obtain ⟨p,rfl⟩:=mkQ_surjective K' q
    change agm (op p.1•(op r•m),op p.2•(op r•m)) =
     agm (op (r*p.1)•m,op (r*p.2)•m)
    rw [op_mul,mul_smul,op_mul,mul_smul])
 let wA: BT (DualNumber ℤ) A N':=balancedTmul (DualNumber ℤ) x (smk ((0: (DualNumber ℤ)), (1:
  (DualNumber ℤ))))
 have hwB: balancedRTensor f.hom N' wA=0 := by
  obtain ⟨y',z',hy',hxz'⟩:=hsol; have hfx: f x=(l9: (DualNumber ℤ)ᵐᵒᵖ)•y'+vv•z':=eq_add_of_sub_eq'
   hxz'
  change balancedTmul (DualNumber ℤ) (f x) (smk ((0: (DualNumber ℤ)),(1: (DualNumber ℤ))))=0; rw
   [hfx,qb]
  have hterm1: balancedTmul (DualNumber ℤ) ((l9: (DualNumber ℤ)ᵐᵒᵖ)•y') (smk ((0: (DualNumber ℤ)),
   (1:
   (DualNumber ℤ))): N') =
   balancedTmul (DualNumber ℤ) y' (smk ((0: (DualNumber ℤ)),(l9: (DualNumber ℤ))): N') := by
   have hcast: ((l9: (DualNumber ℤ)ᵐᵒᵖ)•y')=op (l9: (DualNumber ℤ))•y':=rfl; rw [hcast,qa]; congr 1
   change smk ((l9: (DualNumber ℤ))•((0: (DualNumber ℤ)),(1: (DualNumber ℤ))))=_; simp
  have hterm2: balancedTmul (DualNumber ℤ) (vv•z') (smk ((0: (DualNumber ℤ)),(1: (DualNumber ℤ))):
   ((DualNumber ℤ) × (DualNumber ℤ)) ⧸ K') =
   balancedTmul (DualNumber ℤ) z' (smk ((0: (DualNumber ℤ)),eps): ((DualNumber ℤ) × (DualNumber
    ℤ)) ⧸ K') := by
   change balancedTmul (DualNumber ℤ) (op eps•z') _=_; exact qa eps z' _
  have hterm0: balancedTmul (DualNumber ℤ) y'
   (smk (p:=K') (eps,(0: (DualNumber ℤ))))=0 := by
   have hsm: (smk (eps,(0: (DualNumber ℤ))): N') =
    eps•smk ((1: (DualNumber ℤ)),(0: (DualNumber ℤ))) := by
    change _=smk (eps•((1: (DualNumber ℤ)),(0: (DualNumber ℤ)))); simp
   rw [hsm,← qa]; change balancedTmul (DualNumber ℤ) (vv•y') _=0; rw [hy',qd]
  have hrel1: (smk (eps,(l9: (DualNumber ℤ))): N')=0:=(sez K').2 ⟨(1,0),by simp [φ']⟩
  have hrel2: (smk ((0: (DualNumber ℤ)),eps): N')=0:=(sez K').2 ⟨(0,1),by simp [φ']⟩
  rw [hterm1,hterm2,hrel2,qe,add_zero]; have hsplit: (smk ((0: (DualNumber ℤ)),(l9: (DualNumber
   ℤ))): N') =
   smk (eps,(l9: (DualNumber ℤ))) - smk (eps,(0: (DualNumber ℤ))) := by
   rw [← Submodule.Quotient.mk_sub]; simp
  rw [hsplit,hrel1,zero_sub,qf,hterm0,neg_zero]
 have hwA: wA=0:=hf N' (hwB.trans (map_zero _).symm); have hqA: toQ A wA=0 := by rw [hwA,map_zero]
 have hmem: ((0: A), x)∈imSub A:=(eq_zero_iff _).1 <| by
  have h1: (agm (op (0: (DualNumber ℤ))•x,op (1: (DualNumber ℤ))•x): (A × A) ⧸ imSub A)=0:=hqA
  rwa [MulOpposite.op_zero,zero_smul,op_one,one_smul] at h1
 obtain ⟨y,z,hyz⟩:=hmem
 exact ⟨y,z,(congrArg Prod.fst hyz).symm,sub_eq_of_eq_add' (congrArg Prod.snd hyz)⟩
private lemma kj (E : RightShortExact.{0} (DualNumber ℤ)) (hE : IPR E) (c : E.C) (hc : vv • c = 0) :
 ∃ b : E.B, E.g b = c ∧ vv • b = 0 := by
 obtain ⟨b0,rfl⟩:=E.surjective_g c; have hgb: E.g (vv•b0)=0 := by rw [map_smul,hc]
 obtain ⟨a,ha⟩:=(E.exact_fg (vv•b0)).1 hgb; let eps: (DualNumber ℤ):=DualNumber.eps
 let I: Ideal (DualNumber ℤ):=isp {eps}; let N: ModuleCat.{0} (DualNumber ℤ):=mco (DualNumber ℤ)
  ((DualNumber ℤ) ⧸ I)
 have hwB: balancedRTensor E.f.hom N
  (balancedTmul (DualNumber ℤ) a (qmk I 1))=0 := by
  change balancedTmul (DualNumber ℤ) (E.f a) (qmk I 1)=0; rw [ha]
  change balancedTmul (DualNumber ℤ) (op eps•b0) (qmk I 1)=0; rw [qa]
  have h0: eps•qmk I (1: (DualNumber ℤ))=0 := by
   change qmk I (eps*1)=0; rw [mul_one]; exact qez.2 (iss rfl)
  rw [h0,qe]
 have hwA: balancedTmul (DualNumber ℤ) a (qmk I 1)=(0: BT (DualNumber ℤ) E.A N):=hE N (hwB.trans
  (map_zero _).symm)
 let epsA: AddSubgroup E.A:=AddSubgroup.closure (Set.range fun x: E.A=>vv•x)
 let proj: BT (DualNumber ℤ) E.A N →+ E.A ⧸ epsA:=qk (amk (fun x =>
     agl I.toAddSubgroup (amk (fun r: (DualNumber ℤ)=>agm (op r•x))
       (fun r1 r2=>by rw [← aga,moa,add_smul]))
      (by
       intro r hr; obtain ⟨s,rfl⟩:=mss.1 hr; apply (eq_zero_iff _).2
       apply sbc
       refine ⟨op s•x,?_⟩; exact (zn eps s x).symm))
    (fun x1 x₂=>axt fun q=>by
     obtain ⟨r,rfl⟩:=qms q
     change agm (op r•(x1+x₂))=agm _+agm _
     rw [← aga,smul_add]))
   (fun r x q=>by
    obtain ⟨s,rfl⟩:=qms q
    change agm (op s•(op r•x))=agm (op (r*s)•x)
    rw [op_mul,mul_smul])
 have hmem: a∈epsA:=(eq_zero_iff a).1 <| by
  have h1: (agm (op (1: (DualNumber ℤ))•a): E.A ⧸ epsA)=0 :=
   (congrArg proj hwA).trans (map_zero proj)
  rwa [op_one,one_smul] at h1
 have hrange: ∀ w∈epsA, ∃ a₀: E.A, vv•a₀=w:=fun w hw =>
  AddSubgroup.closure_induction (fun _ ⟨x,hx⟩=>⟨x,hx⟩) ⟨0,smul_zero _⟩
   (fun _ _ _ _ ⟨x1,h₁⟩ ⟨x₂,h₂⟩=>⟨x1+x₂,by rw [smul_add,h₁,h₂]⟩)
   (fun _ _ ⟨x,hx⟩=>⟨-x,by rw [smul_neg,hx]⟩) hw
 obtain ⟨a₀,rfl⟩:=hrange a hmem; refine ⟨b0 - E.f a₀,?_,?_⟩
 · rw [map_sub,E.exact_fg.apply_apply_eq_zero,sub_zero]
 · rw [smul_sub,← map_smul,ha,sub_self]

private lemma dp1 {ι : Type} (Z : ι → Type) [∀ i, AddCommGroup (Z i)]
 (htf : ∀ (n : ℤ) (i : ι) (x : Z i), n ≠ 0 → n • x = 0 → x = 0)
 (hdv : ∀ (n : ℕ), 0 < n → ∃ F : Finset ι, ∀ i, i ∉ F → ∀ x : Z i, ∃ w : Z i, n • w = x)
 (A0 : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ)) (hA : ∀ i, dam (Z i) ∈ A0)
 (hQ0 : ∀ (Q : Type) [AddCommGroup Q], (∀ (n : ℕ) (x : Q), 0 < n → n • x = 0 → x = 0) →
  (∀ (n: ℕ) (x: Q), 0 < n → ∃ y: Q, n • y=x) → dam Q∈pureClosure A0) :
 dam (∀ i, Z i) ∈ pureExtClosure A0 := by
 classical
 let S := ⨁ i: ι, Z i; let P := ∀ i: ι, Z i
 let inc: S →+ P:={ toFun:=fun s i=>s i, map_zero':=rfl, map_add':=fun _ _=>rfl }
 have hi: Injective inc:=fun a b h=>dfe fun i=>congrArg (fun g: P=>g i) h
 let H:=inc.range; let Q:=P ⧸ H
 have hQt: ∀ (n: ℤ) (c: Q), n ≠ 0→n•c=0→c=0 := by
  intro n c hn hnc; obtain ⟨x,rfl⟩:=ags c; obtain ⟨s,hs⟩:=(eq_zero_iff (n•x)).1 hnc
  refine (eq_zero_iff x).2 ⟨∑ i∈s.support,DirectSum.of Z i (x i),funext fun i => ?_⟩
  change (∑ j∈s.support,DirectSum.of Z j (x j)) i=x i; rw [dsa]; by_cases hm: i∈s.support
  · rw [fss i (fun b _ hb=>DirectSum.of_eq_of_ne b i _ hb.symm) (fun h=>(h hm).elim),
     DirectSum.of_eq_same]
  · rw [fsz fun b hb=>DirectSum.of_eq_of_ne b i _ fun h=>hm (h ▸ hb)]
    have h1: n•x i=s i:=congrArg (fun g: P=>g i) hs.symm; rw [nms.1 hm] at h1
    exact (htf n i (x i) hn h1).symm
 have hQd: ∀ (n: ℕ) (c: Q), 0 < n→∃ y: Q, n•y=c := by
  intro n c hn; obtain ⟨x,rfl⟩:=ags c; obtain ⟨F,hF⟩:=hdv n hn
  let y: P:=fun i=>if hm: i∈F then 0 else Classical.choose (hF i hm (x i))
  refine ⟨agm y,QuotientAddGroup.eq.2 ⟨∑ j∈F,DirectSum.of Z j (x j - n•y j),funext fun i => ?_⟩⟩
  change (∑ j∈F,DirectSum.of Z j (x j - n•y j)) i = -(n•y i)+x i; rw [neg_add_eq_sub,dsa]
  by_cases hm: i∈F
  · rw [fss i (fun b _ hb=>DirectSum.of_eq_of_ne b i _ hb.symm) (fun h=>(h hm).elim),
     DirectSum.of_eq_same]
  · rw [fsz fun b hb=>DirectSum.of_eq_of_ne b i _ fun h=>hm (h ▸ hb)]
    simp only [y,hm,dite_false,Classical.choose_spec (hF i hm (x i)),sub_self]
 have hQp:=hQ0 Q (fun n c hn hnc=>hQt n c (ncz.2 hn.ne') (natCast_zsmul c n ▸ hnc)) hQd
 intro K0 hC; let F: ι→ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ:=fun i=>dam (Z i)
 have hS: dam S∈K0:=hC.2.1.1 (hC.2.1.2.1 ι F (fun i=>hC.1 (hA i)) (zg F) ⟨zj F⟩)
  ⟨{ hom:=moh (X:=mco (DualNumber ℤ)ᵐᵒᵖ (⨁ i,↥(F i))) (Y:=dam S)
      { toFun:=id,map_add':=fun _ _=>rfl,map_smul':=fun _ _=>rfl }
     inv:=moh (X:=dam S) (Y:=mco (DualNumber ℤ)ᵐᵒᵖ (⨁ i,↥(F i)))
      { toFun:=id,map_add':=fun _ _=>rfl,map_smul':=fun _ _=>rfl }
     hom_inv_id:=rfl
     inv_hom_id:=rfl }⟩
 let Ee: RightShortExact.{0} (DualNumber ℤ) :=
  { A:=dam S,B:=dam P,C:=dam Q,f:=vx inc,g:=vx (agk H),injective_f:=hi,surjective_g:=ags
    exact_fg:=fun b=>⟨fun hb=>(eq_zero_iff (N:=H) b).1 hb,
     fun ⟨a,ha⟩=>ha ▸ (eq_zero_iff (N:=H) _).2 ⟨a,rfl⟩⟩ }
 exact hC.2.2 Ee (ka inc (agk H) hi Ee.exact_fg ags hQt) hS (hQp K0 ⟨hC.1,hC.2.1⟩)
private lemma dp2 (A0 : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ))
 (hA : ∀ M ∈ A0, ∃ p : ℕ, ∀ (x : M) (l9 : ℕ), NPr l9 → l9 ≠ p →
  ∃ y z : M, vv • y = 0 ∧ x - (l9 : (DualNumber ℤ)ᵐᵒᵖ) • y = vv • z) :
 cad ∉ pureClosure A0 := by
 let bp (X: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) (x: X): Set ℕ :=
  {l9 | NPr l9∧¬∃ y z: X,vv•y=0∧x - (l9: (DualNumber ℤ)ᵐᵒᵖ)•y=vv•z}
 let H0: Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ):={X | ∀ x: X, vv•x=0→(bp X x).Finite}
 have hAH: A0 ⊆ H0:=fun M hM x _ => let ⟨p,hp⟩:=hA M hM
  (Set.finite_singleton p).subset fun l9 h=>by_contra fun hn=>h.2 (hp x l9 h.1 hn)
 have hRH: rrm (DualNumber ℤ)∈H0:=fun x hx => Set.finite_empty.subset fun l9 h=>h.2
  ⟨0,((x.snd: DualNumber ℤ): rrm (DualNumber ℤ)),smul_zero _,by
   rw [smul_zero,sub_zero]
   have h2: x.fst*1+x.snd*0=0:=congrArg tsn hx
   exact txe (by change x.fst=x.snd*0; omega) (by change x.snd=x.snd*1+0*0; ring)⟩
 have hiso: ∀ ⦃M N: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ⦄, M∈H0→Nonempty (M ≅ N)→N∈H0 := by
  rintro M N hM ⟨e⟩ x hx
  refine (hM (e.inv x) (by rw [← map_smul,hx,map_zero])).subset fun l9 h=>⟨h.1,?_⟩
  rintro ⟨y,z,hy,heq⟩; exact h.2 ⟨e.hom y,e.hom z,by rw [← map_smul,hy,map_zero],
   by simpa [map_sub,map_smul] using congrArg e.hom heq⟩
 have hcl: IsPureSubcat H0 := by
  refine ⟨hiso,?_,?_,?_,⟨rrm _,hRH,ze _⟩⟩
  · intro ι F hF c ⟨hc⟩; classical
    refine hiso (fun (x: mco (DualNumber ℤ)ᵐᵒᵖ (⨁ j,↥(F j))) hx => ?_) ⟨cpu (zj F) hc⟩
    let x0: ⨁ j,↥(F j):=x
    refine (x0.support.finite_toSet.biUnion fun i _ =>
     hF i (x0 i) (congrArg (fun g: ⨁ j,↥(F j)=>g i) hx)).subset fun l9 h => ?_
    by_contra hn; simp only [mem_iUnion,mem_coe,not_exists] at hn
    have hs: ∀ i∈x0.support,∃ y z: F i,vv•y=0∧x0 i - (l9: (DualNumber ℤ)ᵐᵒᵖ)•y=vv•z :=
     fun i hi=>by_contra fun hns=>hn i hi ⟨h.1,hns⟩
    let ys: ⨁ j,↥(F j):=∑ i∈x0.support,lof (DualNumber ℤ)ᵐᵒᵖ ι (fun j=>↥(F j)) i
     (if hi: i∈x0.support then Classical.choose (hs i hi) else 0)
    let zs: ⨁ j,↥(F j):=∑ i∈x0.support,lof (DualNumber ℤ)ᵐᵒᵖ ι (fun j=>↥(F j)) i
     (if hi: i∈x0.support then Classical.choose (Classical.choose_spec (hs i hi)) else 0)
    refine h.2 ⟨ys,zs,by
     change vv•ys=0; dsimp only [ys]; rw [Finset.smul_sum]; refine fsz fun i hi => ?_
     simp only [hi,dite_true,← map_smul,(Classical.choose_spec (Classical.choose_spec (hs i hi))).1,
      map_zero],dfe fun i => ?_⟩
    change x0 i - (l9: (DualNumber ℤ)ᵐᵒᵖ)•ys i=vv•zs i; dsimp only [ys,zs]; rw [fsa,fsa]
    by_cases hi: i∈x0.support
    · rw [fss i (fun b _ hb=>zk hb _) (fun q=>(q hi).elim),
       fss i (fun b _ hb=>zk hb _) (fun q=>(q hi).elim),zl,zl]
      simpa only [hi,dite_true] using (Classical.choose_spec (Classical.choose_spec (hs i hi))).2
    · rw [fsz fun b hb=>zk (fun q: b=i=>hi (q ▸ hb)) _,
       fsz fun b hb=>zk (fun q: b=i=>hi (q ▸ hb)) _,nms.1 hi,smul_zero,smul_zero,sub_zero]
  · exact fun E hE hB x hx=>(hB (E.f x) (by rw [← map_smul E.f.hom,hx,map_zero])).subset
     fun l9 h=>⟨h.1,fun hs=>h.2 (ki E.f hE l9 x hs)⟩
  · intro E hE hB c hc; obtain ⟨b,rfl,hb⟩:=kj E hE c hc
    refine (hB b hb).subset fun l9 h=>⟨h.1,fun ⟨y,z,hy,heq⟩=>h.2 ⟨E.g y,E.g z,
     by rw [← map_smul E.g.hom,hy,map_zero],by simpa [map_sub,map_smul] using congrArg E.g.hom heq⟩⟩
 intro hV; refine (Set.infinite_of_not_bddAbove fun ⟨N,hN⟩ =>
  let ⟨_,h1,h2⟩:=Nat.exists_infinite_primes (N+1); absurd (hN h2) (by omega))
  ((hV H0 ⟨hAH,hcl⟩ ((1: ℤ): cad) (vw ((1: ℤ): cad))).subset fun l9 h=>⟨h,?_⟩)
 rintro ⟨y,z,_,heq⟩; let y0: ℤ:=y
 exact h.ne_one (Nat.dvd_one.1 (Int.ofNat_dvd.1 ⟨y0,
  (sub_eq_zero.1 (heq.trans (vw (A:=ℤ) z))).trans (zsmul_eq_mul y0 (l9: ℤ))⟩))
private lemma dp3 (A : Type) [AddCommGroup A] (a : A) (ha : a ≠ 0) : ¬ IFR (dam A) := by
 intro hf; let M2:=dam A
 let: Module (DualNumber ℤ) ℤ:=mco0 ℤ (TrivSqZeroExt.fstHom ℤ ℤ ℤ).toRingHom
 let fE: mco (DualNumber ℤ) ℤ ⟶ mco (DualNumber ℤ) (DualNumber ℤ):=moh
  { toFun := fun n=>(n: DualNumber ℤ)*eps,map_add':=fun x y => by rw [Int.cast_add,add_mul]
    map_smul':=fun r n=>txe (by change (r.fst*n)*0=r.fst*(n*0); simp only [mul_zero])
     (by change (r.fst*n)*1+0*0=r.fst*(n*1+0*0)+r.snd*(n*0); ring) }
 have hfi: Injective fE:=fun x y h => by
  have hs: (x: ℤ)*1+0*0=(y: ℤ)*1+0*0:=congrArg tsn h; linarith
 have hf1: fE.hom (1: ℤ)=(eps: DualNumber ℤ)•(1: DualNumber ℤ):=
  txe (by change (1: ℤ)*0=0*1; omega) (by change (1: ℤ)*1+0*0=0*0+1*1; omega)
 have hz: balancedLTensor M2 fE.hom (balancedTmul (DualNumber ℤ) a (1: ℤ))=0:=
  (congrArg (balancedTmul (DualNumber ℤ) (M:=M2) a) hf1).trans
   ((qa (M:=M2) (N:=mco (DualNumber ℤ) (DualNumber ℤ)) (eps: DualNumber ℤ) a 1).symm.trans
    ((congrArg (balancedTmul (DualNumber ℤ) (M:=M2) · 1) (vw (A:=A) a)).trans (qd _)))
 have ht0:=hf fE hfi (hz.trans (map_zero _).symm)
 let ev: BT (DualNumber ℤ) M2 (mco (DualNumber ℤ) ℤ) →+ A:=qk
  (amk (fun x=>amk (fun n=>n•x) fun u v=>add_smul u v x) fun x y=>axt fun n=>smul_add n x y)
  fun r x n=>by change n•(r.fst•x)=(r.fst*n)•x; rw [mul_comm,mul_smul]
 have h1: (1: ℤ)•a=0:=(congrArg ev ht0).trans (map_zero ev); exact ha (one_smul ℤ a ▸ h1)

/-- **Theorem C2 (Pure Extensions Are Strictly Indispensable)**: for the countable family
`𝒜₀ = padicFamilyDualClass = {ℤ_p : p prime}` over `R = DualNumber ℤ`, the cyclic one-relator
finitely presented module `cyclicAugDualMod ≅ R/(ε)` belongs to `pureExtClosure 𝒜₀` and hence to
`leftOrth (rightOrth 𝒜₀)`, yet does not belong to `pureClosure 𝒜₀` (closing under a generator,
small coproducts, pure submodules, and pure quotients, hence also all filtered colimits and direct
summands). Furthermore `{M | IsFlatRight M} ⊂ colimitClosure 𝒜₀` and
`pureClosure 𝒜₀ ⊂ pureExtClosure 𝒜₀`. -/
theorem dualInt_pureClosure_strict_ssubset :
    let 𝒜₀ := padicFamilyDualClass
    cyclicAugDualMod ∈ pureExtClosure 𝒜₀ ∧
      cyclicAugDualMod ∈ leftOrth (rightOrth 𝒜₀) ∧
      cyclicAugDualMod ∉ pureClosure 𝒜₀ ∧
      {M : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ | IsFlatRight M} ⊂ colimitClosure 𝒜₀ ∧
      pureClosure 𝒜₀ ⊂ pureExtClosure 𝒜₀ ∧
      leftOrth (rightOrth 𝒜₀) ≠ pureClosure 𝒜₀ := by
 intro 𝒜₀
 have hPp: padicProdDualMod∈pureExtClosure 𝒜₀:=@dp1 {p: ℕ // NPr p}
  (fun p=>@PadicInt p.1 ⟨p.2⟩) (fun p => let: Fact p.1.Prime:=⟨p.2⟩; inferInstance)
  (fun n p x hn hnc => by
   let: Fact p.1.Prime:=⟨p.2⟩; rw [zsmul_eq_mul] at hnc
   exact (mul_eq_zero.1 hnc).resolve_left fun h0 =>
    hn ((@PadicInt.intCast_eq p.1 ⟨p.2⟩ n 0).1 (by simpa using h0)))
  (fun n hn => ⟨n.primeFactors.attach.map ⟨fun q: ↥n.primeFactors=>⟨q.1,(mpf.1 q.2).1⟩,
    fun _ _ h=>sxt (congrArg (Subtype.val (p:=NPr)) h)⟩, fun p hnf x => by
   let: Fact p.1.Prime:=⟨p.2⟩
   have hnd: ¬p.1 ∣ n:=fun hd=>hnf (Finset.mem_map.2 ⟨⟨p.1,mpf.2 ⟨p.2,hd,hn.ne'⟩⟩,
    Finset.mem_attach _ _,rfl⟩)
   have hu: IsUnit (n: ℤ_[p.1]):=PadicInt.isUnit_iff.2 <| by_contra fun hne=>hnd (Int.ofNat_dvd.1
    ((PadicInt.norm_int_lt_one_iff_dvd (p:=p.1) (n: ℤ)).1
     (by simpa using lt_of_le_of_ne (PadicInt.norm_le_one _) hne)))
   obtain ⟨u,he⟩:=hu; refine ⟨(↑u⁻¹: ℤ_[p.1])*x,?_⟩
   change (n: ℤ_[p.1])*((↑u⁻¹: ℤ_[p.1])*x)=x; rw [← he,← mul_assoc,umi,one_mul]⟩)
  𝒜₀ (fun p=>⟨p,rfl⟩) kh
 have hpm: cad∈pureExtClosure 𝒜₀:=fun K0 hC=>hC.2.1.2.2.1 (qv (vx kc) ke) kf (hPp K0 hC)
 have ht:=(galoisClosure_mod_purity_closures 𝒜₀).2.2.2
 have hgm: cad∈leftOrth (rightOrth 𝒜₀):=ht.2.2.2 hpm
 have hnp: cad ∉ pureClosure 𝒜₀:=dp2 𝒜₀ (by
  rintro _ ⟨p,rfl⟩; refine ⟨p.1,fun x l9 hl hn => ?_⟩
  let: Fact p.1.Prime:=⟨p.2⟩; obtain ⟨u,he⟩:=kb (p:=p.1) hl hn
  let x0: ℤ_[p.1]:=x; let y0: dam ℤ_[p.1]:=((↑u⁻¹: ℤ_[p.1])*x0: ℤ_[p.1])
  refine ⟨y0,0,vw (A:=ℤ_[p.1]) y0,?_⟩; rw [smul_zero,sub_eq_zero]
  change x0=(l9: ℤ)•((↑u⁻¹: ℤ_[p.1])*x0); rw [zsmul_eq_mul,← he,← mul_assoc,umi,one_mul])
 have hfs: {M: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ | IFR M} ⊂ colimitClosure 𝒜₀:=
  Set.ssubset_iff_subset_ne.2 ⟨ht.1,fun he => by
   let: Fact (NPr 2):=⟨np2⟩
   exact dp3 ℤ_[2] 1 one_ne_zero ((Set.ext_iff.1 he (dam ℤ_[2])).2
    (((hsp (R:=DualNumber ℤ)).2.2 𝒜₀).1 ⟨⟨2,np2⟩,rfl⟩))⟩
 exact ⟨hpm,hgm,hnp,hfs,Set.ssubset_iff_subset_ne.2 ⟨ht.2.2.1,fun h=>hnp (h.symm ▸ hpm)⟩,
  fun h=>hnp (h ▸ hgm)⟩

/-! ### Theorem C3: Non-definability and failure of product, power, double-dual, extension,
submodule, and quotient closure -/

private lemma kk : ∃ EQ: LeftShortExact.{0} (DualNumber ℤ),∀ (A: Type) [AddCommGroup A],TensorExact
    (dam A) EQ ↔
    ∀ a: A, ∃ n: ℕ, 0 < n∧n • a=0 := by
 let modQ: Module (DualNumber ℤ) ℚ := mco0 ℚ (TrivSqZeroExt.fstHom ℤ ℤ ℤ).toRingHom
 let toDQ: (DualNumber ℤ) →+* DualNumber ℚ :=
  { toFun := fun r => (⟨(r.fst : ℚ),(r.snd : ℚ)⟩ : DualNumber ℚ)
    map_one':=txe cast_one cast_zero
    map_mul':=fun a b=>txe (cast_mul a.fst b.fst)
     (by change ((a.fst*b.snd+a.snd*b.fst: ℤ): ℚ) =
          (a.fst: ℚ)*(b.snd: ℚ)+(a.snd: ℚ)*(b.fst: ℚ); push_cast; rfl)
    map_zero':=txe cast_zero cast_zero
    map_add':=fun a b=>txe (cast_add _ _) (cast_add _ _) }
 let modDQ: Module (DualNumber ℤ) (DualNumber ℚ):=mco0 (DualNumber ℚ) toDQ
 let f: mco (DualNumber ℤ) ℚ ⟶ mco (DualNumber ℤ) (DualNumber ℚ):=moh
  { toFun := fun q => inr q
    map_add':=inr_add _
    map_smul':=fun r q=>txe
     (by change (0: ℚ)=(r.fst: ℚ)*0; rw [mul_zero])
     (by change (r.fst: ℤ)•q=(r.fst: ℚ)*q+(r.snd: ℚ)*0
         rw [zsmul_eq_mul,mul_zero,add_zero]) }
 let g: mco (DualNumber ℤ) (DualNumber ℚ) ⟶ mco (DualNumber ℤ) ℚ := moh
  { toFun := TrivSqZeroExt.fst
    map_add':=fun _ _=>rfl
    map_smul':=fun r x=>by change (r.fst: ℚ)*x.fst=(r.fst: ℤ)•x.fst; rw [zsmul_eq_mul] }
 let EQ: LeftShortExact.{0} (DualNumber ℤ) :=
  { A := mco (DualNumber ℤ) ℚ
    B:=mco (DualNumber ℤ) (DualNumber ℚ)
    C:=mco (DualNumber ℤ) ℚ
    f:=f
    g:=g
    injective_f:=fun q1 q2 h=>by simpa [f] using congrArg tsn h
    exact_fg:=fun x=>⟨fun hx=>⟨x.snd,txe hx.symm rfl⟩,fun ⟨q,hq⟩ => by rw [← hq]; rfl⟩
    surjective_g:=fun q=>⟨inl q,rfl⟩ }
 refine ⟨EQ,fun A _ => ?_⟩
 rw [txi]; have hf_zero: ∀ a: A, ∀ q: ℚ, balancedLTensor (dam A) EQ.f.hom
   (balancedTmul (DualNumber ℤ) (M:=dam A) a q)=0 := by
  intro a q; let: Module (DualNumber ℤ)ᵐᵒᵖ A:=(dam A).isModule
  have hsm: (EQ.f.hom q: DualNumber ℚ)=@HSMul.hSMul (DualNumber ℤ) (DualNumber ℚ) (DualNumber ℚ)
    (@instHSMul _ _
    modDQ.toSMul)
    (eps: DualNumber ℤ) (inl q) :=
   txe (by exact (zero_mul q).symm)
    (by change q=((0: ℤ): ℚ)*0+((1: ℤ): ℚ)*q; ring)
  have h1: balancedTmul (DualNumber ℤ) (M:=↥(dam A)) (N:=↥EQ.B) a (EQ.f.hom q) =
   balancedTmul (DualNumber ℤ) (M:=↥(dam A)) (N:=↥EQ.B) (vv•a) (inl q) :=
   (congrArg (balancedTmul (DualNumber ℤ) (M:=↥(dam A)) (N:=↥EQ.B) a) hsm).trans
    (@qa (DualNumber ℤ) _ A (DualNumber ℚ) _ (dam A).isModule _ modDQ (eps: DualNumber ℤ) a (inl
      q)).symm
  have h2: (vv•a: A)=0:=vw (A:=A) a
  exact h1.trans ((congrArg (balancedTmul (DualNumber ℤ) (M:=A) (N:=↥EQ.B) · _) h2).trans (qd _))
 constructor
 · intro hinj a; have ht0: balancedTmul (DualNumber ℤ) (M:=dam A) a (1: ℚ)=0 :=
    hinj ((hf_zero a 1).trans (map_zero _).symm)
   let T: AddSubgroup A :=
    { carrier := {x | ∃ n : ℕ,0 < n ∧ n • x = 0}
      zero_mem':=⟨1,Nat.one_pos,smul_zero 1⟩
      add_mem' := by
       rintro x y ⟨m,hm,hmx⟩ ⟨n,hn,hny⟩
       exact ⟨m*n,Nat.mul_pos hm hn,by
        rw [smul_add,mul_comm m n,mul_smul,hmx,smul_zero,mul_comm n m,mul_smul,hny,
         smul_zero,add_zero]⟩
      neg_mem' := by rintro x ⟨n,hn,hnx⟩; exact ⟨n,hn,by rw [smul_neg,hnx,neg_zero]⟩ }
   let pair: BT (DualNumber ℤ) (dam A) EQ.A →+ TensorProduct ℤ A ℚ:=qk (amk (fun x=>amk (fun
       q=>tmul ℤ x q)
       (tmul_add x))
      (fun x1 x₂=>axt fun q=>add_tmul x1 x₂ q))
     (fun r x q=>TensorProduct.smul_tmul r.fst x q)
   have htp: tmul ℤ a (1: ℚ)=0:=(congrArg pair ht0).trans (map_zero pair); by_contra hnot
   have hbar_ne: (agm a: A ⧸ T)≠0:=fun h0=>hnot ((eq_zero_iff a).1 h0)
   have htf: ∀ (n: ℕ) (z: A ⧸ T),0<n→n•z=0→z=0 := by
    intro n z hn hnz; obtain ⟨x,rfl⟩:=ags z; obtain ⟨m,hm,hmn⟩:=(eq_zero_iff (n•x)).1 hnz
    exact (eq_zero_iff x).2 ⟨m*n,Nat.mul_pos hm hn,by rwa [mul_smul]⟩
   have hbaer: Baer ℤ ℚ:=fun I ph=>by
    obtain ⟨d,hd⟩:=principal I; by_cases hd0: d=0
    · refine ⟨0,fun x hx => ?_⟩
      have hx0: x=0 := by rw [hd,hd0] at hx; obtain ⟨c,rfl⟩:=mss.1 hx; exact zero_mul c
      have: (⟨x,hx⟩: I)=0:=sxt hx0; rw [this,map_zero]; rfl
    · have hdI: d∈I:=hd ▸ iss rfl; let q₀: ℚ:=ph ⟨d,hdI⟩ / (d: ℚ)
      refine ⟨{ toFun := fun k => (k : ℚ) * q₀
                map_add':=fun k1 k2=>by push_cast; ring
                map_smul':=fun r k=>by dsimp; rw [Int.cast_mul,mul_assoc,zsmul_eq_mul] },?_⟩
      intro x hx; obtain ⟨c,rfl⟩:=mss.1 (hd ▸ hx)
      have hcd: (⟨d*c,hx⟩: I)=c•⟨d,hdI⟩:=sxt (mul_comm d c); rw [hcd,map_smul]
      have hdQ: (d: ℚ)≠0:=Int.cast_ne_zero.2 hd0
      change ((d*c: ℤ): ℚ)*(ph ⟨d,hdI⟩ / (d: ℚ))=(c: ℤ)•ph ⟨d,hdI⟩
      rw [cast_mul,zsmul_eq_mul,mul_comm (d: ℚ),mul_assoc,mul_div_cancel₀ _ hdQ]
   let: MIj ℤ ℚ:=hbaer.injective; let spanMap: ℤ →ₗ[ℤ] A ⧸ T :=
    { toFun := fun k => k • agm a
      map_add':=fun k1 k2=>add_smul k1 k2 _
      map_smul':=fun r k=>mul_smul r k _ }
   have hspan_inj: Injective spanMap := by
    intro k1 k2 hk; rw [← sub_eq_zero]; by_contra hne; let abar: A ⧸ T:=agm a
    have h0: (k1 - k2).natAbs•abar=0 := by
     have h1: (k1 - k2)•abar=0 := by rw [sub_smul,sub_eq_zero]; exact hk
     rcases natAbs_eq (k1 - k2) with hpos | hneg
     · rw [← natCast_zsmul]; exact hpos ▸ h1
     · have: -((k1 - k2).natAbs: ℤ)•abar=0:=hneg ▸ h1; rw [neg_smul,neg_eq_zero] at this
       exact_mod_cast this
    exact hbar_ne (htf _ _ (Int.natAbs_pos.2 hne) h0)
   obtain ⟨ps,hps⟩:=mdu spanMap hspan_inj (castAddHom ℚ).toIntLinearMap
   let evQ: TensorProduct ℤ A ℚ →ₗ[ℤ] ℚ:=TensorProduct.lift
    { toFun := fun x =>
       { toFun := fun q => ps (agm x) * q
         map_add':=mul_add _
         map_smul':=fun k q=>by
          change _*((k: ℤ)•q)=(k: ℤ)•(_*q); rw [zsmul_eq_mul,zsmul_eq_mul,mul_left_comm] }
      map_add':=fun x1 x₂=>lxt fun q=>by
       change ps (agm (x1+x₂))*q=_
       rw [aga,map_add,add_mul]; rfl
      map_smul':=fun k x=>lxt fun q=>by
       change ps (agm (k•x))*q=k•(ps (agm x)*q)
       rw [QuotientAddGroup.mk_zsmul,map_zsmul,zsmul_eq_mul,zsmul_eq_mul,mul_assoc] }
   have hψa: ps (agm a)=1 := by simpa [spanMap] using hps 1
   have h10: (1: ℚ)=0 := by
    have h1: ps (agm a)*1=0:=(congrArg evQ htp).trans (map_zero evQ)
    rwa [hψa,one_mul] at h1
   exact one_ne_zero h10
 · intro htor z₁ z2 _
   have hall: ∀ z: BT (DualNumber ℤ) (dam A) EQ.A,z=0:=qi rfl (fun a q=>by
      obtain ⟨n,hn,hna⟩:=htor a
      have hq: q=n•(q / (n: ℚ)) := by
       have hnQ: (n: ℚ)≠0:=ncz.2 hn.ne'; simp [nsmul_eq_mul,mul_div_cancel₀ _ hnQ]
      have hsm: (n•(q / (n: ℚ)): EQ.A)=(n: DualNumber ℤ)•(q / (n: ℚ): EQ.A) := by
       change n•(q / (n: ℚ))=(n: ℤ)•(q / (n: ℚ)); simp
      rw [hq,hsm,← qa]
      have ha': op (n: DualNumber ℤ)•(a: dam A)=0 := by
       change ((n: ℤ)•a: A)=0; rwa [natCast_zsmul]
      rw [ha',qd])
     (fun x y hx hy=>by rw [hx,hy,add_zero])
   rw [hall z₁,hall z2]
private lemma kl {R : Type u} [CommRing R] (r : R) (E : LeftShortExact.{u} R) :
 TensorExact (crm (R ⧸ isp ({r} : Set R))) E ↔
  ∀ a: E.A, (∃ b: E.B, E.f a=r • b) → ∃ a': E.A, a=r • a' := by
 rw [txi]; let I:=isp ({r} : Set R)
 let rSub: ∀ X: ModuleCat.{u} R, Submodule R X:=fun X=>range (lsmul R X r)
 let toQ: ∀ X: ModuleCat.{u} R, BT R (crm (R ⧸ I)) X →+ (X ⧸ rSub X):=fun X =>
  qk (M:=crm (R:=R) (R ⧸ I)) (N:=X) (agl I.toAddSubgroup (amk (fun s: R=>amk
      (fun x: X=>(smk (s•x): X ⧸ rSub X))
      (fun x1 x₂=>congrArg (mkQ (rSub X)) (smul_add s x1 x₂)))
     (fun s1 s2=>axt fun x=>congrArg (mkQ (rSub X)) (add_smul s1 s2 x)))
    fun s hs=>axt fun x=>by
     obtain ⟨t,rfl⟩:=mss.1 hs; exact (sez _).2 ⟨t•x,(mul_smul r t x).symm⟩)
   (fun c q x=>by
    obtain ⟨s,rfl⟩:=qms q; change smk ((c*s)•x)=smk (s•(c•x))
    rw [mul_comm c s,mul_smul])
 let fromQ: ∀ X: ModuleCat.{u} R, (X ⧸ rSub X) →+ BT R (crm (R ⧸ I)) X:=fun X =>
  agl (rSub X).toAddSubgroup (amk (fun x=>balancedTmul R (M:=crm (R ⧸ I)) (qmk I 1) x)
    (qc (M:=crm (R ⧸ I)) _))
   (by
    rintro _ ⟨x,rfl⟩; exact (qa (M:=crm (R:=R) (R ⧸ I)) r (qmk I 1) x).symm.trans (by
      have h0: (r•qmk I (1: R): R ⧸ I)=0:=qez.2 (by
        change r*1∈I; rw [mul_one]; exact iss rfl)
      exact (congrArg (balancedTmul R (M:=crm (R:=R) (R ⧸ I)) · x) h0).trans (qd x)))
 have hli: ∀ (X: ModuleCat.{u} R) z, fromQ X (toQ X z)=z:=fun X =>
  qi (by rw [map_zero,map_zero]) (fun q x=>by
    obtain ⟨s,rfl⟩:=qms q; exact (qa (M:=crm (R:=R) (R ⧸ I)) s (qmk I 1) x).symm.trans
     (congrArg (balancedTmul R (M:=crm (R:=R) (R ⧸ I)) · x) (congrArg (qmk I) (mul_one s))))
   (fun x y hx hy=>by rw [map_add,map_add,hx,hy])
 have hri: ∀ (X: ModuleCat.{u} R) w, toQ X (fromQ X w)=w:=fun X w => by
  obtain ⟨x,rfl⟩:=mkQ_surjective _ w
  change smk ((1: R)•x)=smk x; rw [one_smul]
 have hnat: ∀ z, toQ E.B (balancedLTensor _ E.f.hom z)=mapQ (rSub E.A) (rSub E.B) E.f.hom
   (by rintro _ ⟨a,rfl⟩; exact ⟨E.f a,(E.f.hom.map_smul r a).symm⟩) (toQ E.A z) :=
  qi (by simp only [map_zero]) (fun q a=>by
    obtain ⟨s,rfl⟩:=qms q
    change smk (s•E.f a)=smk (E.f (s•a)); rw [map_smul])
   (fun x y hx hy=>by rw [map_add,map_add,map_add,map_add,hx,hy])
 constructor
 · intro hinj a ⟨b,hb⟩
   have h0: balancedLTensor _ E.f.hom (fromQ E.A (smk a))=0 := by
    rw [← hli E.B (balancedLTensor _ E.f.hom _),hnat,hri]
    have hq0: (smk (E.f a): E.B ⧸ rSub E.B)=0:=(sez _).2 ⟨b,hb.symm⟩
    change fromQ E.B (smk (E.f a))=0; rw [hq0,map_zero]
   have ha0: (smk a: E.A ⧸ rSub E.A)=0 := by
    rw [← hri E.A (smk a),hinj (h0.trans (map_zero _).symm),map_zero]
   obtain ⟨a',ha'⟩:=(sez _).1 ha0; exact ⟨a',ha'.symm⟩
 · intro hcond z₁ z2 hz; apply sub_eq_zero.1
   obtain ⟨a,ha⟩:=mkQ_surjective _ (toQ E.A (z₁ - z2))
   have hfb: (smk (E.f a): E.B ⧸ rSub E.B)=0 := by
    have h1: toQ E.B (balancedLTensor _ E.f.hom (z₁ - z2))=0 := by
     rw [map_sub,hz,sub_self,map_zero]
    rwa [hnat,← ha] at h1
   obtain ⟨b,hb⟩:=(sez _).1 hfb; obtain ⟨a',rfl⟩:=hcond a ⟨b,hb.symm⟩
   have hq0: toQ E.A (z₁ - z2)=0:=ha ▸ (sez _).2 ⟨a',rfl⟩; rw [← hli E.A (z₁ - z2),hq0,map_zero]

private lemma nc2 : crm (R := ℤ) (ZMod 4) ∉
  leftOrth (rightOrth ({crm (R := ℤ) (ZMod 2)} : Set (ModuleCat.{0} ℤᵐᵒᵖ))) ∧
 crm (R := ℤ) (ZMod 2) ∉
  leftOrth (rightOrth ({crm (R := ℤ) (ZMod 4)} : Set (ModuleCat.{0} ℤᵐᵒᵖ))) := by
 have hzmod_tex: ∀ (m: ℕ) [NeZero m] (E: LeftShortExact.{0} ℤ),TensorExact (crm (R:=
   ℤ) (ZMod m)) E ↔
   ∀ a: E.A,(∃ b: E.B,E.f a=m•b)→∃ a': E.A,a=m•a':=fun m _ E=>by
  let Im:=isp ({(m: ℤ)}: Set ℤ)
  let ph: ℤ ⧸ Im →+ ZMod m:=agl Im.toAddSubgroup (Int.castRingHom (ZMod m)).toAddMonoidHom
   fun z hz=>by obtain ⟨t,rfl⟩:=mss.1 hz; simp
  have hbij: Bijective ph:=⟨(injective_iff_map_eq_zero _).2 fun q hq=>by
   obtain ⟨z,rfl⟩:=qms q; exact qez.2 (mss.2 ((izz z m).1 hq)),
   fun a=>⟨qmk Im a.val,(Int.cast_natCast a.val).trans (ZMod.natCast_zmod_val a)⟩⟩
  let M1:=crm (R:=ℤ) (ℤ ⧸ Im); let M₂:=crm (R:=ℤ) (ZMod m)
  let:=M1.isModule; let:=M₂.isModule; let φL: ↥M1 →ₗ[ℤᵐᵒᵖ] ↥M₂ :=
   { toFun := ph,map_add' := ph.map_add
     map_smul':=fun r q=>by
      obtain ⟨z,rfl⟩:=qms q; have hl: ph (qmk Im (unop r*z))=((unop r*z: ℤ): ZMod m):=rfl
      have hr: @HSMul.hSMul ℤᵐᵒᵖ ↥M₂ ↥M₂ (@instHSMul _ _ M₂.isModule.toSMul) r (ph (qmk Im z)) =
       ((unop r: ℤ): ZMod m)*(z: ZMod m) := by
       change ((unop r: ℤ)•(z: ZMod m))=_; rw [zsmul_eq_mul]
      exact hl.trans (by push_cast; exact hr.symm) }
  let iso: M1 ≅ M₂:=@LinearEquiv.toModuleIso ℤᵐᵒᵖ _ ↥M1 ↥M₂ _ _
   M1.isModule M₂.isModule (obij φL hbij)
  have hcast: ∀ (X: ModuleCat.{0} ℤ) (x: X),
   @HSMul.hSMul ℤ ↥X ↥X (@instHSMul ℤ ↥X X.isModule.toSMul) (m: ℤ) x=m•x :=
   fun X x=>by
    rw [show @HSMul.hSMul ℤ ↥X ↥X (@instHSMul ℤ ↥X X.isModule.toSMul) (m: ℤ) x =
     ((m: ℕ): ℤ)•x from sbl X.isModule (AddCommGroup.toIntModule ↥X) ▸ rfl]
    exact natCast_zsmul x m
  refine ⟨fun h a ⟨b,hb⟩ => by
   obtain ⟨a',ha'⟩:=(kl (m: ℤ) E).1 (zw iso.symm h) a ⟨b,hb.trans (hcast E.B b).symm⟩
   exact ⟨a',ha'.trans (hcast E.A a')⟩,
   fun h=>zw iso ((kl (m: ℤ) E).2 fun a ⟨b,hb⟩ => by
     obtain ⟨a',ha'⟩:=h a ⟨b,hb.trans (hcast E.B b)⟩; exact ⟨a',ha'.trans (hcast E.A a').symm⟩)⟩
 refine ⟨?_,?_⟩
 · let f₂₂: mco ℤ (ZMod 4) ⟶ mco ℤ (ZMod 8 × ZMod 2) :=
    moh (AddMonoidHom.toIntLinearMap
     { toFun := fun a : ZMod 4 => (((2 * a.val : ℕ) : ZMod 8),((a.val : ℕ) : ZMod 2))
       map_zero' := by simp
       map_add':=fun a b=>by
        refine Prod.ext ?_ ?_
        · rw [val_add]; have h:=div_add_mod (a.val+b.val) 4
          have h8: ((2*((a.val+b.val) % 4): ℕ): ZMod 8) =
           ((2*(a.val+b.val): ℕ): ZMod 8) := by
           apply (ZMod.natCast_eq_natCast_iff' _ _ 8).2
           omega
          rw [h8,Nat.mul_add]; push_cast; rfl
        · rw [val_add]; have h2: (((a.val+b.val) % 4: ℕ): ZMod 2) =
           ((a.val+b.val: ℕ): ZMod 2) := by
           apply (ZMod.natCast_eq_natCast_iff' _ _ 2).2; omega
          rw [h2]; push_cast; rfl })
   have hf₂₂: Injective f₂₂.hom:=fun (a: ZMod 4) (b: ZMod 4) h=>by
    have h1: ((2*a.val: ℕ): ZMod 8)=((2*b.val: ℕ): ZMod 8):=congrArg Prod.fst h
    have hmod:=(ZMod.natCast_eq_natCast_iff' _ _ 8).1 h1; have ha: a.val<4:=a.val_lt
    have hb: b.val<4:=b.val_lt; exact ZMod.val_injective 4 (by omega)
   let E₂₂:=qv f₂₂ hf₂₂
   have h2: E₂₂∈rightOrth ({crm (R := ℤ) (ZMod 2)}: Set _) := by
    rintro _ rfl; refine (hzmod_tex 2 E₂₂).2 fun (a: ZMod 4) ⟨(b: ZMod 8 × ZMod 2),hb⟩ => ?_
    have h2snd: ((ZMod.val a: ℕ): ZMod 2)=0 := by
     have h0: 2•b.2=((ZMod.val a: ℕ): ZMod 2):=(congrArg Prod.snd hb).symm
     rw [← h0,nsmul_eq_mul]; change (0: ZMod 2)*b.2=0; exact zero_mul _
    have hd: 2∣a.val:=(nze a.val 2).1 h2snd; obtain ⟨k,hk⟩:=hd
    exact ⟨(k: ZMod 4),by
     rw [← nzv a,hk]; change ((2*k: ℕ): ZMod 4)=(2: ℕ)•(k: ZMod 4)
     rw [nsmul_eq_mul]; push_cast; rfl⟩
   intro hmem; obtain ⟨a',ha'⟩:=(hzmod_tex 4 E₂₂).1 (hmem E₂₂ h2) (2: ZMod 4) ⟨(1,0),Prod.ext (by
      have hv: (2: ZMod 4).val=2:=rfl
      change ((2*(2: ZMod 4).val: ℕ): ZMod 8)=4•(1: ZMod 8); rw [hv]; rfl)
     (by
      have hv: (2: ZMod 4).val=2:=rfl
      change (((2: ZMod 4).val: ℕ): ZMod 2)=4•(0: ZMod 2); rw [hv]; rfl)⟩
   have h20: (2: ZMod 4)=0:=ha'.trans
    (let a0: ZMod 4:=a'; (nsmul_eq_mul 4 a0).trans (zero_mul a0))
   have h2ne: (2: ZMod 4)≠0:=fun h=>by have h1: (2: ℕ)=0:=congrArg ZMod.val h; omega
   exact h2ne h20
 · let f₂₁: mco ℤ (ZMod 2) ⟶ mco ℤ (ZMod 4) :=
    moh (AddMonoidHom.toIntLinearMap
     { toFun := fun a => ((2 * a.val : ℕ) : ZMod 4)
       map_zero' := by simp
       map_add':=fun (a b: ZMod 2)=>by
        rw [val_add]; have h4: ((2*((a.val+b.val) % 2): ℕ): ZMod 4) =
         ((2*(a.val+b.val): ℕ): ZMod 4) := by
         apply (ZMod.natCast_eq_natCast_iff' _ _ 4).2; omega
        rw [h4]; push_cast; ring })
   have hf₂₁: Injective f₂₁.hom:=fun (a b: ZMod 2) h=>by
    have hmod:=(ZMod.natCast_eq_natCast_iff' (2*a.val) (2*b.val) 4).1 h
    have ha:=a.val_lt; have hb:=b.val_lt; exact ZMod.val_injective 2 (by omega)
   let E₂₁:=qv f₂₁ hf₂₁
   have h4: E₂₁∈rightOrth ({crm (R := ℤ) (ZMod 4)}: Set _) := by
    rintro _ rfl; refine (hzmod_tex 4 E₂₁).2 fun (a: ZMod 2) ⟨(b: ZMod 4),hb⟩ => ?_
    have h0: ((2*ZMod.val a: ℕ): ZMod 4)=0 :=
     (show ((2*ZMod.val a: ℕ): ZMod 4)=4•b from hb).trans
      (by rw [nsmul_eq_mul]; exact zero_mul b)
    have hd: 4∣2*a.val:=(nze _ 4).1 h0; have ha:=a.val_lt; have ha0: a.val=0 := by omega
    exact ⟨(0: ZMod 2),by rw [← nzv a,ha0]; rfl⟩
   intro hmem
   obtain ⟨a',ha'⟩:=(hzmod_tex 2 E₂₁).1 (hmem E₂₁ h4) (1: ZMod 2) ⟨(1: ZMod 4),by
     change ((2*(1: ZMod 2).val: ℕ): ZMod 4)=2•(1: ZMod 4); rfl⟩
   have h10: (1: ZMod 2)=0:=ha'.trans
    (let a0: ZMod 2:=a'; (nsmul_eq_mul 2 a0).trans (zero_mul a0))
   exact one_ne_zero h10

/-- **Theorem C3 (Non-Definability and Sharp Failure of Products, Singleton Powers, Double
Character, Ordinary Extensions, Submodules, and Quotients)**:
(1) over `DualNumber ℤ`, `leftOrth (rightOrth primeFieldDualClass)` contains every factor `ℤ/pℤ`
    yet excludes the product `∏_p ℤ/pℤ`;
(2) over `DualNumber ℤ`, `leftOrth (rightOrth {pruferTwoDualMod})` fails closure under countable
    powers `M^ℕ` of a single module;
(3) over `DualNumber ℤ`, the direct sum `W = ⨁_p ℤ/pℤ` lies in
    `leftOrth (rightOrth primeFieldDualClass)` while its double character `W⁺⁺` does not (so the
    converse of pure-embedding reflection `W⁺⁺ ∈ ⊥(𝒜⊥) → W ∈ ⊥(𝒜⊥)` fails);
(4) over `ℤ`, `leftOrth (rightOrth {ℤ/2ℤ})` excludes the extension `ℤ/4ℤ`, and
    `leftOrth (rightOrth {ℤ/4ℤ})` excludes both the submodule `2(ℤ/4ℤ) ≅ ℤ/2ℤ` and the quotient
    `(ℤ/4ℤ)/2(ℤ/4ℤ) ≅ ℤ/2ℤ`. -/
theorem galoisClosure_mod_non_closures :
    (primeFieldProdDualMod ∉ leftOrth (rightOrth primeFieldDualClass)) ∧
    (ModuleCat.of (DualNumber ℤ)ᵐᵒᵖ (ℕ → pruferTwoDualMod) ∉
      leftOrth (rightOrth ({pruferTwoDualMod} : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ)))) ∧
    (∃ W : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ,
      W ∈ leftOrth (rightOrth primeFieldDualClass) ∧
      leftCharMod (rightCharMod W) ∉ leftOrth (rightOrth primeFieldDualClass)) ∧
    (commRightMod (R := ℤ) (ZMod 4) ∉
        leftOrth (rightOrth ({commRightMod (R := ℤ) (ZMod 2)} : Set (ModuleCat.{0} ℤᵐᵒᵖ))) ∧
      commRightMod (R := ℤ) (ZMod 2) ∉
        leftOrth (rightOrth ({commRightMod (R := ℤ) (ZMod 4)} : Set (ModuleCat.{0} ℤᵐᵒᵖ)))) := by
 obtain ⟨EQ,hEℚ⟩:=kk
 have hEℚ_pf: EQ∈rightOrth primeFieldDualClass := by
  rintro _ ⟨p,rfl⟩; exact (hEℚ (ZMod p.1)).2 fun a=>⟨p.1,p.2.pos,by simp⟩
 have hprod: primeFieldProdDualMod ∉ leftOrth (rightOrth pfc) := by
  intro hmem; obtain ⟨n,hn,hna⟩:=(hEℚ _).1 (hmem EQ hEℚ_pf) (fun _=>1)
  obtain ⟨p,hgt,hp⟩:=Nat.exists_infinite_primes (n+1)
  have hcoord: (n: ZMod p)=0 := by
   simpa using congrArg (fun g: ∀ q : {q: ℕ // NPr q},ZMod q.1=>g ⟨p,hp⟩) hna
  have hdvd: p ∣ n:=(nze n p).1 hcoord
  exact Nat.not_le_of_gt (lt_of_lt_of_le (Nat.lt_succ_self n) hgt) (Nat.le_of_dvd hn hdvd)
 have hpow: mco (DualNumber ℤ)ᵐᵒᵖ (ℕ→ptd) ∉
  leftOrth (rightOrth ({ptd} : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ))) := by
  have hEℚ_pr: EQ∈rightOrth ({ptd} : Set _) := by
   rintro _ rfl; refine (hEℚ _).2 fun a => ?_
   obtain ⟨k,hk⟩:=a.2; exact ⟨2 ^ k,Nat.pos_of_ne_zero (pow_ne_zero k (by omega)),sxt hk⟩
  intro hmem; let A := ℕ→pruferTwoSubgroup
  have htex: TensorExact (dam A) EQ:=zw (LinearEquiv.toModuleIso (letI:=(dam A).isModule
    ({ toFun := id, invFun := id, map_add' := fun _ _ => rfl
       map_smul':=fun _ _=>rfl, left_inv:=fun _=>rfl, right_inv:=fun _=>rfl } :
     (mco (DualNumber ℤ)ᵐᵒᵖ (ℕ→ptd): Type) ≃ₗ[(DualNumber ℤ)ᵐᵒᵖ] ↥(dam A))))
    (hmem EQ hEℚ_pr)
  let seq: A:=fun k =>
   ⟨agm ((1: ℚ) / (2 ^ (k+1): ℕ)), ⟨k+1, by
     change agm ((2 ^ (k+1): ℕ)•((1: ℚ) / (2 ^ (k+1): ℕ)))=0
     have h1: (2 ^ (k+1): ℕ)•((1: ℚ) / (2 ^ (k+1): ℕ))=(1: ℚ) := by
      have hne: ((2 ^ (k+1): ℕ): ℚ) ≠ 0 := by positivity
      simp [nsmul_eq_mul]
     rw [h1]; exact AddCircle.coe_period (1: ℚ)⟩⟩
  obtain ⟨n,hn,hns⟩:=(hEℚ A).1 htex seq
  have hlt: n < 2 ^ (n+1):=lt_trans (Nat.lt_succ_self n) (Nat.lt_two_pow_self)
  have hcoord: (n: ℕ)•(agm ((1: ℚ) / (2 ^ (n+1): ℕ)) :
   AddCircle (1: ℚ))=0 :=
   congrArg sbv (congrArg (fun g: A=>g n) hns)
  have hmemZ: ((n: ℚ) / (2 ^ (n+1): ℕ))∈AddSubgroup.zmultiples (1: ℚ) := by
   refine (AddCircle.coe_eq_zero_iff (1: ℚ)).1 ?_
   rw [div_eq_mul_inv]; simpa [nsmul_eq_mul] using hcoord
  obtain ⟨z,hz⟩:=hmemZ; simp only [zsmul_eq_mul,mul_one] at hz
  have hpos: (0: ℚ) < (n: ℚ) / (2 ^ (n+1): ℕ) := by positivity
  have hlt1: (n: ℚ) / (2 ^ (n+1): ℕ) < 1 :=
   (div_lt_one (by positivity)).2 (by exact_mod_cast hlt)
  rw [← hz] at hpos hlt1; have hz1: (0: ℤ) < z := by exact_mod_cast hpos
  have hz2: z < (1: ℤ) := by exact_mod_cast hlt1
  omega
 have hdd: ∃ W: ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ, W∈leftOrth (rightOrth pfc) ∧
  lcm0 (rcm W) ∉ leftOrth (rightOrth pfc) := by
  let idx := {p: ℕ // NPr p}; let F: idx→ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ := fun p=>dam (ZMod p.1)
  let W:=mco (DualNumber ℤ)ᵐᵒᵖ (⨁ p: idx, ↥(F p)); have hcol:=wo (rightOrth pfc)
  have hW: W∈leftOrth (rightOrth pfc):=zs hcol F fun p=>qw pfc ⟨p,rfl⟩
  refine ⟨W,hW,fun hWdd => ?_⟩
  classical
  let Wdd:=lcm0 (rcm W); let eqvAug: (Wdd: Type) ≃ₗ[(DualNumber ℤ)ᵐᵒᵖ] dam Wdd :=
   letI:=(dam Wdd).isModule
   { toFun := id, invFun := id, map_add' := fun _ _ => rfl
     map_smul':=fun r (Ph: LCC (DualNumber ℤ) (rcm W)) =>
      (dxt _ _ fun (ch: RCC (DualNumber ℤ) W) => by
       have u3: (unop r)•ch=(unop r).fst•ch:=dxt _ _ fun (w : ⨁ p: idx, ↥(F p)) => by
         have hw: r•w=(unop r).fst•w:=dio w
          (by rw [smul_zero,smul_zero])
          (fun p a => by
           change r•lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a=(unop r).fst •
             lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a
           rw [← LinearMap.map_smul,← map_zsmul]; rfl)
          (fun x y hx hy => by
           change r•(x+y)=(unop r).fst•(x+y); rw [smul_add,smul_add,hx,hy])
         change ch (r•w)=((unop r).fst•ch) w; rw [hw,map_zsmul]; rfl
       change Ph ((unop r)•ch)=((unop r).fst•Ph) ch; rw [u3,map_zsmul]; rfl :
       r•Ph=(unop r).fst•Ph)
     left_inv:=fun _=>rfl, right_inv:=fun _=>rfl }
  have htex: TensorExact (dam Wdd) EQ:=zw eqvAug.toModuleIso (hWdd EQ hEℚ_pf)
  have htor:=(hEℚ Wdd).1 htex; let finSub: AddSubgroup (rcm W) :=
   { carrier := {ch | Set.Finite {p : idx |
      ∃ a: ZMod p.1,(ch: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a) ≠ 0}}
     zero_mem':=Set.finite_empty.subset fun _ ⟨_,h⟩=>h rfl
     add_mem':=fun {χ₁ χ₂} h₁ h₂=>(h₁.union h₂).subset fun p hp => by
      obtain ⟨a,ha⟩:=hp; by_contra hnot
      have h1: (χ₁: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a)=0 :=
       Classical.not_not.1 fun h=>hnot (Or.inl ⟨a,h⟩)
      have h2: (χ₂: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a)=0 :=
       Classical.not_not.1 fun h=>hnot (Or.inr ⟨a,h⟩)
      exact ha ((show (χ₁: RCC (DualNumber ℤ) W) _+(χ₂: RCC (DualNumber ℤ) W) _ = 0 by
        rw [h1,h2,add_zero]))
     neg_mem':=fun {ch} h=>h.subset fun p hp =>
      let ⟨a,ha⟩:=hp
      ⟨a,fun h0=>ha (neg_eq_zero.2 h0)⟩ }
  let Q₀:=(rcm W: Type) ⧸ finSub
  let χp: ∀ p: idx, ZMod p.1 →+ AddCircle (1: ℚ):=fun p =>
   { toFun := fun a => agm ((a.val : ℚ) / (p.1 : ℚ))
     map_zero' := by simp only [ZMod.val_zero,Nat.cast_zero,zero_div,AddCircle.coe_zero]
     map_add':=fun a b => by
      have: NeZero p.1:=⟨p.2.ne_zero⟩; have hp0: (p.1: ℚ) ≠ 0:=ncz.2 p.2.ne_zero
      have hmod: ((a+b).val: ℤ)=(a.val: ℤ)+(b.val: ℤ) -
       (p.1: ℤ)*(((a.val+b.val) / p.1: ℕ): ℤ) := by
       rw [val_add]; have:=div_add_mod (a.val+b.val) p.1; omega
      rw [← aga,← sub_eq_zero,← QuotientAddGroup.mk_sub]
      apply (AddCircle.coe_eq_zero_iff (1: ℚ)).2
      refine ⟨-((a.val+b.val) / p.1: ℕ),?_⟩
      have hq: (((a+b).val: ℚ) - ((a.val: ℚ)+(b.val: ℚ))) / (p.1: ℚ) =
       -(((a.val+b.val) / p.1: ℕ): ℚ) := by
       rw [div_eq_iff hp0]; have hmodQ: ((a+b).val: ℚ)=(a.val: ℚ)+(b.val: ℚ) -
        (p.1: ℚ)*(((a.val+b.val) / p.1: ℕ): ℚ) := by exact_mod_cast hmod
       linarith
      simp only [zsmul_eq_mul,mul_one,Int.cast_neg,cast_natCast]
      linarith [show ((a+b).val: ℚ) / p.1 - (a.val / p.1+b.val / p.1) =
       (((a+b).val: ℚ) - (a.val+b.val)) / p.1 by ring] }
  let χ₁: rcm W:=toAddMonoid χp
  have hχ₁_ne: (agm χ₁: Q₀) ≠ 0 := by
   intro h0; have hfin: finSub.carrier χ₁:=(eq_zero_iff χ₁).1 h0
   have hinf: (Set.univ: Set idx).Infinite := by
    intro hfu
    exact (Set.infinite_of_not_bddAbove fun ⟨N,hN⟩ =>
      let ⟨_,hq1,hq2⟩:=Nat.exists_infinite_primes (N+1)
      absurd (hN hq2) (by omega)) ((hfu.image sbv).subset
     fun p hp=>⟨⟨p,hp⟩, Set.mem_univ _, rfl⟩)
   refine hinf (hfin.subset fun p _=>⟨1,?_⟩)
   have hval: (1: ZMod p.1).val=1 := by have: Fact (1 < p.1):=⟨p.2.one_lt⟩; exact val_one p.1
   have hχ1: (χ₁: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p (1: ZMod
     p.1))=agm (((1: ZMod p.1).val: ℚ) / (p.1: ℚ)):=tao χp p (1: ZMod p.1)
   rw [hχ1]; rw [hval]; intro hz; obtain ⟨z,hz'⟩:=(AddCircle.coe_eq_zero_iff (1: ℚ)).1 hz
   simp only [zsmul_eq_mul,mul_one,Nat.cast_one] at hz'
   have hpq: (0: ℚ) < (p.1: ℚ):=Nat.cast_pos.2 p.2.pos
   have hpos: (0: ℚ) < 1 / (p.1: ℚ):=one_div_pos.2 hpq
   have hlt1: (1: ℚ) / (p.1: ℚ) < 1:=(div_lt_one hpq).2 (by exact_mod_cast p.2.one_lt)
   rw [← hz'] at hpos hlt1; have: (0: ℤ) < z := by exact_mod_cast hpos
   have: z < (1: ℤ) := by exact_mod_cast hlt1
   omega
  have hQ₀_div: ∀ (n: ℕ) (q: Q₀), 0 < n→∃ q': Q₀, n•q'=q := by
   intro n q hn; obtain ⟨ch,rfl⟩:=ags q; let c8: W →+ AddCircle (1: ℚ):=ch
   let fc: ∀ p: idx, ↥(F p) →+ AddCircle (1: ℚ):=fun p =>
    if p.1 ∣ n then 0
    else
     letI: Fact p.1.Prime:=⟨p.2⟩; let lf:=lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p
     amk (fun a: ZMod p.1=>c8 (lf ((n: ZMod p.1)⁻¹ * a: ZMod p.1))) fun (a b: ZMod p.1) => by
       have h1: (((n: ZMod p.1)⁻¹ * (a+b): ZMod p.1): ↥(F p)) =
        (((n: ZMod p.1)⁻¹ * a: ZMod p.1): ↥(F p)) +
         (((n: ZMod p.1)⁻¹ * b: ZMod p.1): ↥(F p)):=mul_add _ a b
       refine (congrArg (fun t=>c8 (lf t)) h1).trans ?_
       exact (congrArg c8 (lf.map_add ((n: ZMod p.1)⁻¹ * a: ZMod p.1)
        ((n: ZMod p.1)⁻¹ * b: ZMod p.1))).trans (c8.map_add _ _)
   let c9: rcm W:=toAddMonoid fc; refine ⟨agm c9,?_⟩; apply QuotientAddGroup.eq.2
   have hfin_dvd : {p: idx | p.1 ∣ n}.Finite := by
    refine (n.primeFactors.finite_toSet.preimage (fun _ _ _ _ h=>sxt h)).subset fun p hp =>
      mpf.2 ⟨p.2,hp,hn.ne'⟩
   refine hfin_dvd.subset fun p ⟨a,ha⟩ => ?_
   by_contra hnd; apply ha
   have: Fact p.1.Prime:=⟨p.2⟩; have hn0: (n: ZMod p.1) ≠ 0:=fun h0=>hnd ((nze n p.1).1 h0)
   have hval: (c9: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>
     ↥(F j)) p a)=(ch: RCC (DualNumber ℤ) W)
     (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p (((n: ZMod p.1)⁻¹ * a: ZMod p.1))) := by
    have h0: toAddMonoid fc (DirectSum.of (fun j=>↥(F j)) p a)=fc p a:=tao fc p a
    have hd: ∀ (d1 d2: DecidableEq idx), @DirectSum.of idx (fun j=>↥(F j)) _ d1 p a =
      @DirectSum.of idx (fun j=>↥(F j)) _ d2 p a :=
     fun d1 d2=>sbl d1 d2 ▸ rfl
    have hfi: fc p a=c8 (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p
     (((n: ZMod p.1)⁻¹ * a: ZMod p.1))) := by
     have hnd': ¬ p.1 ∣ n:=hnd; dsimp only [fc]; rw [if_neg hnd']; rfl
    exact (congrArg (toAddMonoid fc) (hd _ _)).trans (h0.trans hfi)
   have hlhs: (-(n•c9)+ch: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a) =
    -(n•(c9: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a)) +
    (ch: RCC (DualNumber ℤ) W) (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a):=rfl
   rw [hlhs,hval]; have hns: n•c8 (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>
     ↥(F j)) p ((n: ZMod p.1)⁻¹ * a)) =
    c8 (lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p a) := by
    let lfp:=lof (DualNumber ℤ)ᵐᵒᵖ idx (fun j=>↥(F j)) p
    have hn1: n•(((n: ZMod p.1)⁻¹ * a: ZMod p.1): ↥(F p))=(a: ↥(F p)) := by
     have hni: (n: ZMod p.1)*(n: ZMod p.1)⁻¹ = 1:=mul_inv_of_unit _
      ((isUnit_iff_coprime n p.1).2 (p.2.coprime_iff_not_dvd.2 hnd).symm)
     rw [nsmul_eq_mul,← mul_assoc,hni,one_mul]
    exact (map_nsmul c8 n _).symm.trans
     ((congrArg c8 (map_nsmul lfp n _).symm).trans (congrArg (fun t=>c8 (lfp t)) hn1))
   exact neg_add_eq_zero.2 hns
  obtain ⟨c,hc⟩:=ecz hχ₁_ne; let Ph: Wdd:=AddMonoidHom.comp c (agk finSub)
  obtain ⟨n,hn,hnΦ⟩:=htor Ph; obtain ⟨q',hq'⟩:=hQ₀_div n (agm χ₁) hn
  obtain ⟨c9,hχ'⟩:=ags q'; refine hc (by
   rw [← hq',map_nsmul,← hχ']; exact congrArg (fun ps: LCC (DualNumber ℤ) (rcm W)=>ps c9) hnΦ)
 exact ⟨hprod,hpow,hdd,nc2⟩

/-! ## Section 4: Sharp Truncated-Polynomial Dichotomy and Minimum Ring Cardinality `|R| = 8` -/

/-- A unital associative ring `R : Type u` satisfies the colimit-closure equality when
`leftOrth (rightOrth 𝒜) = colimitClosure 𝒜` holds for every class `𝒜` of right `R`-modules. -/
def ColimitClosureHolds (R : Type u) [Ring R] : Prop :=
  ∀ 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ), leftOrth (rightOrth 𝒜) = colimitClosure 𝒜

/-- A unital associative ring `R` is von Neumann regular if every `r : R` satisfies `r * s * r = r`
for some `s : R`. -/
def IsVonNeumannRegularRing (R : Type u) [Ring R] : Prop :=
  ∀ r : R, ∃ s : R, r * s * r = r

/-- The `(d + 1)`-dimensional local commutative `k`-algebra `k ⊕ k^d` with square-zero maximal
ideal `k^d`, isomorphic to `k[x₁, …, x_d]/(x₁, …, x_d)²`. -/
abbrev TruncPoly (k : Type u) [Field k] (d : ℕ) : Type u :=
  TrivSqZeroExt k (Fin d → k)
open Mathoverflow424900 renaming ColimitClosureHolds -> CCH, IsVonNeumannRegularRing -> VNR,
  TruncPoly -> TPl
private lemma km {R : Type u} [Ring R] (hvnr : VNR R) : ∀ (m : ℕ) (gen : Fin m → R),
  ∃ e : R, e * e = e ∧ ssp R (Set.range gen) = ssp R ({e} : Set R)
 | 0, gen => ⟨0, mul_zero 0, by simp [Set.range_eq_empty]⟩
 | m + 1, gen => by
  obtain ⟨e, he, hspan⟩:=km hvnr m (fun i=>gen i.castSucc)
  let r:=gen (Fin.last m); let r':=r - r * e; obtain ⟨s, hs⟩:=hvnr r'; let f:=s * r'
  have hf: f * f=f := by dsimp [f]; rw [mul_assoc,← mul_assoc r' s r',hs]
  have hfe: f * e=0 := by
   dsimp [f,r']; rw [mul_assoc,sub_mul,mul_assoc r e e,he,sub_self,mul_zero]
  have hrf: r'=r'*f := by dsimp [f]; rw [← mul_assoc,hs]
  let g:=e+f - e*f
  have hge: g*e=e := by
   dsimp [g]; rw [sub_mul,add_mul,he,hfe,add_zero,mul_assoc,hfe,mul_zero,sub_zero]
  have hgf: g*(f - e*f)=f - e*f := by
   dsimp [g]; have hfef: f*(e*f)=0 := by rw [← mul_assoc,hfe,zero_mul]
   have heff: e*f*f=e*f := by rw [mul_assoc,hf]
   have hefef: e*f*(e*f)=0 := by rw [mul_assoc,hfef,mul_zero]
   have h1: (f - e*f)*(f - e*f)=f - e*f := by
    rw [mul_sub,sub_mul,sub_mul,hf,heff,hfef,hefef,sub_zero,sub_zero]
   have h2: e*(f - e*f)=0 := by rw [mul_sub,← mul_assoc e e f,he,sub_self]
   have hsub: e+f - e*f=e+(f - e*f):=add_sub_assoc e f _
   rw [hsub,add_mul,h2,h1,zero_add]
  have hg: g*g=g := by
   have hsub: g=e+(f - e*f):=add_sub_assoc e f _
   calc g*g=g*(e+(f - e*f)):=congrArg (g * ·) hsub
     _=g*e+g*(f - e*f):=mul_add _ _ _
     _=e+(f - e*f) := by rw [hge,hgf]
     _=g:=hsub.symm
  refine ⟨g,hg,?_⟩; have hrange: Set.range gen =
   insert r (Set.range fun i: Fin m=>gen i.castSucc) := by
   ext x
   simp only [Set.mem_range,Set.mem_insert_iff]; constructor
   · rintro ⟨i,rfl⟩; exact Fin.lastCases (Or.inl rfl) (fun j=>Or.inr ⟨j,rfl⟩) i
   · rintro (rfl | ⟨j,rfl⟩)
     · exact ⟨Fin.last m,rfl⟩
     · exact ⟨j.castSucc,rfl⟩
  rw [hrange,Submodule.span_insert,hspan]; apply le_antisymm
  · rw [sup_le_iff,Submodule.span_singleton_le_iff_mem,Submodule.span_singleton_le_iff_mem]
    have hemem: e∈ssp R ({g} : Set R):=Submodule.mem_span_singleton.2 ⟨e, by
      change e*(e+f - e*f)=e; rw [mul_sub,mul_add,he,← mul_assoc e e f,he,add_sub_cancel_right]⟩
    refine ⟨?_,hemem⟩; have hfef: f*(e*f)=0 := by rw [← mul_assoc,hfe,zero_mul]
    have hefe: e*f*e=0 := by rw [mul_assoc,hfe,mul_zero]
    have heff: e*f*f=e*f := by rw [mul_assoc,hf]
    have hefef: e*f*(e*f)=0 := by rw [mul_assoc,hfef,mul_zero]
    have hfmem: f∈ssp R ({g} : Set R) := by
     have h1: f - e*f∈ssp R ({g} : Set R) :=
      Submodule.mem_span_singleton.2 ⟨f - e*f, by
       change (f - e*f)*(e+f - e*f)=f - e*f
       rw [mul_sub,mul_add,sub_mul,hfe,hefe,sub_zero,zero_add,
        sub_mul, hf, heff, sub_mul, hfef, hefef, sub_zero, sub_zero]⟩
     have h2: e*f∈ssp R ({g} : Set R):=Submodule.mem_span_singleton.2 ⟨e*f, by
       change e*f*(e+f - e*f)=e*f; rw [mul_sub,mul_add,hefe,heff,hefef,zero_add,sub_zero]⟩
     simpa using sam _ h1 h2
    have hreq: r=r'*f+r*e := by rw [← hrf]; dsimp [r']; abel
    rw [hreq]; exact sam _ (sml _ r' hfmem) (sml _ r hemem)
  · rw [Submodule.span_singleton_le_iff_mem]
    have heS: e∈ssp R ({r} : Set R) ⊔ ssp R ({e} : Set R) :=
     Submodule.mem_sup_right (subset_span rfl)
    have hrS: r∈ssp R ({r} : Set R) ⊔ ssp R ({e} : Set R) :=
     Submodule.mem_sup_left (subset_span rfl)
    have hr'S: r'∈ssp R ({r} : Set R) ⊔ ssp R ({e} : Set R) :=
     Submodule.sub_mem _ hrS (sml _ r heS)
    have hfS: f∈ssp R ({r} : Set R) ⊔ ssp R ({e} : Set R):=sml _ s hr'S
    exact Submodule.sub_mem _ (sam _ heS hfS) (sml _ e hfS)
private lemma kn (R : Type u) [Ring R] :
 VNR R ↔ ∀ M : ModuleCat.{u} Rᵐᵒᵖ, IFR M := by
 constructor
 · intro hvnr M
   have hideal: ∀ I: Submodule R R,Injective (balancedLTensor M I.subtype) := by
    intro I z₁ z2 hz
    have hsub: balancedLTensor M I.subtype (z₁ - z2)=0 := by rw [map_sub,hz,sub_self]
    suffices h0: z₁ - z2=0 by exact sub_eq_zero.1 h0
    have hrep: ∀ w: BT R M I,∃ (k: ℕ) (m: Fin k→M) (a: Fin k→I),
      w=∑ i: Fin k,balancedTmul R (m i) (a i) :=
     qi ⟨0,fe0,fe0,Finset.sum_empty.symm⟩
      (fun m a=>⟨1,fun _=>m,fun _=>a,(Fin.sum_univ_one fun _=>_).symm⟩)
      (fun w1 w2 ⟨k1,m1,a1,h₁⟩ ⟨k2,m2,a2,h₂⟩ =>
       ⟨k1+k2,fad m1 m2,fad a1 a2,by
        rw [h₁,h₂,Fin.sum_univ_add]; simp only [Fin.addCases_left,Fin.addCases_right]⟩)
    obtain ⟨k,mv,av,hw⟩:=hrep (z₁ - z2); obtain ⟨e,he,hspan⟩:=km hvnr k (fun i=>(av i).1)
    have heI: e∈I := by
     have hmem: e∈ssp R (Set.range fun i=>(av i).1):=hspan.symm ▸ subset_span rfl
     exact (Submodule.span_le.2 (by rintro _ ⟨i,rfl⟩; exact (av i).2)) hmem
    let ret: R →ₗ[R] I :=
     { toFun := fun r => ⟨r * e,I.smul_mem r heI⟩
       map_add':=fun r1 r2=>sxt (add_mul r1 r2 e)
       map_smul':=fun s r=>sxt (mul_assoc s r e) }
    have hret_av: ∀ i: Fin k,ret (av i).1=av i := by
     intro i; apply sxt
     have hmem: (av i).1∈ssp R ({e}: Set R):=hspan ▸ subset_span ⟨i,rfl⟩
     obtain ⟨c,hc⟩:=Submodule.mem_span_singleton.1 hmem; change (av i).1*e=(av i).1
     rw [← hc]; change (c*e)*e=c*e; rw [mul_assoc,he]
    have h1:=congrArg (balancedLTensor M ret) hsub; rw [map_zero,hw,map_sum,map_sum] at h1
    have hfix: (∑ i: Fin k,
     balancedLTensor M ret (balancedLTensor M I.subtype (balancedTmul R (mv i) (av i)))) =
     ∑ i: Fin k,balancedTmul R (mv i) (av i) :=
     fsc rfl fun i _=>by simp [qg,hret_av i]
    rwa [hfix,← hw] at h1
   intro A B f hf z₁ z2 hz
   have hsub: balancedLTensor M f.hom (z₁ - z2)=0 := by rw [map_sub,hz,sub_self]
   suffices h0: z₁ - z2=0 by exact sub_eq_zero.1 h0
   have hbaer: Baer R (rcm M):=fun I g=>by
    let EI:=qv (A:=mco R I) (B:=mco R R) (moh I.subtype) I.injective_subtype
    have htex: TensorExact M EI:=(txi M EI).2 (hideal I); obtain ⟨β,hβ⟩:=(ve M EI).1 htex (moh g)
    exact ⟨β.hom,fun r hr=>congrArg (fun k: mco R I ⟶ rcm M=>k ⟨r,hr⟩) hβ⟩
   let: MIj R (rcm M):=hbaer.injective; let Ef:=qv f hf
   have htex: TensorExact M Ef:=(ve M Ef).2 fun α => by
    obtain ⟨β,hβ⟩:=mdu f.hom hf α.hom; exact ⟨moh β,mhe (lxt hβ)⟩
   exact htex.1 hsub
 · intro hall r; let rR: Submodule Rᵐᵒᵖ R:=ssp Rᵐᵒᵖ ({r} : Set R)
   let M: ModuleCat.{u} Rᵐᵒᵖ := mco Rᵐᵒᵖ (R ⧸ rR); let Rr: Submodule R R:=ssp R ({r}: Set R)
   have hr_mem: r∈Rr:=subset_span rfl; have hinj: Injective (balancedLTensor M Rr.subtype) :=
    hall M (A:=mco R Rr) (B:=mco R R) (moh Rr.subtype) Rr.injective_subtype
   let z: BT R M Rr:=balancedTmul R (smk (1: R)) ⟨r,hr_mem⟩
   have hz0: balancedLTensor M Rr.subtype z=0 := by
    rw [qg,show Rr.subtype ⟨r,hr_mem⟩=r•(1: R) from (mul_one r).symm,← qa]
    have h0: op r•(smk (1: R): M)=0 := by
     rw [← Submodule.Quotient.mk_smul]; apply (sez rR).2
     have h1r: op r•(1: R)=r:=one_mul r; rw [h1r]; exact subset_span rfl
    rw [h0,qd]
   have hz: z=0:=hinj (hz0.trans (map_zero _).symm); let rRr: AddSubgroup R :=
    { carrier := {x : R | ∃ s : R,x = r * s * r}
      zero_mem':=⟨0,by rw [mul_zero,zero_mul]⟩
      add_mem' := by rintro _ _ ⟨s1,rfl⟩ ⟨s2,rfl⟩; exact ⟨s1+s2,by rw [mul_add,add_mul]⟩
      neg_mem':=by rintro _ ⟨s,rfl⟩; exact ⟨-s,by rw [mul_neg,neg_mul]⟩ }
   let β: BT R M Rr →+ R ⧸ rRr:=qk (agl rR.toAddSubgroup (amk (fun a: R=>amk
        (fun b: Rr=>(agm (a*b.1): R ⧸ rRr))
        (fun b1 b2=>by
         change agm (a*(b1.1+b2.1)) =
          agm _+agm _
         rw [← aga,mul_add]))
       (fun a1 a2=>axt fun b=>by
        change agm ((a1+a2)*b.1)=agm _+agm _
        rw [← aga,add_mul]))
      fun a ha=>axt fun b=>by
       obtain ⟨s1,hs₁⟩:=Submodule.mem_span_singleton.1 ha
       obtain ⟨s2,hs₂⟩:=Submodule.mem_span_singleton.1 b.2
       exact (eq_zero_iff _).2 ⟨unop s1*s2,by
        rw [← hs₁,← hs₂]; change (r*unop s1)*(s2*r)=_; simp only [mul_assoc]⟩)
     (fun c q b=>by
      obtain ⟨a,rfl⟩:=Submodule.Quotient.mk_surjective rR q
      change agm ((a*c)*b.1)=agm (a*(c*b.1)); rw [mul_assoc])
   have hrmem: r∈rRr := by
    apply (eq_zero_iff r).1
    have h1: (agm ((1: R)*r): R ⧸ rRr)=0:=(congrArg β hz).trans (map_zero β)
    rwa [one_mul] at h1
   obtain ⟨s,hs⟩:=hrmem; exact ⟨s,hs.symm⟩
private lemma ko {R : Type u} [Ring R] (hvnr : VNR R) :
 CCH R ∧ Subsingleton (GaloisClosedMod.{u} R) ∧ ncd (GaloisClosedMod.{u} R) = 1 := by
 have hall:=(kn R).1 hvnr
 have hcol: CCH R:=fun A9 => by
  have htier:=csg A9
  have huniv: {M: ModuleCat.{u} Rᵐᵒᵖ | IFR M} = Set.univ:=Set.eq_univ_of_forall hall
  have hcol: colimitClosure A9=Set.univ:=Set.eq_univ_of_forall fun M=>wv (hall M) _
    ⟨esb _,zv A9⟩
  exact (Set.eq_univ_of_subset htier.2.1 hcol).trans hcol.symm
 have hsub: Subsingleton (GaloisClosedMod.{u} R):=⟨fun X Y=>sxt (by
   have hX: X.1=Set.univ := by
    rw [← X.2,hcol X.1]; exact Set.eq_univ_of_forall fun M=>(csg X.1).1 (hall M)
   have hY: Y.1=Set.univ := by
    rw [← Y.2,hcol Y.1]; exact Set.eq_univ_of_forall fun M=>(csg Y.1).1 (hall M)
   rw [hX,hY])⟩
 let:=hsub; have: Nonempty (GaloisClosedMod.{u} R):=⟨⊤⟩; exact ⟨hcol,hsub,Nat.card_unique⟩

/-- Canonical `k`-algebra isomorphism between `TruncPoly k d = TrivSqZeroExt k (Fin d → k)` and the
truncated polynomial algebra `k[x₁, …, x_d]/(x₁, …, x_d)²`. -/
theorem truncPoly_algEquiv_mvPolynomialQuot (k : Type u) [Field k] (d : ℕ) :
    Nonempty (TruncPoly k d ≃ₐ[k]
      (MvPolynomial (Fin d) k ⧸
        (Ideal.span (Set.range (MvPolynomial.X : Fin d → MvPolynomial (Fin d) k))) ^ 2)) := by
 let m: Ideal (MvPolynomial (Fin d) k):=isp (Set.range (mvx: Fin d→MvPolynomial (Fin d) k))
 let Q:=MvPolynomial (Fin d) k ⧸ m ^ 2; let toMv: MvPolynomial (Fin d) k →ₐ[k] TPl k d :=
  MvPolynomial.aeval fun i: Fin d=>inr (Pi.single i (1: k))
 have hker: m ^ 2 ≤ RingHom.ker toMv.toRingHom := by
  rw [pow_two,Ideal.mul_le]; intro f hf g hg
  have hfst0: ∀ p∈m, (toMv p).fst=0:=fun p hp =>
   Submodule.span_induction
    (by rintro _ ⟨i,rfl⟩; simp [toMv])
    (by simp)
    (fun a b _ _ ha hb => by simp [map_add,ha,hb])
    (fun a b _ hb => by simp [map_mul,hb]) hp
  change toMv (f*g)=0; rw [map_mul]
  exact txe (by simp [hfst0 f hf]) (funext fun i => by
   simp [TrivSqZeroExt.snd_mul,hfst0 f hf,hfst0 g hg])
 let fromQ: Q →ₐ[k] TPl k d:=Ideal.Quotient.liftₐ (m ^ 2) toMv hker; let toQ: TPl k d →ₐ[k] Q :=
  { toFun := fun x =>
     qmk (m ^ 2) (mvc x.fst+∑ i: Fin d, mvc (x.snd i)*mvx i)
    map_one' := by simp
    map_mul':=fun x y => by
     rw [← map_mul,Ideal.Quotient.eq]; have hdiff :
      (mvc x.fst+∑ i: Fin d, mvc (x.snd i)*mvx i) *
       (mvc y.fst+∑ i: Fin d, mvc (y.snd i)*mvx i) -
       (mvc (x.fst*y.fst) +
        ∑ i: Fin d, mvc (x.fst*y.snd i+y.fst*x.snd i)*mvx i) =
       (∑ i: Fin d, mvc (x.snd i)*mvx i) *
        (∑ i: Fin d, mvc (y.snd i)*mvx i) := by
      simp only [map_mul,map_add,add_mul,mul_add,Finset.mul_sum,Finset.sum_mul,
       Finset.sum_add_distrib]
      have h1: (∑ i: Fin d, mvc x.fst *
       (mvc (y.snd i)*mvx i)) =
       ∑ i: Fin d, mvc x.fst*mvc (y.snd i)*mvx i :=
       fsc rfl fun _ _=>(mul_assoc _ _ _).symm
      have h2: (∑ i: Fin d, mvc (x.snd i)*mvx i*mvc y.fst) =
       ∑ i: Fin d, mvc y.fst*mvc (x.snd i)*mvx i :=
       fsc rfl fun _ _ => by ring
      rw [h1,h2]; ring
     have hsm: (x*y).snd=fun i=>x.fst*y.snd i+y.fst*x.snd i :=
      funext fun i => by simp [TrivSqZeroExt.snd_mul]
     rw [← neg_mem_iff,neg_sub]; change (mvc x.fst+∑ i: Fin d,mvc (x.snd i) *
      mvx i)*(mvc y.fst+∑ i: Fin d, mvc (y.snd i) *
      mvx i) - (mvc (x*y).fst +
      ∑ i: Fin d, mvc ((x*y).snd i)*mvx i)∈m ^ 2
     rw [TrivSqZeroExt.fst_mul,hsm,hdiff,pow_two]
     refine Ideal.mul_mem_mul ?_ ?_ <;>
      exact Ideal.sum_mem m fun i _=>Ideal.mul_mem_left m _ (iss ⟨i,rfl⟩)
    map_zero' := by simp
    map_add':=fun x y => by
     rw [← map_add]; congr 1
     simp only [TrivSqZeroExt.fst_add,TrivSqZeroExt.snd_add,Pi.add_apply,map_add,add_mul,
      sum_add_distrib]
     abel
    commutes':=fun c => by
     change qmk (m ^ 2) (mvc c+∑ _: Fin d,mvc 0*_)=_; simp; rfl }
 have hli: ∀ x: TPl k d, fromQ (toQ x)=x := by
  intro x
  change toMv (mvc x.fst+∑ i: Fin d, mvc (x.snd i)*mvx i)=x
  exact txe (by
   simp only [map_add,map_sum,map_mul,toMv,MvPolynomial.aeval_C,MvPolynomial.aeval_X,
    Algebra.algebraMap_eq_smul_one, TrivSqZeroExt.fst_add, TrivSqZeroExt.fst_sum,
    TrivSqZeroExt.fst_mul, TrivSqZeroExt.fst_inr, TrivSqZeroExt.fst_smul,
    TrivSqZeroExt.fst_one, smul_eq_mul, mul_one, mul_zero, Finset.sum_const_zero, add_zero])
   (funext fun j => by
    simp [map_add, map_sum, map_mul, toMv, Algebra.algebraMap_eq_smul_one,
     TrivSqZeroExt.snd_sum, Pi.single_apply])
 have hri: ∀ q: Q, toQ (fromQ q)=q := by
  have hcomp: toQ.comp fromQ=AlgHom.id k Q := by
   apply Ideal.Quotient.algHom_ext
   refine MvPolynomial.algHom_ext fun i => ?_
   change toQ (toMv (mvx i))=qmk (m ^ 2) (mvx i); simp [toQ,toMv,single_apply]
  exact fun q=>congrArg (fun f: Q →ₐ[k] Q=>f q) hcomp
 exact ⟨AlgEquiv.ofAlgHom toQ fromQ (AlgHom.ext hri) (AlgHom.ext hli)⟩

/-! ### Case `d = 1`: complete module decomposition over `k[ε]/(ε²)` and `|Gal| = 2` -/

private lemma kp {R : Type u} [CommRing R] {π : R} (hπ0 : π ≠ 0) (hp2 : π * π = 0)
 (hdecomp : let S := crm (R := R) (R ⧸ isp ({π} : Set R))
  ∀ M : ModuleCat.{u} Rᵐᵒᵖ, M ∈ colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) ∨
  (IsDirectSummandMod S
     M ∧
     ∀ A9 : Set (ModuleCat.{u} Rᵐᵒᵖ), S ∈ colimitClosure A9 → M ∈ colimitClosure A9)) :
 CCH R ∧ ncd (GaloisClosedMod.{u} R) = 2 := by
 have hflat_eq:=(tensorOrth_galoisConnection R).2.2.2.1
 have hempty:=(csg (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))).2.2
 have huniv_of: ∀ (A9: Set (ModuleCat.{u} Rᵐᵒᵖ)) (M: ModuleCat.{u} Rᵐᵒᵖ), M∈A9 →
  M ∉ colimitClosure (∅: Set (ModuleCat.{u} Rᵐᵒᵖ))→colimitClosure A9=Set.univ :=
  fun A9 M hM hMn=>by
   obtain ⟨i,r,hir⟩:=((hdecomp M).resolve_left hMn).1; have hcl:=(hsp (R:=R)).2.2 A9
   have hS:=hcl.2.1.2.2.2.1 i r hir (hcl.1 hM); exact Set.eq_univ_of_forall fun N=>(hdecomp N).elim
    (fun h0 K0 h𝒞 => h0 K0 ⟨esb _,h𝒞.2⟩) fun h=>h.2 A9 hS
 have hcol: CCH R:=fun A9 => by
  by_cases hall: ∀ M∈A9,M∈colimitClosure (∅: Set (ModuleCat.{u} Rᵐᵒᵖ))
  · have hsub0: leftOrth (rightOrth A9)⊆colimitClosure (∅: Set (ModuleCat.{u} Rᵐᵒᵖ)) := by
     rw [hempty,← zd (∅: Set (ModuleCat.{u} Rᵐᵒᵖ))]; exact zc fun M hM=>hempty ▸ hall M hM
    exact ssa (hsub0.trans fun M h0 K0 h𝒞 => h0 K0 ⟨esb _,h𝒞.2⟩) (csg A9).2.1
  · push Not at hall; obtain ⟨M,hM,hMn⟩:=hall; have hu:=huniv_of A9 M hM hMn
    exact (Set.eq_univ_of_subset (csg A9).2.1 hu).trans hu.symm
 have hne: (⊥ : GaloisClosedMod.{u} R) ≠ ⊤ := fun h => by
  have hall: ∀ M: ModuleCat.{u} Rᵐᵒᵖ,IFR M:=fun M => by
   have: M∈leftOrth (rightOrth (∅: Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
    change M∈(⊥ : GaloisClosedMod.{u} R).1; rw [h]; trivial
   rwa [hflat_eq] at this
  obtain ⟨s,hs⟩:=(kn R).2 hall π; exact hπ0 (by rw [← hs,mul_comm π s,mul_assoc,hp2,mul_zero])
 have htwo: ∀ X: GaloisClosedMod.{u} R, X = ⊥ ∨ X = ⊤ := fun X => by
  by_cases hall: ∀ M∈X.1,M∈colimitClosure (∅: Set (ModuleCat.{u} Rᵐᵒᵖ))
  · exact Or.inl (sxt (ssa (fun M hM=>hempty.symm ▸ hall M hM: X.1⊆leftOrth (rightOrth ∅))
     (X.2 ▸ zc (esb _))))
  · push Not at hall; obtain ⟨M,hM,hMn⟩:=hall
    exact Or.inr (sxt (by rw [← X.2,hcol X.1,huniv_of X.1 M hM hMn]; rfl))
 let bij: Bool ≃ GaloisClosedMod.{u} R :=
  { toFun := fun b => cond b ⊤ ⊥
    invFun:=fun X=>@ite _ (X = ⊤) (Classical.propDecidable _) true false
    left_inv:=fun b=>by cases b <;> simp [hne]
    right_inv:=fun X=>by rcases htwo X with rfl | rfl <;> simp [hne] }
 exact ⟨hcol,by rw [card_congr bij.symm]; simp⟩
private lemma kq {R : Type u} [CommRing R] {I : Ideal R} (hI : I.IsMaximal)
 {V : Type u} [AddCommGroup V] [Module (R ⧸ I) V] (U : Submodule (R ⧸ I) V) :
 ∃ W : Submodule (R ⧸ I) V, IsCompl U W :=
 let _: Field (R ⧸ I):=@Ideal.Quotient.field R _ I hI
 Submodule.exists_isCompl U
private lemma kr {R : Type u} [CommRing R] {I : Ideal R} (hI : I.IsMaximal)
 (V : Type u) [AddCommGroup V] [Module (R ⧸ I) V] :
 ∃ (ι : Type u), Nonempty (Module.Basis ι (R ⧸ I) V) :=
 let _: Field (R ⧸ I):=@Ideal.Quotient.field R _ I hI
 ⟨_, ⟨Module.Basis.ofVectorSpace (R ⧸ I) V⟩⟩
private lemma ks {R : Type u} [CommRing R]
 (π : R) (hπ0 : π ≠ 0) (hp2 : π * π = 0) (hdich : ∀ r : R, IsUnit r ∨ π ∣ r)
 (M : ModuleCat.{u} Rᵐᵒᵖ) :
 ∃ (II IW : Type u), Nonempty (mco Rᵐᵒᵖ ((⨁ _ : II, ↥(rrm R)) ×
   (⨁ _ : IW, ↥(crm (R := R) (R ⧸ isp ({π} : Set R))))) ≅ M) := by
 let I: Ideal R:=isp ({π} : Set R)
 have hImax: I.IsMaximal:=Ideal.isMaximal_iff.2 ⟨fun h1 => by
   obtain ⟨t,ht⟩:=mss.1 h1
   exact hπ0 (by calc π = π * (π * t) := by rw [← ht,mul_one]
    _=0 := by rw [← mul_assoc,hp2,zero_mul]),
   fun J x hIJ hxI hxJ=>by
    obtain ⟨u,rfl⟩:=(hdich x).resolve_right (fun hd=>hxI (mss.2 hd))
    simpa using J.mul_mem_left (↑u⁻¹: R) hxJ⟩
 let po: Rᵐᵒᵖ := op π; let S: ModuleCat.{u} Rᵐᵒᵖ := crm (R ⧸ I)
 exact by
  let pMap: M →ₗ[Rᵐᵒᵖ] M :=
   { toFun := fun x => po • x,map_add' := smul_add po
     map_smul':=fun r x=>smul_comm po r x }
  let soc:=ker pMap; let socSmul: R ⧸ I→soc→soc:=fun q a=>agl I.toAddSubgroup
   (amk (fun r: R=>(⟨op r•a.1,by
    change po•(op r•a.1)=0; rw [smul_comm,show po•a.1=0 from a.2,smul_zero]⟩: soc))
    fun r1 r2=>sxt (by
     change op (r1+r2)•a.1=op r1•a.1+op r2•a.1; rw [moa,add_smul]))
   (fun r hr=>sxt (by
    obtain ⟨t,rfl⟩:=mss.1 hr; change op (π * t)•a.1=0
    rw [mul_comm,zn,show po•a.1=0 from a.2,smul_zero])) q
  let: Module (R ⧸ I) soc :=
   { smul := socSmul
     one_smul:=fun a=>sxt (one_smul Rᵐᵒᵖ a.1)
     mul_smul:=fun q1 q2 a=>sxt (by
      obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2; exact zn r1 r2 a.1)
     smul_zero:=fun q=>sxt (by
      obtain ⟨r,rfl⟩:=qms q; exact smul_zero _)
     smul_add:=fun q a b=>sxt (by
      obtain ⟨r,rfl⟩:=qms q; exact smul_add _ a.1 b.1)
     add_smul:=fun q1 q2 a=>sxt (by
      obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2
      change op (r1+r2)•a.1=op r1•a.1+op r2•a.1; rw [moa,add_smul])
     zero_smul:=fun a=>sxt (zero_smul Rᵐᵒᵖ a.1) }
  let Im: Submodule (R ⧸ I) soc :=
   { carrier := {a : soc | ∃ y : M,po • y = a.1}
     zero_mem':=⟨0,smul_zero po⟩
     add_mem':=fun ⟨y1,h₁⟩ ⟨y2,h₂⟩=>⟨y1+y2,(smul_add po y1 y2).trans
      (congrArg₂ (· + ·) h₁ h₂)⟩
     smul_mem':=fun q _ ⟨y,hy⟩ => by
      obtain ⟨r,rfl⟩:=qms q; exact ⟨op r•y,(smul_comm po (op r) y).trans (congrArg _ hy)⟩ }
  obtain ⟨W,hImW⟩:=kq hImax Im; obtain ⟨II,⟨BI⟩⟩:=kr hImax Im; obtain ⟨IW,⟨BW⟩⟩:=kr hImax W
  let uI: II→M:=fun i=>Classical.choose (BI i).2
  have huI: ∀ i,po•uI i=(BI i).1.1:=fun i=>Classical.choose_spec (BI i).2
  classical
  let FR: II→ModuleCat.{u} Rᵐᵒᵖ := fun _=>rrm R
  let FS: IW→ModuleCat.{u} Rᵐᵒᵖ := fun _=>S
  let pR: (⨁ i: II,↥(FR i)) →ₗ[Rᵐᵒᵖ] M:=toModule Rᵐᵒᵖ II M fun i =>
   { toFun := fun r => op r • uI i
     map_add':=fun a b=>by rw [moa,add_smul]
     map_smul':=fun s r=>by
      change op (r*unop s)•uI i=s•(op r•uI i); rw [op_mul,op_unop,mul_smul] }
  let pS: (⨁ j: IW,↥(FS j)) →ₗ[Rᵐᵒᵖ] M:=toModule Rᵐᵒᵖ IW M fun j =>
   (zp (S:=R) (A:=R ⧸ I) (M:=M)
    { toFun := fun q => (q • (BW j).1).1,map_zero' := by rw [zero_smul]; rfl
      map_add':=fun a b=>congrArg sbv (add_smul a b (BW j).1) }
    fun r q=>by obtain ⟨s,rfl⟩:=qms q; exact zn r s (BW j).1.1).hom
  have hφS_lof: ∀ {d: DecidableEq IW} (j: IW) (q: R ⧸ I),
   pS (@DirectSum.lof Rᵐᵒᵖ _ IW (fun t=>↥(FS t)) _ _ d j q)=(q•(BW j).1).1 :=
   fun j q=>zh (S:=Rᵐᵒᵖ) (β:=fun t=>↥(FS t)) _ j q
  have hbij: Bijective (pR.coprod pS) := by
   refine ⟨(injective_iff_map_eq_zero _).2 ?_,fun m => ?_⟩
   · rintro ⟨xR,xS⟩ (hsum: pR xR+pS xS=0)
     have hxS_p: po•pS xS=0 := by
      conv_lhs=>rw [zm Rᵐᵒᵖ xS,map_sum,smul_sum]
      exact fsz fun j _=>by
       obtain ⟨s,hs⟩:=qms (xS j); refine (congrArg (po • ·) (hφS_lof j (xS j))).trans ?_; rw [← hs]
       have hbw: po•(BW j).1.1=0:=(BW j).1.2; change po•(op s•(BW j).1.1)=0
       rw [smul_comm,hbw,smul_zero]
     have hpxR: po•pR xR=0 := by simpa [smul_add,hxS_p] using congrArg (po • ·) hsum
     have hqR0: ∀ i∈xR.support,(qmk I (xR i): R ⧸ I)=0 :=
      (linearIndependent_iff'.1 BI.linearIndependent) xR.support _ <| sxt <| sxt <| by
        conv at hpxR=>lhs; rw [zm Rᵐᵒᵖ xR,map_sum,smul_sum]
        refine Eq.trans ?_ hpxR; change soc.subtype (Im.subtype (∑ i∈xR.support,_))=_
        rw [map_sum,map_sum]
        exact fsc rfl fun i _=>by
         dsimp only [pR]; rw [zh (S:=Rᵐᵒᵖ)]
         change op (xR i)•(BI i).1.1=po•(op (xR i)•uI i); rw [smul_comm,huI i]
     have hc: ∀ i,∃ c: R,i∈xR.support→xR i = π * c:=fun i =>
      if hi: i∈xR.support then
       let ⟨c,hc⟩:=mss.1 (qez.1 (hqR0 i hi))
       ⟨c,fun _=>hc⟩
      else ⟨0,fun h=>(hi h).elim⟩
     let cR: II→R:=fun i=>Classical.choose (hc i)
     have hxR_Im: (⟨pR xR,hpxR⟩: soc)∈Im:=⟨∑ i∈xR.support,op (cR i)•uI i,by
       change po•(∑ i∈xR.support,mop (cR i)•uI i)=pR xR
       conv_rhs=>rw [zm Rᵐᵒᵖ xR,map_sum]
       rw [smul_sum]
       exact fsc rfl fun i hi=>by
        dsimp only [pR]; rw [zh (S:=Rᵐᵒᵖ)]; change po•(op (cR i)•uI i)=op (xR i)•uI i
        rw [Classical.choose_spec (hc i) hi,zn]⟩
     have hxS_W: (⟨pS xS,hxS_p⟩: soc)∈W := by
      let qS: IW→R ⧸ I:=fun j=>xS j; have h1: (⟨pS xS,hxS_p⟩: soc) =
       ∑ j∈xS.support,(qS j•(BW j).1):=sxt <| by
       change pS xS=(∑ j∈xS.support,(qS j•(BW j).1)).1; conv_lhs=>rw [zm Rᵐᵒᵖ xS,map_sum]
       change _=soc.subtype (∑ j∈xS.support,qS j•(BW j).1); rw [map_sum]
       exact fsc rfl fun j _=>hφS_lof j (qS j)
      rw [h1]; exact Submodule.sum_mem W fun j _=>W.smul_mem (qS j) (BW j).2
     have hxS_bot: (⟨pS xS,hxS_p⟩: soc)∈Im ⊓ W :=
      ⟨by rw [show (⟨pS xS,hxS_p⟩: soc) = -⟨pR xR,hpxR⟩ from
       sxt (eq_neg_of_add_eq_zero_right hsum)]; exact Im.neg_mem hxR_Im,hxS_W⟩
     rw [hImW.inf_eq_bot,Submodule.mem_bot] at hxS_bot; have hxS0: pS xS=0:=congrArg sbv hxS_bot
     have hxR0: pR xR=0 := by rwa [hxS0,add_zero] at hsum
     have hc0: ∀ i∈xR.support,(qmk I (cR i): R ⧸ I)=0 :=
      (linearIndependent_iff'.1 BI.linearIndependent) xR.support _ <| sxt <| sxt <| by
        conv at hxR0=>lhs; rw [zm Rᵐᵒᵖ xR,map_sum]
        refine Eq.trans ?_ hxR0
        change soc.subtype (Im.subtype (∑ i∈xR.support,_))=_; rw [map_sum,map_sum]
        exact fsc rfl fun i hi=>by
         dsimp only [pR]; rw [zh (S:=Rᵐᵒᵖ)]; change op (cR i)•(BI i).1.1=op (xR i)•uI i
         rw [Classical.choose_spec (hc i) hi,← huI i,op_mul,mul_smul]
     have hxS_j0: ∀ j∈xS.support,(xS j: R ⧸ I)=0 :=
      (linearIndependent_iff'.1 BW.linearIndependent) xS.support _ <| sxt <| sxt (by
        conv at hxS0=>lhs; rw [zm Rᵐᵒᵖ xS,map_sum]
        refine Eq.trans ?_ hxS0
        change soc.subtype (W.subtype (∑ j∈xS.support,_))=_; rw [map_sum,map_sum]
        exact fsc rfl fun j _=>(hφS_lof j (xS j)).symm)
     refine Prod.ext (dfe fun i => ?_) (dfe fun j => ?_)
     · by_cases hi: i∈xR.support
       · obtain ⟨t,ht⟩:=mss.1 (qez.1 (hc0 i hi)); have hci: cR i = π * t:=ht
         have hxi: (xR i: R) = π * cR i:=Classical.choose_spec (hc i) hi; change (xR i: R)=0
         rw [hxi,hci,← mul_assoc,hp2,zero_mul]
       · exact nms.1 hi
     · exact if hj: j∈xS.support then hxS_j0 j hj else nms.1 hj
   · let liftR: R ⧸ I→R:=fun q =>
      Classical.choose (qms (I:=I) q)
     have hliftR: ∀ q: R ⧸ I,qmk I (liftR q)=q:=fun q=>Classical.choose_spec (qms (I:=I) q)
     have hm2: po•(po•m)=0 := by rw [← zn,hp2,MulOpposite.op_zero,zero_smul]
     let r1:=BI.repr ⟨⟨po•m,hm2⟩,⟨m,rfl⟩⟩
     let xR₁: ⨁ i,FR i:=r1.sum fun i q=>lof Rᵐᵒᵖ II (fun t=>↥(FR t)) i (liftR q)
     have hd2: po•(m - pR xR₁)=0 := by
      rw [smul_sub,sub_eq_zero]; have hlin: (linearCombination (R ⧸ I) BI r1).1.1=po•m :=
       congrArg (fun a: Im=>a.1.1) (BI.linearCombination_repr ⟨⟨po•m,hm2⟩,⟨m,rfl⟩⟩)
      change soc.subtype (Im.subtype (linearCombination (R ⧸ I) BI r1))=_ at hlin
      simp only [xR₁,linearCombination_apply,Finsupp.sum] at hlin ⊢
      rw [map_sum,map_sum] at hlin; rw [← hlin,map_sum pR,smul_sum]; refine fsc rfl fun i _ => ?_
      dsimp only [pR]; rw [zh (S:=Rᵐᵒᵖ)]; symm
      have hr1: (r1 i•(BI i).1).1=op (liftR (r1 i))•(BI i).1.1 := by
       conv_lhs=>rw [← hliftR (r1 i)]
       rfl
      change po•(op (liftR (r1 i))•uI i)=(r1 i•(BI i).1).1; rw [smul_comm,huI i,hr1]
     obtain ⟨yI,hyI,yW,hyW,hys⟩:=Submodule.mem_sup.1
      (hImW.sup_eq_top.symm ▸ mem_top: (⟨m - pR xR₁,hd2⟩: soc)∈Im ⊔ W)
     let xR₂: ⨁ i,FR i:=(BI.repr ⟨yI,hyI⟩).sum fun i q =>
      lof Rᵐᵒᵖ II (fun t=>↥(FR t)) i (π * liftR q)
     let xS: ⨁ j,FS j:=(BW.repr ⟨yW,hyW⟩).sum fun j q=>lof Rᵐᵒᵖ IW (fun t=>↥(FS t)) j q
     refine ⟨(xR₁+xR₂,xS),?_⟩
     have h2: pR xR₂=yI.1 := by
      have:=congrArg (fun a: Im=>a.1.1) (BI.linearCombination_repr ⟨yI,hyI⟩)
      change soc.subtype (Im.subtype (Finsupp.linearCombination (R ⧸ I) BI _))=_ at this
      simp only [xR₂,linearCombination_apply,Finsupp.sum] at this ⊢
      rw [map_sum,map_sum] at this; rw [← this,map_sum pR]; refine fsc rfl fun i _ => ?_
      dsimp only [pR]; rw [zh (S:=Rᵐᵒᵖ)]
      change op (π * liftR _)•uI i=(((BI.repr ⟨yI,hyI⟩) i: R ⧸ I)•(BI i).1).1
      rw [mul_comm,zn,huI i]
      exact congrArg (fun q: R ⧸ I=>(q•(BI i).1).1) (hliftR ((BI.repr ⟨yI,hyI⟩) i))
     have h3: pS xS=yW.1 := by
      have hw: (linearCombination (R ⧸ I) BW (BW.repr ⟨yW,hyW⟩)).1.1=yW.1 :=
       congrArg (fun a: W=>a.1.1) (BW.linearCombination_repr ⟨yW,hyW⟩)
      change soc.subtype (W.subtype (linearCombination (R ⧸ I) BW _))=_ at hw
      simp only [xS,linearCombination_apply,Finsupp.sum] at hw ⊢
      rw [map_sum,map_sum] at hw; rw [← hw,map_sum pS]; exact fsc rfl fun j _=>hφS_lof j _
     have hys': yI.1+yW.1=m - pR xR₁:=congrArg sbv hys; change pR (xR₁+xR₂)+pS xS=m
     rw [map_add,h2,h3,add_assoc,hys',add_sub_cancel]
  exact ⟨II,IW,⟨(obij (pR.coprod pS) hbij).toModuleIso⟩⟩
private lemma kt {R : Type u} [CommRing R]
 (π : R) (hπ0 : π ≠ 0) (hp2 : π * π = 0) (hdich : ∀ r : R, IsUnit r ∨ π ∣ r) :
 CCH R ∧ ncd (GaloisClosedMod.{u} R) = 2 := by
 let S: ModuleCat.{u} Rᵐᵒᵖ := crm (R ⧸ isp ({π} : Set R)); refine kp hπ0 hp2 fun M => ?_
 classical
 obtain ⟨II, IW, ⟨eqvM⟩⟩:=ks π hπ0 hp2 hdich M; let FR: II→ModuleCat.{u} Rᵐᵒᵖ := fun _=>rrm R
 let FS: IW→ModuleCat.{u} Rᵐᵒᵖ := fun _=>S
 have hmem: ∀ (A9: Set (ModuleCat.{u} Rᵐᵒᵖ)), (∀ j: IW,FS j∈colimitClosure A9) →
  M∈colimitClosure A9:=fun A9 hFS=>by
  have hcl:=(hsp (R:=R)).2.2 A9
  have hR:=((hsp (R:=R)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
  exact hcl.2.1.1 (zu hcl.2.1 (zs hcl.2.1 FR fun _=>hR) (zs hcl.2.1 FS hFS)) ⟨eqvM⟩
 by_cases hIW: Nonempty IW
 · obtain ⟨j0⟩:=hIW; let:=(FS j0).isModule
   let iS: FS j0 ⟶ M:=moh (X:=FS j0) (lof Rᵐᵒᵖ IW (fun t=>↥(FS t)) j0) ≫
     moh (lir Rᵐᵒᵖ _ _)≫eqvM.hom
   let rS: M ⟶ FS j0:=eqvM.inv≫moh (lsn Rᵐᵒᵖ _ _) ≫
     moh (Y:=FS j0) (DirectSum.component Rᵐᵒᵖ IW (fun t=>↥(FS t)) j0)
   refine Or.inr ⟨⟨iS,rS,mhe <| lxt fun q => ?_⟩,fun A9 hS=>hmem A9 fun _=>hS⟩
   have h1:=congrArg (fun k=>mhh k
    (0,lof Rᵐᵒᵖ IW (fun t=>↥(FS t)) j0 q)) eqvM.hom_inv_id
   exact (congrArg (fun p: (⨁ _: II,↥(rrm R)) × (⨁ t: IW,↥(FS t)) =>
    p.2 j0) h1).trans
    (zl (β:=fun t=>↥(FS t)) j0 q)
 · have:=not_nonempty_iff.1 hIW; exact Or.inl (hmem ∅ fun j=>isEmptyElim j)
private lemma ku (k : Type u) [Field k] : CCH (TPl k 1) ∧
  ncd (GaloisClosedMod.{u} (TPl k 1)) = 2 := by
 let π : TPl k 1:=inr fun _=>1
 refine kt π (fun h=>one_ne_zero (congrArg (fun x: TPl k 1=>x.snd 0) h))
  (txe (mul_zero 0) (funext fun _=>by simp [π])) fun r => ?_
 by_cases hr: r.fst=0
 · refine Or.inr ⟨inl (r.snd 0), txe
    (by change r.fst=0*r.snd 0; rw [hr,zero_mul]) (funext fun i => ?_)⟩
   fin_cases i; simp [π,mul_comm]
 · refine Or.inl (IsUnit.of_mul_eq_one (inl r.fst⁻¹ -
     inr (fun i=>r.fst⁻¹ * r.fst⁻¹ * r.snd i): TPl k 1) ?_)
   refine txe (by change r.fst*(r.fst⁻¹ - 0)=1; rw [sub_zero,mul_inv_cancel₀ hr])
    (funext fun i => ?_)
   change r.fst*(0 - r.fst⁻¹ * r.fst⁻¹ * r.snd i)+r.snd i*(r.fst⁻¹ - 0)=0; rw [zero_sub,sub_zero]
   have: r.fst*(r.fst⁻¹ * r.fst⁻¹ * r.snd i)=r.snd i*r.fst⁻¹ := by
    rw [← mul_assoc,← mul_assoc,mul_inv_cancel₀ hr,one_mul,mul_comm]
   rw [mul_neg,this,neg_add_cancel]

/-! ### Case `d ≥ 2`: singleton Kronecker counterexample over every field `k : Type u` -/

private lemma kw (k : Type u) [Field k] :
 Set.Infinite {p : Polynomial k | p.Monic ∧ Irreducible p} := by
 intro hfin
 classical
 let S:=hfin.toFinset; let Q: Polynomial k:=X*(∏ p∈S,p)+1; have hprod_ne: (∏ p∈S,p) ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun p hp=>((hfin.mem_toFinset.1 hp).1).ne_zero
 have hdeg: 1 ≤ Q.natDegree := by
  have hd1: (X*∏ p∈S,p).natDegree=(∏ p∈S,p).natDegree+1 := by
   rw [Polynomial.natDegree_mul Polynomial.X_ne_zero hprod_ne,Polynomial.natDegree_X]; omega
  have hgt: (1: Polynomial k).natDegree<(X*∏ p∈S,p).natDegree := by
   rw [Polynomial.natDegree_one,hd1]; omega
  rw [Polynomial.natDegree_add_eq_left_of_natDegree_lt hgt,hd1]; omega
 have hnot_unit: ¬ IsUnit Q:=Polynomial.not_isUnit_of_natDegree_pos Q (by omega)
 have hQne: Q ≠ 0:=fun h0 => by simp [h0] at hdeg
 obtain ⟨q,hq_irr,hq_dvd⟩:=WfDvdMonoid.exists_irreducible_factor hnot_unit hQne
 let qm: Polynomial k:=C q.leadingCoeff⁻¹ * q
 have hlc: q.leadingCoeff ≠ 0:=Polynomial.leadingCoeff_ne_zero.2 hq_irr.ne_zero
 have hqm_mon: qm.Monic := by
  rw [Polynomial.Monic,Polynomial.leadingCoeff_mul,Polynomial.leadingCoeff_C,inv_mul_cancel₀ hlc]
 have hqm_irr: Irreducible qm := by
  have hu: IsUnit (C q.leadingCoeff⁻¹):=IsUnit.map C (Ne.isUnit (inv_ne_zero hlc))
  exact (irreducible_isUnit_mul hu).2 hq_irr
 have hqm_mem: qm∈S:=hfin.mem_toFinset.2 ⟨hqm_mon,hqm_irr⟩
 have hqm_dvd_Q: qm ∣ Q := by
  obtain ⟨r,hr⟩:=hq_dvd
  exact ⟨C q.leadingCoeff*r,hr.trans <| by
   calc q*r=q*(1*r) := by rw [one_mul]
     _=q*(C (q.leadingCoeff⁻¹ * q.leadingCoeff)*r) := by
      rw [inv_mul_cancel₀ hlc,Polynomial.C_1]
     _=qm*(C q.leadingCoeff*r) := by dsimp [qm]; rw [Polynomial.C_mul]; ring⟩
 have hqm_dvd_prod: qm ∣ X*∏ p∈S, p :=
  dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem _ hqm_mem) X
 have hqm_dvd_1: qm ∣ 1:=(dvd_add_right hqm_dvd_prod).1 hqm_dvd_Q
 exact hqm_irr.not_isUnit (isUnit_of_dvd_one hqm_dvd_1)
private def kx {k : Type u} [Field k] (p : Polynomial k) : Type u :=
 {seq: ∀ n: ℕ, Polynomial k ⧸ isp ({p ^ n} : Set (Polynomial k)) // ∀ n: ℕ, Ideal.Quotient.factor
   (sss.2 (pow_dvd_pow p (nls n)))
   (seq (n+1))=seq n}
private noncomputable instance ky {k : Type u} [Field k] (p : Polynomial k) :
 CommRing (kx p) where
 zero:=⟨fun _=>0,fun _=>map_zero _⟩
 one:=⟨fun _=>1,fun _=>map_one _⟩
 add x y:=⟨fun n=>x.1 n+y.1 n,fun n => by rw [map_add,x.2 n,y.2 n]⟩
 neg x:=⟨fun n => -x.1 n,fun n => by rw [map_neg,x.2 n]⟩
 sub x y:=⟨fun n=>x.1 n - y.1 n,fun n => by rw [map_sub,x.2 n,y.2 n]⟩
 mul x y:=⟨fun n=>x.1 n*y.1 n,fun n => by rw [map_mul,x.2 n,y.2 n]⟩
 nsmul m x:=⟨fun n=>m•x.1 n,fun n => by rw [map_nsmul,x.2 n]⟩
 zsmul m x:=⟨fun n=>m•x.1 n,fun n => by rw [map_zsmul,x.2 n]⟩
 npow m x:=⟨fun n=>x.1 n ^ m,fun n => by rw [map_pow,x.2 n]⟩
 natCast m:=⟨fun _=>m,fun _=>map_natCast _ m⟩
 intCast m:=⟨fun _=>m,fun _=>map_intCast _ m⟩
 add_assoc _ _ _:=sxt (funext fun _=>add_assoc _ _ _)
 zero_add _:=sxt (funext fun _=>zero_add _)
 add_zero _:=sxt (funext fun _=>add_zero _)
 add_comm _ _:=sxt (funext fun _=>add_comm _ _)
 neg_add_cancel _:=sxt (funext fun _=>neg_add_cancel _)
 sub_eq_add_neg _ _:=sxt (funext fun _=>sub_eq_add_neg _ _)
 mul_assoc _ _ _:=sxt (funext fun _=>mul_assoc _ _ _)
 one_mul _:=sxt (funext fun _=>one_mul _)
 mul_one _:=sxt (funext fun _=>mul_one _)
 mul_comm _ _:=sxt (funext fun _=>mul_comm _ _)
 left_distrib _ _ _:=sxt (funext fun _=>left_distrib _ _ _)
 right_distrib _ _ _:=sxt (funext fun _=>right_distrib _ _ _)
 zero_mul _:=sxt (funext fun _=>zero_mul _)
 mul_zero _:=sxt (funext fun _=>mul_zero _)
 nsmul_zero _:=sxt (funext fun _=>zero_smul ℕ _)
 nsmul_succ m _:=sxt (funext fun _=>succ_nsmul _ m)
 zsmul_zero' _:=sxt (funext fun _=>zero_smul ℤ _)
 zsmul_succ' m _:=sxt (funext fun _=>SubNegMonoid.zsmul_succ' m _)
 zsmul_neg' m _:=sxt (funext fun _=>SubNegMonoid.zsmul_neg' m _)
 npow_zero _:=sxt (funext fun _=>pow_zero _)
 npow_succ m _:=sxt (funext fun _=>pow_succ _ m)
 natCast_zero:=sxt (funext fun _=>Nat.cast_zero)
 natCast_succ m:=sxt (funext fun _=>Nat.cast_succ m)
 intCast_ofNat m:=sxt (funext fun _=>cast_natCast m)
 intCast_negSucc m:=sxt (funext fun _=>Int.cast_negSucc m)
private noncomputable def kz {k : Type u} [Field k] (p : Polynomial k) :
 Polynomial k →+* kx p where
 toFun f:=⟨fun _=>qmk _ f,fun _=>rfl⟩
 map_one':=rfl
 map_mul' _ _:=rfl
 map_zero':=rfl
 map_add' _ _:=rfl
private lemma ja {k : Type u} [Field k] {p : Polynomial k} (x : kx p) {m n : ℕ} (h : m ≤ n) :
 Ideal.Quotient.factor (sss.2 (pow_dvd_pow p h)) (x.1 n) = x.1 m := by
 induction h with
 | refl => obtain ⟨f,hf⟩:=qms (x.1 m); rw [← hf,Ideal.Quotient.factor_mk]
 | @step t hmt ih =>
  rw [← ih,← x.2 t]; obtain ⟨f,hf⟩:=qms (x.1 (t+1))
  rw [← hf,Ideal.Quotient.factor_mk,Ideal.Quotient.factor_mk,Ideal.Quotient.factor_mk]
private lemma jb {k : Type u} [Field k] {p : Polynomial k}
 (hp : Irreducible p) {x y : kx p} (hx : x ≠ 0) (hy : y ≠ 0) : x * y ≠ 0 := by
 classical
 have hex_x: ∃ n: ℕ, x.1 (n+1) ≠ 0 := by
  by_contra hall; push Not at hall
  apply hx; apply sxt; ext n
  cases n with
  | zero =>
   obtain ⟨f,hf⟩:=qms (x.1 0); rw [← hf]; exact qez.2 (by simp)
  | succ m=>exact hall m
 have hex_y: ∃ n: ℕ, y.1 (n+1) ≠ 0 := by
  by_contra hall; push Not at hall
  apply hy; apply sxt; ext n
  cases n with
  | zero =>
   obtain ⟨f,hf⟩:=qms (y.1 0); rw [← hf]; exact qez.2 (by simp)
  | succ m=>exact hall m
 let a:=Nat.find hex_x; let b:=Nat.find hex_y; have hxa_ne: x.1 (a+1) ≠ 0:=find_spec hex_x
 have hxa_z: x.1 a=0 := by
  cases ha: a with
  | zero =>
   obtain ⟨f,hf⟩:=qms (x.1 0); rw [← hf]; exact qez.2 (by simp)
  | succ a₀ =>
   exact not_not.1 (find_min hex_x (by omega: a₀<a))
 have hyb_ne: y.1 (b+1) ≠ 0:=find_spec hex_y
 have hyb_z: y.1 b=0 := by
  cases hb: b with
  | zero =>
   obtain ⟨f,hf⟩:=qms (y.1 0); rw [← hf]; exact qez.2 (by simp)
  | succ b0 =>
   exact not_not.1 (find_min hex_y (by omega: b0<b))
 let N:=a+b+1; obtain ⟨fx,hfx⟩:=qms (x.1 N); obtain ⟨fy,hfy⟩:=qms (y.1 N)
 have hfx_dvd: p ^ a ∣ fx := by
  apply mss.1
  apply qez.1
  have:=ja x (by omega: a≤N); rw [← hfx,hxa_z] at this; exact this
 have hfx_ndvd: ¬ (p ^ (a+1) ∣ fx) := by
  intro hd; apply hxa_ne
  have:=ja x (by omega: a+1≤N); rw [← hfx] at this; rw [← this]; exact qez.2 (mss.2 hd)
 have hfy_dvd: p ^ b ∣ fy := by
  apply mss.1
  apply qez.1
  have:=ja y (by omega: b≤N); rw [← hfy,hyb_z] at this; exact this
 have hfy_ndvd: ¬ (p ^ (b+1) ∣ fy) := by
  intro hd; apply hyb_ne
  have:=ja y (by omega: b+1≤N); rw [← hfy] at this; rw [← this]; exact qez.2 (mss.2 hd)
 obtain ⟨ux,rfl⟩:=hfx_dvd; obtain ⟨uy,rfl⟩:=hfy_dvd
 have hpux: ¬ (p ∣ ux):=fun hd=>hfx_ndvd (by rw [pow_succ]; exact mul_dvd_mul_left _ hd)
 have hpuy: ¬ (p ∣ uy):=fun hd=>hfy_ndvd (by rw [pow_succ]; exact mul_dvd_mul_left _ hd)
 intro hxy0; have hN0: x.1 N*y.1 N=0:=congrArg (fun z: kx p=>z.1 N) hxy0
 rw [← hfx,← hfy,← map_mul] at hN0; have hdvd: p ^ N ∣ (p ^ a*ux)*(p ^ b*uy):=mss.1 (qez.1 hN0)
 have hrew: (p ^ a*ux)*(p ^ b*uy)=p ^ (a+b)*(ux*uy) := by rw [pow_add]; ring
 have hrewN: p ^ N=p ^ (a+b)*p:=pow_succ p (a+b); rw [hrew,hrewN] at hdvd
 have hp_prod: p ∣ ux*uy:=(mul_dvd_mul_iff_left (pow_ne_zero (a+b) hp.ne_zero)).1 hdvd
 exact (hp.prime.dvd_or_dvd hp_prod).elim hpux hpuy
private lemma jc {k : Type u} [Field k] {p : Polynomial k}
 (hpm : p.Monic) (hpi : Irreducible p) : Injective (kz p) := by
 have hpdeg: 1 ≤ p.natDegree:=Nat.succ_le_of_lt hpi.natDegree_pos; intro f g h
 rw [← sub_eq_zero]; by_contra hne; let N:=(f - g).natDegree+1
 have h0: qmk (isp ({p ^ N} : Set (Polynomial k))) (f - g)=0 := by
  have hN: qmk (isp ({p ^ N}: Set (Polynomial k))) f =
   qmk _ g:=congrArg (fun z: kx p=>z.1 N) h
  rwa [← sub_eq_zero,← map_sub] at hN
 have hdvd: p ^ N ∣ f - g:=mss.1 (qez.1 h0); have hle:=Polynomial.natDegree_le_of_dvd hdvd hne
 rw [hpm.natDegree_pow] at hle; have: N ≤ N*p.natDegree:=Nat.le_mul_of_pos_right N hpdeg; omega
private lemma jd {k : Type u} [Field k] {p q : Polynomial k}
 (hpm : p.Monic) (hpi : Irreducible p) (hqm : q.Monic) (hqi : Irreducible q) (hne : q ≠ p) :
 IsUnit (kz p q) := by
 have hcop: IsCoprime q p := by
  refine cin hqi |>.2 ?_; intro hd; obtain ⟨c,hc⟩:=hd
  have hcu: IsUnit c:=(hpi.isUnit_or_isUnit hc).resolve_left hqi.not_isUnit
  obtain ⟨a,_,ha⟩:=Polynomial.isUnit_iff.1 hcu
  have hlc: a=1 := by
   have:=congrArg Polynomial.leadingCoeff hc
   rw [← ha,mul_comm,Polynomial.leadingCoeff_mul,Polynomial.leadingCoeff_C,hpm.leadingCoeff,
     hqm.leadingCoeff,
    mul_one] at this
   exact this.symm
  have hc1: c=1 := by rw [← ha,hlc,Polynomial.C_1]
  rw [hc1,mul_one] at hc; exact hne hc.symm
 have hinv_n: ∀ n: ℕ, IsUnit (qmk (isp ({p ^ n} : Set (Polynomial k))) q) := by
  intro n; obtain ⟨a,b,hab⟩:=hcop.pow_right (n:=n)
  refine IsUnit.of_mul_eq_one (qmk (isp ({p ^ n}: Set (Polynomial k))) a) ?_
  rw [← map_mul,mul_comm,← sub_eq_zero,← map_one (qmk _),← map_sub,qez,mss]
  exact ⟨-b,by linear_combination hab⟩
 let invSeq: ∀ n: ℕ, Polynomial k ⧸ isp ({p ^ n} : Set (Polynomial k)):=fun n => ↑(hinv_n n).unit⁻¹
 have hcoh: ∀ n: ℕ, Ideal.Quotient.factor (sss.2 (pow_dvd_pow p (nls n)))
  (invSeq (n+1))=invSeq n := by
  intro n; let fac:=Ideal.Quotient.factor (sss.2 (pow_dvd_pow p (nls n)))
  have hmul: qmk _ q*fac (invSeq (n+1))=1 := by
   rw [← Ideal.Quotient.factor_mk (sss.2 (pow_dvd_pow p (nls n))) q,← map_mul]
   have h1: qmk (isp ({p ^ (n+1)}: Set (Polynomial k))) q *
    invSeq (n+1)=1:=(hinv_n (n+1)).mul_val_inv
   rw [h1,map_one]
  have hmul2: qmk _ q*invSeq n=1:=(hinv_n n).mul_val_inv
  calc fac (invSeq (n+1))=(invSeq n*qmk _ q)*fac (invSeq (n+1)) := by
         rw [mul_comm (invSeq n),hmul2,one_mul]
    _=invSeq n*(qmk _ q*fac (invSeq (n+1))):=mul_assoc _ _ _
    _=invSeq n := by rw [hmul,mul_one]
 exact IsUnit.of_mul_eq_one (⟨invSeq,hcoh⟩: kx p) (sxt (funext fun n=>(hinv_n n).mul_val_inv))
private noncomputable def je {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d)
 (r : TPl k d) : Polynomial k :=
 C (r.snd ⟨0,by omega⟩)+C (r.snd ⟨1,by omega⟩)*X
private lemma jf {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (a b : TPl k d) :
 je hd (a + b) = je hd a + je hd b := by
 simp only [je,TrivSqZeroExt.snd_add,Pi.add_apply,map_add,add_mul]; ring
private lemma jg {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (a b : TPl k d) : je hd (a * b) =
  C a.fst * je hd b + C b.fst * je hd a := by
 change C (a.fst*b.snd _+a.snd _*b.fst) +
  C (a.fst*b.snd _+a.snd _*b.fst)*X=_
 simp only [je,map_add,map_mul]; ring
private noncomputable def jh0 {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d)
 (U : Type u) [AddCommGroup U] [Module (Polynomial k) U] : Bx (Module (TPl k d)ᵐᵒᵖ (U × U)) := ⟨
  { smul := fun r p =>
     (C (unop r).fst•p.1,
      C (unop r).fst•p.2+je hd (unop r)•p.1)
    one_smul:=fun p=>Prod.ext
     (by change C (1: k)•p.1=p.1; rw [map_one,one_smul])
     (by change C (1: k)•p.2+je hd 1•p.1=p.2
         have h0: je hd (1: TPl k d)=0 := by simp [je]
         rw [map_one,one_smul,h0,zero_smul,add_zero])
    mul_smul:=fun r s p=>Prod.ext
     (by change C ((unop s).fst*(unop r).fst)•p.1 =
          C (unop r).fst•(C (unop s).fst•p.1)
         rw [map_mul,mul_comm,mul_smul])
     (by change C ((unop s).fst*(unop r).fst)•p.2 +
          je hd (unop s*unop r)•p.1 =
          C (unop r).fst•(C (unop s).fst•p.2+je hd (unop s)•p.1) +
           je hd (unop r)•(C (unop s).fst•p.1)
         rw [jg,map_mul,smul_add,add_smul,← mul_smul,← mul_smul,← mul_smul,
          mul_comm (C (unop s).fst) (C (unop r).fst),
          mul_comm (C (unop s).fst) (je hd (unop r))]
         abel)
    smul_zero:=fun _=>Prod.ext (smul_zero _)
     (by change _•(0: U)+_•(0: U)=0; rw [smul_zero,smul_zero,add_zero])
    smul_add:=fun _ p q=>Prod.ext (smul_add _ p.1 q.1)
     (by change _•(p.2+q.2)+_•(p.1+q.1)=(_+_)+(_+_)
         rw [smul_add,smul_add]; abel)
    add_smul:=fun r s p=>Prod.ext
     (by change C ((unop r).fst+(unop s).fst)•p.1=_•p.1+_•p.1; rw [map_add,add_smul])
     (by change C ((unop r).fst+(unop s).fst)•p.2 +
          je hd (unop r+unop s)•p.1=(_+_)+(_+_)
         rw [map_add,jf,add_smul,add_smul]; abel)
    zero_smul:=fun p=>Prod.ext
     (by change C (0: k)•p.1=0; rw [map_zero,zero_smul])
     (by change C (0: k)•p.2+je hd 0•p.1=0
         have h0: je hd (0: TPl k d)=0 := by simp [je]
         rw [map_zero,zero_smul,h0,zero_smul,add_zero]) }⟩
private noncomputable def jh {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d)
 (U : Type u) [AddCommGroup U] [Module (Polynomial k) U] : ModuleCat.{u} (TPl k d)ᵐᵒᵖ :=
 letI:=(jh0 (k:=k) hd U).v; mco (TPl k d)ᵐᵒᵖ (U × U)
private noncomputable def ji {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d)
 {U V : Type u} [AddCommGroup U] [Module (Polynomial k) U]
 [AddCommGroup V] [Module (Polynomial k) V] (f : U →ₗ[Polynomial k] V) :
 jh (k := k) hd U ⟶ jh (k := k) hd V :=
 letI:=(jh (k:=k) hd U).isModule; letI:=(jh (k:=k) hd V).isModule
 moh (X:=jh (k:=k) hd U) (Y:=jh (k:=k) hd V)
  { toFun := fun p => (f p.1, f p.2)
    map_add':=fun p q=>Prod.ext (f.map_add p.1 q.1) (f.map_add p.2 q.2)
    map_smul':=fun r p=>Prod.ext (f.map_smul (C (unop r).fst) p.1)
     (by change f (C (unop r).fst•p.2 +
          je hd (unop r)•p.1) =
          C (unop r).fst•f p.2+je hd (unop r)•f p.1
         rw [f.map_add,f.map_smul,f.map_smul]) }
private abbrev Jb {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (N : ModuleCat.{u} (TPl k d)) :=
 BT (TPl k d) (jh (k := k) hd (Polynomial k)) N
private abbrev Js {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (N : ModuleCat.{u} (TPl k d))
 [Module (Polynomial k) (Jb hd N)] :=
 ∀ (f: Polynomial k) (x: Jb hd N),f • x = balancedRTensor (ji (k:=
   k) hd (mulLeft (Polynomial k) f)).hom N x
private lemma jj1a {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (N : ModuleCat.{u} (TPl k d))
 [i0 : Module (Polynomial k) (Jb hd N)] (h0 : Js hd N) (A : Type u) [AddCommGroup A]
 [Module (Polynomial k) A] :
 ∃ f : BT (TPl k d) (jh (k := k) hd A) N →+ TensorProduct (Polynomial k) A (Jb hd N),
  ∀ (u: A × A) (n: N), f (balancedTmul _ (M:=jh (k:=k) hd A) u n) =
   u.1 ⊗ₜ[Polynomial k] balancedTmul _ (M:=jh (k:=k) hd (Polynomial k)) (1, 0) n +
    u.2 ⊗ₜ[Polynomial k] balancedTmul _ (M:=jh (k:=k) hd (Polynomial k)) (0, 1) n :=
⟨(
 let V:=jh (k:=k) hd (Polynomial k); let e1: V:=((1: Polynomial k),0)
 let e0: V:=(0,(1: Polynomial k))
 let t:=@TensorProduct.mk (Polynomial k) _ A (Jb hd N) _ _ _ i0
 have p (x: A) a b:=@TensorProduct.tmul_add (Polynomial k) _ A (Jb hd N) _ _ _ i0 x a b
 have q (x y: A) b:=@TensorProduct.add_tmul (Polynomial k) _ A (Jb hd N) _ _ _ i0 x y b
 have s (f: Polynomial k) a b: (f•a) ⊗ₜ[Polynomial k] b=a ⊗ₜ[Polynomial k] (f•b) :=
  (dcf (t.map_smul f a) b).trans ((t a).map_smul f b).symm
 qk (M:=jh (k:=k) hd A) (N:=N) (amk (fun u: A × A=>amk
   (fun n=>u.1 ⊗ₜ[Polynomial k] balancedTmul _ e1 n+u.2 ⊗ₜ[Polynomial k] balancedTmul _ e0 n)
   fun x y=>(congrArg₂ (· + ·) ((congrArg _ (qc e1 x y)).trans (p u.1 _ _))
    ((congrArg _ (qc e0 x y)).trans (p u.2 _ _))).trans (add_add_add_comm _ _ _ _))
  fun x y=>axt fun _=>(congrArg₂ (· + ·) (q x.1 y.1 _) (q x.2 y.2 _)).trans
   (add_add_add_comm _ _ _ _))
  fun r (u: A × A) n =>
   ((congrArg₂ (· + ·) (s (C r.fst) u.1 _) ((q (C r.fst•u.2) (je hd r•u.1) _).trans
    (congrArg₂ (· + ·) (s _ u.2 _) (s _ u.1 _)))).trans ((add_assoc _ _ _).symm.trans
    (add_right_comm _ _ _))).trans (congrArg₂ (· + ·) ((p u.1 _ _).symm.trans
     (congrArg (u.1 ⊗ₜ[Polynomial k] ·) ((congrArg₂ (· + ·) (h0 _ _) (h0 _ _)).trans ((qb (M:=V)
      (C r.fst*1,C r.fst*0) (je hd r*0,je hd r*1) n).symm.trans ((congrArg (balancedTmul _ (M:=
        V) · n)
      (Prod.ext (by change _+_*0=C r.fst*1; ring) (by change _*0+_*1=_*0+je hd r*1; ring))).trans
      (qa (M:=V) r e1 n)))))) (congrArg (u.2 ⊗ₜ[Polynomial k] ·) ((h0 _ _).trans ((congrArg
      (balancedTmul _ (M:=V) · n) (show (C r.fst*0,C r.fst*1)=op r•e0 from Prod.ext rfl
       (by change C r.fst*1=C r.fst*1+je hd r*0; ring))).trans (qa (M:=V) r e0 n)))))), fun _ _ =>
        rfl⟩
private lemma jj2a {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) (N : ModuleCat.{u} (TPl k d))
 [i0 : Module (Polynomial k) (Jb hd N)] (h0 : Js hd N) (A : Type u) [AddCommGroup A]
 [Module (Polynomial k) A] :
 ∃ f : TensorProduct (Polynomial k) A (Jb hd N) →+ BT (TPl k d) (jh (k := k) hd A) N,
  ∀ (a: A) (v: Polynomial k × Polynomial k) (n: N),
   f (a ⊗ₜ[Polynomial k] balancedTmul _ (M:=jh (k:=k) hd (Polynomial k)) v n) =
    balancedTmul _ (M:=jh (k:=k) hd A) (v.1 • a, v.2 • a) n :=
⟨(
 let V:=jh (k:=k) hd (Polynomial k); let M:=jh (k:=k) hd A
 let ph (a: A): Jb hd N →+ BT _ M N:=qk (M:=V) (N:=N) (amk (fun v: Polynomial k × Polynomial k=>amk
   (fun n=>balancedTmul _ (M:=M) (v.1•a,v.2•a) n) (qc (M:=M) _))
  fun x y=>axt fun n=>(congrArg (balancedTmul _ (M:=M) · n)
   (Prod.ext (add_smul x.1 y.1 a) (add_smul x.2 y.2 a))).trans (qb (M:=M) _ _ n))
  fun r (v: Polynomial k × Polynomial k) n=>(congrArg (balancedTmul _ (M:=M) · n)
   (Prod.ext (by change (C r.fst*v.1)•a=_; exact mul_smul _ _ a)
    (by change (C r.fst*v.2+je hd r*v.1)•a=_; rw [add_smul,mul_smul,mul_smul]; rfl))).trans
   (qa (M:=M) r (v.1•a,v.2•a) n)
 @TensorProduct.liftAddHom (Polynomial k) _ A (Jb hd N) (BT _ M N) _ _ _ _ i0
  (amk ph fun x y=>axt <| qi (by rw [map_zero,AddMonoidHom.add_apply,map_zero,map_zero,add_zero])
   (fun (v: Polynomial k × Polynomial k) n=>(congrArg (balancedTmul _ (M:=M) · n)
    (Prod.ext (smul_add v.1 x y) (smul_add v.2 x y))).trans (qb (M:=M) (v.1•x,v.2•x) _ n))
   fun _ _ a b => by
    change ph _ (_+_)=ph x _+ph y _; rw [map_add,map_add,map_add]
    exact (congrArg₂ (· + ·) a b).trans (add_add_add_comm _ _ _ _))
  fun f a=>qi (by change ph _ 0=ph a (f•0); rw [smul_zero,map_zero,map_zero])
   (fun (v: Polynomial k × Polynomial k) n=>(congrArg (balancedTmul _ (M:=M) · n)
    (show (v.1•f•a,v.2•f•a)=((f*v.1)•a,(f*v.2)•a) from Prod.ext
     ((mul_smul v.1 f a).symm.trans (congrArg (·•a) (mul_comm v.1 f)))
     ((mul_smul v.2 f a).symm.trans (congrArg (·•a) (mul_comm v.2 f))))).trans
    (congrArg (ph a) (h0 f (balancedTmul _ (M:=V) v n))).symm)
   fun _ _ u w => by
    change ph _ _=ph a (f•_); rw [smul_add,map_add,map_add]; exact congrArg₂ (· + ·) u w),fun _ _
     _ => rfl⟩
private lemma jj {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d) {U W : Type u} [AddCommGroup U]
 [Module (Polynomial k) U] [AddCommGroup W] [Module (Polynomial k) W] (g : U →ₗ[Polynomial k] W)
 (hg : ∀ (B : Type u) [AddCommGroup B] [Module (Polynomial k) B], Injective (rTensor B g))
 (N : ModuleCat.{u} (TPl k d)) [i0 : Module (Polynomial k) (Jb hd N)] (h0 : Js hd N) :
 Injective (balancedRTensor (ji hd g).hom N) := by
 let M:=jh (k:=k) hd U
 obtain ⟨fU,h1U⟩:=jj1a hd N h0 U; obtain ⟨fW,h1W⟩:=jj1a hd N h0 W; obtain ⟨gU,h2⟩:=jj2a hd N h0 U
 have hli: ∀ z, gU (fU z)=z:=qi (by rw [map_zero,map_zero])
  (fun (u: U × U) n=>by
   rw [h1U,map_add,h2 u.1 (1,0) n,h2 u.2 (0,1) n]
   exact (congrArg₂ (· + ·) (congrArg (balancedTmul _ (M:=M) · n)
     (Prod.ext (one_smul _ _) (zero_smul _ _)))
    (congrArg (balancedTmul _ (M:=M) · n) (Prod.ext (zero_smul _ _) (one_smul _ _)))).trans
    ((qb (M:=M) (u.1,0) (0,u.2) n).symm.trans (congrArg (balancedTmul _ (M:=M) · n)
     (Prod.ext (add_zero _) (zero_add _))))) fun _ _ a b=>by rw [map_add,map_add,a,b]
 have rt:=@LinearMap.rTensor_tmul (Polynomial k) _ (Jb hd N) U W _ _ _ i0 _ _ g
 have hc: fW.comp (balancedRTensor (ji hd g).hom N)=(rTensor (Jb hd N) g).toAddMonoidHom.comp fU :=
  qj fun (u: U × U) n=>by
   change fW (balancedTmul _ (M:=jh (k:=k) hd W) (g u.1,g u.2) n)=rTensor _ g (fU _)
   rw [h1W,h1U,map_add,rt,rt]
 intro x y h; rw [← hli x,← hli y,hg (Jb hd N) ((dcf hc x).symm.trans ((congrArg _ h).trans
  (dcf hc y)))]
private lemma jk {k : Type u} [Field k] {d : ℕ} (hd : 2 ≤ d)
 {U W : Type u} [AddCommGroup U] [Module (Polynomial k) U]
 [AddCommGroup W] [Module (Polynomial k) W] (g : U →ₗ[Polynomial k] W)
 (hflat : ∀ (B : Type u) [AddCommGroup B] [Module (Polynomial k) B], Injective (rTensor B g))
 (N : ModuleCat.{u} (TPl k d)) :
 Injective (balancedRTensor (ji hd g).hom N) := by
 let V:=jh (k:=k) hd (Polynomial k); let BN:=BT
  (TPl k d) V N
 let sm: Polynomial k→(BN →+ BN):=fun f=>balancedRTensor (ji (k:=
   k) hd (mulLeft (Polynomial k) f)).hom N
 have hBN_mod: ∃ (inst: Module (Polynomial k) BN),
  ∀ (f: Polynomial k) (x: BN),@SMul.smul _ _ inst.toSMul f x=sm f x :=
  ⟨{
   smul:=fun f x=>sm f x
   one_smul:=qi (map_zero (sm 1)) (fun (v: Polynomial k × Polynomial k) n=>
     congrArg (balancedTmul (TPl k d) (M:=V) · n)
     (Prod.ext (one_mul v.1) (one_mul v.2)))
    fun x y h₁ h₂=>(map_add (sm 1) x y).trans (congrArg₂ (· + ·) h₁ h₂)
   mul_smul:=fun f1 f2=>qi
    (by change sm (f1*f2) 0=sm f1 (sm f2 0); rw [map_zero,map_zero,map_zero])
    (fun (v: Polynomial k × Polynomial k) n=>congrArg (balancedTmul (TPl k d) (M:=V) · n)
     (Prod.ext (mul_assoc f1 f2 v.1) (mul_assoc f1 f2 v.2)))
    fun x y h₁ h₂ => by
     change sm (f1*f2) (x+y)=sm f1 (sm f2 (x+y))
     rw [map_add,map_add,map_add]; exact congrArg₂ (· + ·) h₁ h₂
   smul_zero:=fun f=>map_zero (sm f)
   smul_add:=fun f=>map_add (sm f)
   add_smul:=fun f1 f2=>qi
    (by change sm (f1+f2) 0=sm f1 0+sm f2 0; rw [map_zero,map_zero,map_zero,add_zero])
    (fun v n=>(congrArg (balancedTmul (TPl k d) (M:=V) · n)
     (Prod.ext (add_mul f1 f2 v.1) (add_mul f1 f2 v.2))).trans
     (qb (M:=V) (f1*v.1,f1*v.2) (f2*v.1,f2*v.2) n))
    fun x y (h₁: sm (f1+f2) x=sm f1 x+sm f2 x)
     (h₂: sm (f1+f2) y=sm f1 y+sm f2 y)=>by
     change sm (f1+f2) (x+y)=sm f1 (x+y)+sm f2 (x+y); rw [map_add,map_add,map_add,h₁,h₂]; abel
   zero_smul:=qi (map_zero (sm 0)) (fun v n=>(congrArg (balancedTmul (TPl k d) (M:=V) · n)
     (Prod.ext (zero_mul v.1) (zero_mul v.2))).trans (qd (M:=V) n))
    fun x y (h₁: sm 0 x=0) (h₂: sm 0 y=0) =>
     (map_add (sm 0) x y).trans (by rw [h₁,h₂,add_zero]) },fun _ _=>rfl⟩
 obtain ⟨_,hBN_smul⟩:=hBN_mod; exact @jj k _ d hd U W _ _ _ _ g (by assumption) N _ hBN_smul
private lemma jl3 {R : Type u} [Ring R] (V : ModuleCat.{u} Rᵐᵒᵖ) (e1 e2 : Rᵐᵒᵖ)
 {G : Type u} [AddCommGroup G] (P : V →+ G)
 (hR : rrm R ∈ {X : ModuleCat.{u} Rᵐᵒᵖ | ∀ (ph : X ⟶ V) (z : X), (∃ w, e2 • z = e1 • w) →
  P (ph z)=0}) :
 ICS {X : ModuleCat.{u} Rᵐᵒᵖ | ∀ (ph : X ⟶ V) (z : X), (∃ w, e2 • z = e1 • w) → P (ph z) = 0} := by
 have hiso: ∀ ⦃A B: ModuleCat.{u} Rᵐᵒᵖ⦄,
  (∀ (ph: A ⟶ V) (z: A),(∃ w,e2•z=e1•w)→P (ph z)=0)→Nonempty (A ≅ B) →
   ∀ (ph: B ⟶ V) (z: B),(∃ w,e2•z=e1•w)→P (ph z)=0:=fun _ B hA ⟨e⟩ ph z ⟨w,hzw⟩ => by
  have h0:=hA (e.hom≫ph) (e.inv z) ⟨e.inv w,by rw [← map_smul,← map_smul,hzw]⟩
  have h1: e.hom (e.inv z)=z:=congrArg (fun q: B ⟶ B=>q.hom z) e.inv_hom_id
  simpa only [ModuleCat.hom_comp,LinearMap.comp_apply,h1] using h0
 refine ⟨hiso, ?_, ?_, ?_, ⟨rrm R,hR,ze R⟩⟩
 · intro ι F hF c ⟨hc⟩; classical
   refine hiso (fun ph z ⟨w,hzw⟩ => ?_) ⟨cpu (zj F) hc⟩; let z': ⨁ j,↥(F j):=z
   have hsum: ph.hom z'=∑ i∈z'.support,ph.hom (lof Rᵐᵒᵖ ι (fun j=>↥(F j)) i (z' i)) := by
    conv_lhs=>rw [zm Rᵐᵒᵖ z']
    exact map_sum ph.hom _ _
   change P (ph.hom z')=0; rw [hsum,map_sum]; let w': ⨁ j,↥(F j):=w
   exact fsz fun i _=>hF i (moh (lof Rᵐᵒᵖ ι (fun j=>↥(F j)) i)≫ph) (z' i) ⟨w' i,
    (dsm e2 z' i).symm.trans ((congrArg (fun g: ⨁ j,↥(F j)=>g i) hzw).trans (dsm e1 w' i))⟩
 · intro J _ _ F hF c ⟨hc⟩; refine hiso (fun ph z ⟨w,hzw⟩ => ?_) ⟨cpu (fci.{u,u} F) hc⟩
   obtain ⟨j1,z1,rfl⟩:=fms F z; obtain ⟨j2,w2,rfl⟩:=fms F w
   let j3:=ifm j1 j2; let u1: j1 ⟶ j3:=ltm j1 j2; let u2: j2 ⟶ j3:=rtm j1 j2
   have heq: fmk F ⟨j3,e2•F.map u1 z1⟩=fmk F ⟨j3,e1•F.map u2 w2⟩ :=
    (fcs F e2 ⟨j3,F.map u1 z1⟩).symm.trans
     (((by rw [fmm F u1 z1,fmm F u2 w2]; exact hzw): _=_).trans (fcs F e1 ⟨j3,F.map u2 w2⟩))
   obtain ⟨j4,v1,v2,hv⟩:=(zz F _ _).1 heq; let j5:=IsFiltered.coeq v1 v2
   let e: j4 ⟶ j5:=IsFiltered.coeqHom v1 v2; have hve: v1≫e=v2≫e:=icc v1 v2
   have hv': e2•F.map (u1≫v1≫e) z1=e1•F.map (u2≫v1≫e) w2 := by
    have h0:=congrArg (F.map e) hv; simp only [map_smul,F.map_comp,ModuleCat.comp_apply] at h0 ⊢
    have h2:=congrArg (fun q: j3 ⟶ j5=>(F.map q).hom (F.map u2 w2)) hve.symm
    simp only [F.map_comp,ModuleCat.comp_apply] at h2; rwa [← h2]
   rw [← fmm F (u1≫v1≫e) z1]
   exact hF j5 (fcm.{u,u} F j5≫ph) (F.map (u1≫v1≫e) z1) ⟨F.map (u2≫v1≫e) w2,hv'⟩
 · intro A B i r hir hA ph z ⟨w,hzw⟩
   have h:=hA (r≫ph) (i z) ⟨i w,by rw [← map_smul,← map_smul,hzw]⟩
   have hri: r (i z)=z:=congrArg (fun q: B ⟶ B=>q z) hir
   simpa only [ModuleCat.comp_apply,hri] using h
private lemma jl1 (k : Type u) [Field k] :
 ∃ (Chat : Type u) (_ : AddCommGroup Chat) (_ : Module (Polynomial k) Chat)
  (diag: Polynomial k →ₗ[Polynomial k] Chat), Injective diag ∧
   (∀ (B: Type u) [AddCommGroup B] [Module (Polynomial k) B], Injective (rTensor B diag)) ∧
   (∀ ps: Chat →ₗ[Polynomial k] Polynomial k, ps=0) := by
 let Irr := {p: Polynomial k // p.Monic∧Irreducible p}; let Chat: Type u := ∀ p: Irr, kx p.1
 let: Module (Polynomial k) Chat:=mco0 Chat (RingHom.pi fun p: Irr=>kz p.1)
 let diag: Polynomial k →ₗ[Polynomial k] Chat :=
  { toFun := fun f p => kz p.1 f
    map_add':=fun f g=>funext fun p=>map_add _ f g
    map_smul':=fun f g=>funext fun p=>map_mul _ f g }
 have hXirr: Irr:=⟨Polynomial.X,Polynomial.monic_X,Polynomial.irreducible_X⟩
 have hdiag_inj: Injective diag:=fun f g h =>
  jc hXirr.2.1 hXirr.2.2 (congrArg (fun x: Chat=>x hXirr) h)
 let Qpoly:=Chat ⧸ range diag
 have hQpoly_tf: Submodule.torsion (Polynomial k) Qpoly = ⊥ := by
  rw [eq_bot_iff]; intro q hq; obtain ⟨⟨f,hf_nzd⟩,hfq⟩:=hq
  have hf0: f≠0:=mem_nonZeroDivisors_iff_ne_zero.1 hf_nzd
  obtain ⟨x,rfl⟩:=mkQ_surjective _ q; obtain ⟨g,hg⟩:=(sez _).1 hfq
  have hdvd: f∣g := by
   by_cases hg0: g=0
   · simp [hg0]
   have hpow_dvd: ∀ (p: Polynomial k),p.Monic→Irreducible p →
    ∀ m: ℕ,p ^ m∣f→p ^ m∣g := by
    intro p hpm hpi m hpf; obtain ⟨h,rfl⟩:=hpf; let pI: Irr:=⟨p,hpm,hpi⟩
    have hcoord: kz p g=kz p (p ^ m*h)*x pI:=congrArg (fun z: Chat=>z pI) hg
    have hm0: qmk (isp ({p ^ m}: Set (Polynomial k))) g=0 := by
     have:=congrArg (fun z: kx p=>z.1 m) hcoord
     change qmk _ g=(qmk _ (p ^ m)*qmk _ h)*(x pI).1 m at this
     have hp0: qmk (isp ({p ^ m}: Set (Polynomial k))) (p ^ m)=0 :=
      qez.2 (iss rfl)
     rw [hp0,zero_mul,zero_mul] at this; exact this
    exact mss.1 (qez.1 hm0)
   have hind: ∀ (n: ℕ) (f1: Polynomial k),f1.natDegree=n→f1≠0 →
    (∀ (p: Polynomial k),p.Monic→Irreducible p→∀ m: ℕ,p ^ m∣f1→p ^ m∣g)→f1∣g := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
     intro f1 hdeg hf₁ hall; by_cases hu: IsUnit f1
     · exact hu.dvd
     · obtain ⟨q₀,hq₀,hq₀f⟩:=WfDvdMonoid.exists_irreducible_factor hu hf₁
       have hlc: q₀.leadingCoeff≠0:=Polynomial.leadingCoeff_ne_zero.2 hq₀.ne_zero
       let p:=plc q₀.leadingCoeff⁻¹ * q₀
       have hpm: p.Monic := by
        rw [Polynomial.Monic,Polynomial.leadingCoeff_mul,Polynomial.leadingCoeff_C,
         inv_mul_cancel₀ hlc]
       have hpi: Irreducible p:=(irreducible_isUnit_mul
         (IsUnit.map plc (Ne.isUnit (inv_ne_zero hlc)))).2 hq₀
       have hpf: p∣f1 := by
        obtain ⟨r,rfl⟩:=hq₀f
        exact ⟨plc q₀.leadingCoeff*r,by
         calc q₀*r=q₀*(plc (q₀.leadingCoeff⁻¹ * q₀.leadingCoeff)*r) := by
                rw [inv_mul_cancel₀ hlc,Polynomial.C_1,one_mul]
           _=p*(plc q₀.leadingCoeff*r) := by dsimp [p]; rw [Polynomial.C_mul]; ring⟩
       have hbdd: ∀ m: ℕ,p ^ m∣f1→m≤n := by
        intro m hm; have hle:=Polynomial.natDegree_le_of_dvd hm hf₁
        rw [hdeg,hpm.natDegree_pow] at hle
        have hp1: 1≤p.natDegree:=Nat.succ_le_of_lt hpi.natDegree_pos
        exact le_trans (Nat.le_mul_of_pos_right m hp1) hle
       have hex_not: ∃ m: ℕ,¬ (p ^ (m+1)∣f1) :=
        ⟨n,fun h=>by have:=hbdd (n+1) h; omega⟩
       classical
       let e:=Nat.find hex_not; have hpe_not: ¬ (p ^ (e+1)∣f1):=find_spec hex_not
       have he_pos: 1≤e := by
        by_contra h0; have: e=0 := by omega
        rw [this,zero_add,pow_one] at hpe_not; exact hpe_not hpf
       have hpe_dvd: p ^ e∣f1 := by
        obtain ⟨e₀,he₀⟩:=Nat.exists_eq_succ_of_ne_zero (by omega: e≠0)
        have hm:=Classical.not_not.1 (find_min hex_not (by omega: e₀<e)); rwa [he₀]
       obtain ⟨f2,rf₁⟩:=hpe_dvd; have hf₂0: f2≠0:=fun h0=>hf₁ (by rw [rf₁,h0,mul_zero])
       have hpf₂: ¬ (p∣f2):=fun hd =>
        hpe_not (by rw [rf₁,pow_succ]; exact mul_dvd_mul_left _ hd)
       have hdeg₂: f2.natDegree<n := by
        have hd1:=Polynomial.natDegree_mul (pow_ne_zero e hpi.ne_zero) hf₂0
        rw [← rf₁,hdeg,hpm.natDegree_pow] at hd1
        have hp1: 1≤p.natDegree:=Nat.succ_le_of_lt hpi.natDegree_pos
        have: 1≤e*p.natDegree:=Nat.mul_pos he_pos hp1; omega
       have hf₂_dvd: f2∣g:=ih f2.natDegree hdeg₂ f2 rfl hf₂0 fun q hqm hqi m hqf₂ =>
        hall q hqm hqi m (rf₁ ▸ dvd_mul_of_dvd_right hqf₂ (p ^ e))
       have hpe_g: p ^ e∣g:=hall p hpm hpi e (rf₁ ▸ dvd_mul_right _ _)
       have hcop: IsCoprime (p ^ e) f2:=((cin hpi).2 hpf₂).pow_left; rw [rf₁]
       exact hcop.mul_dvd hpe_g hf₂_dvd
   exact hind f.natDegree f rfl hf0 hpow_dvd
  obtain ⟨c,rfl⟩:=hdvd; apply (sez _).2
  refine ⟨c,funext fun p => ?_⟩
  have hcoord: kz p.1 f*kz p.1 c=kz p.1 f*x p := by
   have h1: kz p.1 (f*c)=kz p.1 f*x p:=congrArg (fun z: Chat=>z p) hg; rwa [map_mul] at h1
  have hfp0: kz p.1 f≠0:=fun h0=>hf0 (jc p.2.1 p.2.2 (h0.trans (map_zero _).symm))
  have hsub0: kz p.1 f*(kz p.1 c - x p)=0 := by rw [mul_sub,hcoord,sub_self]
  by_contra hne; exact jb p.2.2 hfp0 (sub_ne_zero.2 hne) hsub0
 have: Flat (Polynomial k) Qpoly :=
  (Module.Flat.flat_iff_torsion_eq_bot_of_isBezout (R:=Polynomial k) (M:=Qpoly)).2 hQpoly_tf
 have hhom_zero: ∀ ps: Chat →ₗ[Polynomial k] Polynomial k, ps=0 := by
  classical
  obtain ⟨q1,hq₁⟩:=(kw k).nonempty
  obtain ⟨q2,hq₂,hq₂₁⟩:=((kw k).sdiff (Set.finite_singleton q1)).nonempty
  have hne: q2≠q1:=fun h=>hq₂₁ (h ▸ rfl)
  let p1: Irr:=⟨q1,hq₁⟩; have hpoly_zero: ∀ (q: Polynomial k),q.Monic→Irreducible q →
   ∀ f: Polynomial k,(∀ n: ℕ,q ^ n∣f)→f=0 := by
   intro q hqm hqi f hdvd; by_contra hf
   have hle:=Polynomial.natDegree_le_of_dvd (hdvd (f.natDegree+1)) hf
   rw [hqm.natDegree_pow] at hle; have hq1: 1≤q.natDegree:=hqi.natDegree_pos
   have:=Nat.le_mul_of_pos_right (f.natDegree+1) hq1; omega
  intro ps; refine lxt fun x => ?_
  let x1: Chat:=fun p=>if h: p=p1 then h ▸ x p1 else 0
  let x₂: Chat:=fun p=>if p=p1 then 0 else x p
  have hx: x=x1+x₂:=funext fun p=>by
   change x p=x1 p+x₂ p; by_cases h: p=p1
   · subst h; simp [x1,x₂]
   · simp [x1,x₂,h]
  have hψ₁: ps x1=0 := by
   refine hpoly_zero q2 hq₂.1 hq₂.2 (ps x1) fun n => ?_
   obtain ⟨u,hu⟩:=(jd hq₁.1 hq₁.2 hq₂.1 hq₂.2 hne).pow n
   let y: Chat:=fun p=>if h: p=p1 then h ▸ ((↑u⁻¹: kx q1)*x p1) else 0
   have hy: (q2 ^ n)•y=x1:=funext fun p=>by
    by_cases h: p=p1
    · subst h
      have h1: (kz q1 (q2 ^ n))*((↑u⁻¹: kx q1)*x p1)=x p1 := by
       rw [map_pow,← hu,← mul_assoc,umi,one_mul]
      change kz p1.1 (q2 ^ n)*y p1=x1 p1; simp only [y,x1,dite_true]; exact h1
    · exact show kz p.1 (q2 ^ n)*y p=x1 p by simp [y,x1,h]
   exact ⟨ps y,by rw [← hy,map_smul,smul_eq_mul]⟩
  have u3: ps x₂=0 := by
   refine hpoly_zero q1 hq₁.1 hq₁.2 (ps x₂) fun n => ?_
   have hinv: ∀ p: Irr,p≠p1→∃ w: kx p.1,kz p.1 (q1 ^ n)*w=x p := by
    intro p hp; have hne': q1≠p.1:=fun h=>hp (sxt h.symm)
    obtain ⟨u,hu⟩:=(jd p.2.1 p.2.2 hq₁.1 hq₁.2 hne').pow n
    exact ⟨↑u⁻¹ * x p,by rw [map_pow,← hu,← mul_assoc,umi,one_mul]⟩
   let y: Chat:=fun p=>if h: p=p1 then 0 else Classical.choose (hinv p h)
   have hy: (q1 ^ n)•y=x₂:=funext fun p=>by
    change kz p.1 (q1 ^ n)*y p=x₂ p; by_cases h: p=p1
    · simp [y,x₂,h]
    · simp only [y,x₂,h,dite_false,if_false,Classical.choose_spec (hinv p h)]
   exact ⟨ps y,by rw [← hy,map_smul,smul_eq_mul]⟩
  change ps x=0; rw [hx,map_add,hψ₁,u3,add_zero]
 exact ⟨Chat, inferInstance, inferInstance, diag, hdiag_inj, fun B _ _ =>
  vy (C:=Qpoly) hdiag_inj (LinearMap.exact_iff.2 (Submodule.ker_mkQ _)) (mkQ_surjective _) B,
  hhom_zero⟩
private lemma jl (k : Type u) [Field k] {d : ℕ} (hd : 2 ≤ d) : ∃ M : ModuleCat.{u} (TPl k d)ᵐᵒᵖ,
  leftOrth (rightOrth ({M} : Set (ModuleCat.{u} (TPl k d)ᵐᵒᵖ))) ≠
   colimitClosure ({M} : Set (ModuleCat.{u} (TPl k d)ᵐᵒᵖ)) := by
 let i0: Fin d:=⟨0,by omega⟩; let i1: Fin d:=⟨1,by omega⟩
 have hi01: i0 ≠ i1:=fun h=>Nat.zero_ne_one (congrArg Fin.val h)
 let e1: (TPl k d)ᵐᵒᵖ := op (inr (Pi.single i0 (1: k))); let e2: (TPl k d)ᵐᵒᵖ := op (inr (Pi.single
   i1 (1: k)))
 let kron: ∀ (U: Type u) [AddCommGroup U] [Module (Polynomial k) U],ModuleCat.{u} (TPl k d)ᵐᵒᵖ :=
   fun U _ _=>jh hd U
 obtain ⟨Chat, _, _, diag, hdiag_inj, hdiag_flat, hhom_zero⟩ := jl1 k
 let M: ModuleCat.{u} (TPl k d)ᵐᵒᵖ := kron Chat; let V: ModuleCat.{u} (TPl k d)ᵐᵒᵖ := kron
   (Polynomial k)
 let kd: V ⟶ M:=ji hd diag
 have hkd_inj: Injective kd.hom:=fun (p q: Polynomial k × Polynomial k) h =>
  Prod.ext (hdiag_inj (congrArg (fun z: Chat × Chat=>z.1) h))
   (hdiag_inj (congrArg (fun z: Chat × Chat=>z.2) h))
 have hkd_pure: ∀ N: ModuleCat.{u} (TPl k d), Injective (balancedRTensor kd.hom N) :=
  jk hd diag hdiag_flat
 have hV_gal: V∈leftOrth (rightOrth ({M} : Set _)) :=
  ((galoisClosure_mod_purity_closures ({M}: Set _)).1 (qv kd hkd_inj) hkd_pure
   (qw ({M}: Set _) rfl)).1
 have hV_not_col: V ∉ colimitClosure ({M} : Set _) := by
  let K2: Set (ModuleCat.{u} (TPl k d)ᵐᵒᵖ) :=
   {X | ∀ (ph: X ⟶ V) (z: X),(∃ w: X,e2•z=e1•w)→(ph z).1=0}
  have he₁_act: ∀ {U: Type u} [AddCommGroup U] [Module (Polynomial k) U] (p: kron U),
   e1•p=((0: U),p.1):=fun {U} _ _ p => by
   refine Prod.ext (by change plc (0: k)•p.1=0; rw [map_zero,zero_smul]) ?_
   change plc 0•p.2+(plc ((Pi.single i0 (1: k): Fin d→k) i0) +
     plc ((Pi.single i0 (1: k): Fin d→k) i1)*Polynomial.X)•p.1=p.1
   have hs0: (Pi.single i0 (1: k): Fin d→k) i0=1 :=
    @Pi.single_eq_same (Fin d) (fun _=>k) _ _ i0 (1: k)
   have hs1: (Pi.single i0 (1: k): Fin d→k) i1=0 :=
    @Pi.single_eq_of_ne (Fin d) (fun _=>k) _ _ i0 i1 hi01.symm (1: k)
   rw [map_zero,zero_smul,zero_add,hs0,hs1,map_zero,zero_mul,add_zero,map_one,
    one_smul]
  have he₂_act: ∀ {U: Type u} [AddCommGroup U] [Module (Polynomial k) U] (p: kron U),
   e2•p=((0: U),Polynomial.X•p.1):=fun {U} _ _ p => by
   refine Prod.ext (by change plc (0: k)•p.1=0; rw [map_zero,zero_smul]) ?_
   change plc (0: k)•p.2+(plc ((Pi.single i1 (1: k): Fin d→k) i0) +
     plc ((Pi.single i1 (1: k): Fin d→k) i1)*Polynomial.X)•p.1 =
    (Polynomial.X: Polynomial k)•p.1
   have hs0: (Pi.single i1 (1: k): Fin d→k) i0=0 :=
    @Pi.single_eq_of_ne (Fin d) (fun _=>k) _ _ i1 i0 hi01 (1: k)
   have hs1: (Pi.single i1 (1: k): Fin d→k) i1=1 :=
    @Pi.single_eq_same (Fin d) (fun _=>k) _ _ i1 (1: k)
   rw [map_zero,zero_smul,zero_add,hs0,hs1,map_zero,zero_add,map_one,one_mul]
  have hM𝒢: M∈K2 := by
   intro ph z _
   have h02: ∀ u: Chat,ph ((0: Chat),u)=(0,(ph (u,0)).1):=fun u=>by
    have h: (((0: Chat),u): ↥M) =
     @HSMul.hSMul _ _ _ (@instHSMul _ _ M.isModule.toSMul) e1 (u,(0: Chat)) :=
     (he₁_act (u,0)).symm
    exact (congrArg ph.hom h).trans ((ph.hom.map_smul e1 (u,(0: Chat))).trans (he₁_act _))
   let Xk: Polynomial k:=Polynomial.X
   have hX_comm: ∀ u: Chat,(ph (Xk•u,0)).1=Xk*(ph (u,0)).1 := by
    intro u; have h1: ph ((0: Chat),Xk•u)=(0,(ph (Xk•u,0)).1):=h02 (Xk•u)
    have h2: ph ((0: Chat),Xk•u)=(0,Xk*(ph (u,0)).1) := by
     have h: (((0: Chat),Xk•u): ↥M) =
      @HSMul.hSMul _ _ _ (@instHSMul _ _ M.isModule.toSMul) e2 (u,(0: Chat)) :=
      (he₂_act (u,0)).symm
     exact (congrArg ph.hom h).trans ((ph.hom.map_smul e2 (u,(0: Chat))).trans (he₂_act _))
    exact congrArg Prod.snd (h1.symm.trans h2)
   have hC_comm: ∀ (c: k) (u: Chat),(ph (plc c•u,0)).1 =
    plc c*(ph (u,0)).1 := by
    intro c u; let rc: (TPl k d)ᵐᵒᵖ:=op (inl c: TPl k d); have h: (((plc c•u,(0: Chat))): ↥M) =
     @HSMul.hSMul _ _ _ (@instHSMul _ _ M.isModule.toSMul) rc (u,(0: Chat)) :=
     Prod.ext rfl (by
      change (0: Chat)=plc c•(0: Chat)+je hd (inl c)•u
      have hk0: je hd (inl c)=0 := by simp [je]
      rw [smul_zero,hk0,zero_smul,add_zero])
    exact congrArg Prod.fst ((congrArg ph.hom h).trans (ph.hom.map_smul rc (u,(0: Chat))))
   let ps: Chat →ₗ[Polynomial k] Polynomial k :=
    { toFun := fun u => (ph.hom (u,(0 : Chat))).1
      map_add':=fun u1 u2=>by
       have ha: ((u1+u2,(0: Chat)): ↥M)=(u1,(0: Chat))+(u2,(0: Chat)) :=
        Prod.ext rfl (add_zero 0).symm
       exact congrArg Prod.fst ((congrArg ph.hom ha).trans (ph.hom.map_add _ _))
      map_smul':=fun f=>by
       refine induction_on' f (fun p q hp hq u=>by
         have ha: (((p+q)•u,(0: Chat)): ↥M)=(p•u,(0: Chat))+(q•u,(0: Chat)) :=
          Prod.ext (add_smul p q u) (add_zero 0).symm
         exact (congrArg Prod.fst ((congrArg ph.hom ha).trans (ph.hom.map_add _ _))).trans
          (by change (ph.hom (p•u,0)).1+(ph.hom (q•u,0)).1=(p+q)*(ph.hom (u,0)).1
              exact (congrArg₂ (· + ·) (hp u) (hq u)).trans (add_mul p q _).symm))
        (fun n c u => ?_)
       induction n generalizing u with
       | zero=>simpa using hC_comm c u
       | succ n ih =>
        have hmon: monomial (n+1) c=monomial n c*Xk := by
         dsimp only [Xk]; rw [← cmm,← cmm,pow_succ,mul_assoc]
        change (ph.hom (monomial (n+1) c•u,0)).1=monomial (n+1) c*(ph.hom (u,0)).1
        rw [hmon,mul_smul,show (ph.hom (monomial n c•(Xk•u),0)).1 =
         monomial n c*(ph.hom (Xk•u,0)).1 from ih (Xk•u),
         hX_comm u,mul_assoc] }
   have hψ0:=hhom_zero ps; have hz_split: (z: ↥M)=(z.1,(0: Chat))+((0: Chat),z.2) :=
    Prod.ext (add_zero z.1).symm (zero_add z.2).symm
   refine (congrArg Prod.fst ((congrArg ph.hom hz_split).trans (ph.hom.map_add _ _))).trans ?_
   have hfst2: (ph.hom ((0: Chat),z.2)).1=0:=congrArg Prod.fst (h02 z.2)
   change (ph.hom (z.1,(0: Chat))).1+(ph.hom ((0: Chat),z.2)).1=0; rw [hfst2,add_zero]
   exact dcf hψ0 z.1
  have hR𝒢: rrm (TPl k d)∈K2 := by
   intro ph z ⟨w,hzw⟩
   have hzfst: z.fst=0 := by
    have h1:=congrArg (fun x: (TPl k d)=>x.snd i1) hzw
    have hl: (e2•z: rrm (TPl k d)).snd i1=z.fst := by
     change z.fst•(Pi.single i1 (1: k): Fin d→k) i1+z.snd i1*0=z.fst; simp
    have hr: (e1•w: rrm (TPl k d)).snd i1=0 := by
     change w.fst•(Pi.single i0 (1: k): Fin d→k) i1+w.snd i1*0=0; simp [single_eq_of_ne hi01.symm]
    rw [hl,hr] at h1; exact h1
   have hzeq: z=∑ i: Fin d,op (inr (Pi.single i (z.snd i)): TPl k d)•(1: rrm (TPl k d)):=txe
     (hzfst.trans (by
      have hs: (∑ i: Fin d,op (inr (Pi.single i (z.snd i)): TPl k d)•(1: rrm (TPl k d))) =
       ∑ i: Fin d,(inr (Pi.single i (z.snd i)): TPl k d) :=
       fsc rfl fun i _=>one_mul _
      rw [hs,TrivSqZeroExt.fst_sum]; simp))
     (funext fun j=>by
      have hs: (∑ i: Fin d,op (inr (Pi.single i (z.snd i)): TPl k d)•(1: rrm (TPl k d))) =
       ∑ i: Fin d,(inr (Pi.single i (z.snd i)): TPl k d) :=
       fsc rfl fun i _=>one_mul _
      rw [hs,TrivSqZeroExt.snd_sum]; simp [single_apply])
   rw [hzeq,map_sum]; have hfst_sum: ∀ (T: Finset (Fin d)) (g: Fin d→V),
    (∑ i∈T,g i).1=∑ i∈T,(g i).1 := by
    intro T g; classical
    induction T using fio with
    | empty=>rfl
    | insert a s ha ih =>
     rw [sum_insert ha,sum_insert ha,← ih]; rfl
   rw [hfst_sum]; refine fsz fun i _ => ?_
   rw [map_smul]; change plc (0: k)•(ph 1).1=0; simp
  have h𝒢cl: ICS K2:=jl3 V e1 e2 (AddMonoidHom.fst (Polynomial k) (Polynomial k)) hR𝒢
  intro hV; have h10: (1: Polynomial k)=0:=hV K2 ⟨s1s.2 hM𝒢,h𝒢cl⟩ (𝟙 V) (1,0)
    ⟨(Polynomial.X,0),by
     exact (he₂_act (U:=Polynomial k) (1,0)).trans ((congrArg ((0: Polynomial k),·) (mul_one
       Polynomial.X)).trans
       (he₁_act (U:=Polynomial k) (Polynomial.X,0)).symm)⟩
  exact one_ne_zero h10
 exact ⟨M,fun h=>hV_not_col (h ▸ hV_gal)⟩

/-- **Theorem D1 (Sharp Truncated-Polynomial Dichotomy)**: for every universe `u`, every field
`k : Type u`, and every `d : ℕ`, the local algebra `TruncPoly k d ≅ k[x₁, …, x_d]/𝔪²` satisfies
`ColimitClosureHolds (TruncPoly k d)` if and only if `d ≤ 1`. At `d = 0` the Galois lattice has
cardinality `1`, at `d = 1` it has cardinality `2`, and for every `d ≥ 2` equality fails already on
a singleton class `{M}`. -/
theorem truncPoly_colimitClosure_iff (k : Type u) [Field k] (d : ℕ) :
    (ColimitClosureHolds (TruncPoly k d) ↔ d ≤ 1) ∧
      Nat.card (GaloisClosedMod.{u} (TruncPoly k 0)) = 1 ∧
      Nat.card (GaloisClosedMod.{u} (TruncPoly k 1)) = 2 ∧
      (2 ≤ d → ∃ M : ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ,
        leftOrth (rightOrth ({M} : Set (ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ))) ≠
          colimitClosure ({M} : Set (ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ))) := by
 have hd0: VNR (TPl k 0):=fun r => by
  by_cases hr: r.fst=0
  · refine ⟨0,?_⟩; exact txe (by simp [hr]) (funext fun i=>fe0 i)
  · refine ⟨inl r.fst⁻¹,txe ?_ (funext fun i=>fe0 i)⟩
    change r.fst*r.fst⁻¹ * r.fst=r.fst; rw [mul_inv_cancel₀ hr,one_mul]
 have h0:=ko hd0; have h1:=ku k
 refine ⟨⟨fun hcol => ?_,fun hle => ?_⟩, h0.2.2, h1.2, fun hd=>jl k hd⟩
 · by_contra hgt; obtain ⟨M,hM⟩:=jl k (by omega: 2 ≤ d); exact hM (hcol {M})
 · match d, hle with
   | 0, _=>exact h0.1
   | 1, _=>exact h1.1

/-! ### Theorem D2: Sharp minimum ring cardinality `|R| = 8` across all unital associative rings -/

private def jm {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S) : Rᵐᵒᵖ ≃+* Sᵐᵒᵖ where
 toFun r:=op (e (unop r))
 invFun s:=op (e.symm (unop s))
 left_inv _:=unj (e.symm_apply_apply _)
 right_inv _:=unj (e.apply_symm_apply _)
 map_mul' _ _:=unj (e.map_mul _ _)
 map_add' _ _:=unj (e.map_add _ _)
private def jn {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S) :
 ModuleCat.{u} Sᵐᵒᵖ ⥤ ModuleCat.{u} Rᵐᵒᵖ where
 obj M:=letI: Module Rᵐᵒᵖ M:=mco0 M (jm e).toRingHom; mco Rᵐᵒᵖ M
 map {M N} f :=
  letI: Module Rᵐᵒᵖ M:=mco0 M (jm e).toRingHom
  letI: Module Rᵐᵒᵖ N:=mco0 N (jm e).toRingHom
  moh { toFun := f.hom, map_add' := f.hom.map_add
        map_smul':=fun r m=>f.hom.map_smul (jm e r) m }
 map_id _:=rfl
 map_comp _ _:=rfl
private def jo {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S)
 (N : ModuleCat.{u} S) : ModuleCat.{u} R :=
 letI: Module R N:=mco0 N e.toRingHom; mco R N
private def jp {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S)
 (E : LeftShortExact.{u} S) : LeftShortExact.{u} R :=
 letI:=(jo e E.A).isModule
 letI:=(jo e E.B).isModule
 letI:=(jo e E.C).isModule
 { A := jo e E.A, B := jo e E.B, C := jo e E.C
   f:=moh (X:=jo e E.A) (Y:=jo e E.B)
    { toFun:=E.f.hom, map_add':=E.f.hom.map_add, map_smul':=fun r a=>E.f.hom.map_smul (e r) a }
   g:=moh (X:=jo e E.B) (Y:=jo e E.C)
    { toFun:=E.g.hom, map_add':=E.g.hom.map_add, map_smul':=fun r b=>E.g.hom.map_smul (e r) b }
   injective_f:=E.injective_f, exact_fg:=E.exact_fg, surjective_g:=E.surjective_g }
private lemma jq {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S) (M : ModuleCat.{u} Sᵐᵒᵖ) (E :
  LeftShortExact.{u} S) :
 TensorExact ((jn e).obj M) (jp e E) ↔ TensorExact M E := by
 let MR:=(jn e).obj M
 let toB: ∀ N: ModuleCat.{u} S, BT R MR (jo e N) →+ BalancedTensor S M N:=fun N =>
  qk (M:=MR) (N:=jo e N) (amk (fun m: M=>amk (balancedTmul S (M:=M) (N:=N) m)
    (qc (M:=M) (N:=N) m))
   fun (a b: M)=>axt (qb (M:=M) (N:=N) a b))
   fun r (m: M) n=>qa (M:=M) (N:=N) (e r) m n
 let frB: ∀ N: ModuleCat.{u} S, BT S M N →+ BT R MR (jo e N):=fun N =>
  qk (M:=M) (N:=N) (amk (fun m=>amk (balancedTmul R (M:=MR) (N:=jo e N) m)
    (qc (M:=MR) (N:=jo e N) m))
   fun a b=>axt (qb (M:=MR) (N:=jo e N) a b))
   fun s m n=>(congrArg (balancedTmul R (M:=MR) (N:=jo e N) · n)
    (by change op s•m=jm e (op (e.symm s))•m
        simp [jm])).trans
    ((qa (M:=MR) (N:=jo e N) (e.symm s) m n).trans
     (congrArg (balancedTmul R (M:=MR) (N:=jo e N) m)
      (by change e (e.symm s)•n=s•n; rw [e.apply_symm_apply])))
 have hli: ∀ (N: ModuleCat.{u} S) z, frB N (toB N z)=z:=fun N z =>
  dcf (qj fun _ _=>rfl: (frB N).comp (toB N)=AddMonoidHom.id _) z
 have hri: ∀ (N: ModuleCat.{u} S) z, toB N (frB N z)=z:=fun N z =>
  dcf (qj fun _ _=>rfl: (toB N).comp (frB N)=AddMonoidHom.id _) z
 have hc: (toB E.B).comp (balancedLTensor MR (jp e E).f.hom) =
  (balancedLTensor M E.f.hom).comp (toB E.A):=qj fun _ _=>rfl
 rw [txi,txi]; refine ⟨fun hi x y hxy => ?_,fun hi x y hxy => ?_⟩
 · have h:=hi (by
    have heq: ∀ z,balancedLTensor MR (jp e E).f.hom (frB E.A z) =
     frB E.B (balancedLTensor M E.f.hom z):=fun z =>
     (hli E.B _).symm.trans ((congrArg (frB E.B) (dcf hc (frB E.A z))).trans
      (congrArg (fun w=>frB E.B (balancedLTensor M E.f.hom w)) (hri E.A z)))
    exact (heq x).trans ((congrArg (frB E.B) hxy).trans (heq y).symm))
   rw [← hri E.A x,← hri E.A y,h]
 · have h:=hi ((dcf hc x).symm.trans ((congrArg (toB E.B) hxy).trans (dcf hc y)))
   rw [← hli E.A x,← hli E.A y,h]
private lemma jr {R S : Type u} [Ring R] [Ring S] (e : R ≃+* S) (hR : CCH R) : CCH S ∧
  ncd (GaloisClosedMod.{u} S) = ncd (GaloisClosedMod.{u} R) := by
 let toR:=jn e; let toS:=jn e.symm; let sesToR:=jp e; let sesToS:=jp e.symm
 let iRS: ∀ M: ModuleCat.{u} Sᵐᵒᵖ, toS.obj (toR.obj M) ≅ M:=fun M =>
  (LinearEquiv.mk ({ toFun := id,map_add' := fun _ _ => rfl
                     map_smul':=fun s (m: M)=>by
                      change jm e (jm e.symm s)•m=s•m; simp [jm] } :
   (toS.obj (toR.obj M): Type u) →ₗ[Sᵐᵒᵖ] M) id (fun _=>rfl) (fun _=>rfl)).toModuleIso
 let iSR: ∀ M: ModuleCat.{u} Rᵐᵒᵖ, toR.obj (toS.obj M) ≅ M:=fun M =>
  (LinearEquiv.mk ({ toFun := id,map_add' := fun _ _ => rfl
                     map_smul':=fun r (m: M)=>by
                      change jm e.symm (jm e r)•m=r•m; simp [jm] } :
   (toR.obj (toS.obj M): Type u) →ₗ[Rᵐᵒᵖ] M) id (fun _=>rfl) (fun _=>rfl)).toModuleIso
 have htex_toR:=jq e; have htex_toS:=jq e.symm
 have hgal: ∀ (A9: Set (ModuleCat.{u} Sᵐᵒᵖ)) (N: ModuleCat.{u} Sᵐᵒᵖ),
  N∈leftOrth (rightOrth A9)↔toR.obj N∈leftOrth (rightOrth (toR.obj '' A9)) := by
  intro A9 N; constructor
  · intro hN ER hER
    refine (htex_toS (toR.obj N) ER).1 (zw ((iRS N)).symm (hN (sesToS ER) fun M hM => ?_))
    exact zw ((iRS M)) ((htex_toS (toR.obj M) ER).2 (hER (toR.obj M) ⟨M,hM,rfl⟩))
  · intro hN ES hES; exact (htex_toR N ES).1
     (hN (sesToR ES) fun _ ⟨M,hM,hMe⟩=>hMe ▸ (htex_toR M ES).2 (hES M hM))
 have hpre_subcat: ∀ {K0: Set (ModuleCat.{u} Sᵐᵒᵖ)}, ICS K0 →
  ICS {X: ModuleCat.{u} Rᵐᵒᵖ | toS.obj X∈K0} := by
  intro K0 h𝒞; refine ⟨?_,?_,?_,?_,?_⟩
  · intro M N hM ⟨i⟩; exact h𝒞.1 hM ⟨toS.mapIso i⟩
  · intro ι F hF c ⟨hc⟩
    let cS: Cofan (fun i=>toS.obj (F i)):=Cofan.mk (toS.obj c.pt) fun i=>toS.map (c.inj i)
    have hcS: IsColimit cS:=Cofan.IsColimit.mk cS (fun s =>
      let sR: Cofan F:=Cofan.mk (toR.obj s.pt) fun i=>(iSR (F i)).inv≫toR.map (s.inj i)
      toS.map (hc.desc sR)≫(iRS s.pt).hom)
     (fun s i=>mhe <| lxt fun x=>by
      let sR: Cofan F:=Cofan.mk (toR.obj s.pt) fun j=>(iSR (F j)).inv≫toR.map (s.inj j)
      have hf:=congrArg (fun k: F i ⟶ toR.obj s.pt=>k.hom x) (hc.fac sR ⟨i⟩); exact hf)
     (fun s m hm=>mhe <| lxt fun x=>by
      let sR: Cofan F:=Cofan.mk (toR.obj s.pt) fun j=>(iSR (F j)).inv≫toR.map (s.inj j)
      let mR: c.pt ⟶ toR.obj s.pt:=(iSR c.pt).inv≫toR.map m
      have huniq: mR=hc.desc sR:=hc.uniq sR mR fun ⟨i⟩ =>
       mhe <| lxt fun y=>congrArg (fun k: toS.obj (F i) ⟶ s.pt=>k.hom y) (hm i)
      have hu:=congrArg (fun k: c.pt ⟶ toR.obj s.pt=>k.hom x) huniq; exact hu)
    exact h𝒞.2.1 ι _ hF cS ⟨hcS⟩
  · intro J _ _ F hF c ⟨hc⟩; let cS: Cocone (F ⋙ toS) :=
     { pt := toS.obj c.pt
       ι := { app := fun j => toS.map (c.ι.app j)
              naturality:=fun _ _ f=>by
               simp only [Functor.comp_obj,fco,Functor.comp_map,
                Functor.const_obj_map,cci,← toS.map_comp,c.w] } }
    have hcS: IsColimit cS :=
     { desc := fun s =>
        let sR: Cocone F :=
         { pt := toR.obj s.pt
           ι := { app := fun j => (iSR (F.obj j)).inv ≫ toR.map (s.ι.app j)
                  naturality:=fun a b f=>mhe <| lxt fun x =>
                   congrArg (fun k: toS.obj (F.obj a) ⟶ s.pt=>k.hom x) (s.w f) } }
        toS.map (hc.desc sR)≫(iRS s.pt).hom
       fac:=fun s j=>mhe <| lxt fun x=>by
        let sR: Cocone F :=
         { pt := toR.obj s.pt
           ι := { app := fun i => (iSR (F.obj i)).inv ≫ toR.map (s.ι.app i)
                  naturality:=fun a b f=>mhe <| lxt fun y =>
                   congrArg (fun k: toS.obj (F.obj a) ⟶ s.pt=>k.hom y) (s.w f) } }
        exact congrArg (fun k: F.obj j ⟶ toR.obj s.pt=>k.hom x) (hc.fac sR j)
       uniq:=fun s m hm=>mhe <| lxt fun x=>by
        let sR: Cocone F :=
         { pt := toR.obj s.pt
           ι := { app := fun j => (iSR (F.obj j)).inv ≫ toR.map (s.ι.app j)
                  naturality:=fun a b f=>mhe <| lxt fun y =>
                   congrArg (fun k: toS.obj (F.obj a) ⟶ s.pt=>k.hom y) (s.w f) } }
        let mR: c.pt ⟶ toR.obj s.pt:=(iSR c.pt).inv≫toR.map m
        have hu: mR=hc.desc sR:=hc.uniq sR mR fun j =>
         mhe <| lxt fun y=>congrArg (fun k: toS.obj (F.obj j) ⟶ s.pt=>k.hom y) (hm j)
        exact congrArg (fun k: c.pt ⟶ toR.obj s.pt=>k.hom x) hu }
    exact h𝒞.2.2.1 J (F ⋙ toS) hF cS ⟨hcS⟩
  · intro M N i r hir hM
    exact h𝒞.2.2.2.1 (toS.map i) (toS.map r) (by rw [← toS.map_comp,hir,toS.map_id]) hM
  · have hSreg: rrm S∈K0:=((hsp (R:=S)).2.1 K0 h𝒞.1 h𝒞.2.1 h𝒞.2.2.2.1).1 h𝒞.2.2.2.2
    let eqv: (rrm S: Type u) ≃ₗ[Sᵐᵒᵖ] toS.obj (rrm R) :=
     { toFun := e.symm
       invFun:=e
       map_add':=e.symm.map_add
       map_smul':=fun s x=>by
        change e.symm (x*unop s)=e.symm x*e.symm (unop s); exact e.symm.map_mul x (unop s)
       left_inv:=e.right_inv
       right_inv:=e.left_inv }
    exact ⟨rrm R,h𝒞.1 hSreg ⟨eqv.toModuleIso⟩,ze R⟩
 have hcolS: CCH S:=fun A9 => by
  refine ssa (fun N hN K0 h𝒞 => ?_) (csg A9).2.1
  have hNR: toR.obj N∈colimitClosure (toR.obj '' A9):=hR (toR.obj '' A9) ▸ (hgal A9 N).1 hN
  have hTS: toS.obj (toR.obj N)∈K0:=hNR {X | toS.obj X∈K0}
    ⟨by rintro _ ⟨M,hM,rfl⟩; exact h𝒞.2.1 (h𝒞.1 hM) ⟨(iRS M).symm⟩,hpre_subcat h𝒞.2⟩
  exact h𝒞.2.1 hTS (⟨iRS N⟩)
 let eqvGal: GaloisClosedMod.{u} S ≃ GaloisClosedMod.{u} R :=
  { toFun := fun X =>
     ⟨{M | toS.obj M∈X.1},ssa (fun M hM => by
        have h1: toS.obj M∈leftOrth (rightOrth X.1) := by
         intro ES hES; rw [← htex_toR]; let iM:=iSR M
         refine zw iM.symm (hM (sesToR ES) fun K hK => ?_)
         exact zw (iSR K) ((htex_toR (toS.obj K) ES).2 (hES (toS.obj K) hK))
        rwa [X.2] at h1)
       (qw _)⟩
    invFun:=fun Y =>
     ⟨{M | toR.obj M∈Y.1},ssa (fun M hM => by
        have h1: toR.obj M∈leftOrth (rightOrth Y.1) := by
         intro ER hER; rw [← htex_toS]; let iM:=iRS M
         refine zw iM.symm (hM (sesToS ER) fun K hK => ?_)
         exact zw (iRS K) ((htex_toS (toR.obj K) ER).2 (hER (toR.obj K) hK))
        rwa [Y.2] at h1)
       (qw _)⟩
    left_inv:=fun X=>sxt (Set.ext fun M=>by
     have hcl:=wo (rightOrth X.1); let iM:=iRS M; change toS.obj (toR.obj M)∈X.1↔M∈X.1
     rw [← X.2]; exact ⟨fun h=>hcl.1 h ⟨iM⟩,fun h=>hcl.1 h ⟨iM.symm⟩⟩)
    right_inv:=fun Y=>sxt (Set.ext fun M=>by
     have hcl:=wo (rightOrth Y.1); let iM:=iSR M; change toR.obj (toS.obj M)∈Y.1↔M∈Y.1
     rw [← Y.2]; exact ⟨fun h=>hcl.1 h ⟨iM⟩,fun h=>hcl.1 h ⟨iM.symm⟩⟩) }
 exact ⟨hcolS,card_congr eqvGal⟩
private lemma js : CCH (ULift.{u} (ZMod 4)) ∧
  ncd (GaloisClosedMod.{u} (ULift.{u} (ZMod 4))) = 2 :=
 kt (⟨2⟩: ULift.{u} (ZMod 4))
  (fun h => by have: (2: ℕ)=0:=congrArg (fun x: ULift.{u} (ZMod 4)=>x.down.val) h; omega)
  (congr_arg ULift.up rfl) fun r=>by
   have hlt: r.down.val < 4:=r.down.val_lt
   have hr: r.down=(r.down.val: ZMod 4):=(nzv r.down).symm; set v:=r.down.val
   interval_cases v
   · exact Or.inr ⟨0,congr_arg ULift.up (hr.trans rfl)⟩
   · exact Or.inl (IsUnit.of_mul_eq_one ⟨1⟩ (congr_arg ULift.up ((congrArg (·*1) hr).trans rfl)))
   · exact Or.inr ⟨⟨1⟩, congr_arg ULift.up (hr.trans rfl)⟩
   · exact Or.inl (IsUnit.of_mul_eq_one ⟨3⟩ (congr_arg ULift.up ((congrArg (·*3) hr).trans rfl)))

private noncomputable def f20 : Bx (Field (ULift.{u} (ZMod 2))) := ⟨
 { ULift.commRing with
   inv:=fun x=>x
   exists_pair_ne:=⟨⟨0⟩, ⟨1⟩, fun h=>zero_ne_one (congrArg ULift.down h)⟩
   mul_inv_cancel:=fun x hx => by
    rcases x with ⟨x⟩; fin_cases x
    · exact (hx rfl).elim
    · rfl
   inv_zero:=rfl
   nnqsmul:=_, nnqsmul_def:=fun _ _=>rfl
   qsmul:=_, qsmul_def:=fun _ _=>rfl }⟩
private lemma fr4 (R : Type u) [Ring R] [Finite R] (hc : ncd R = 4) (hcard_zero : (ncd R : R) = 0)
 (hcyclic : (∀ m : ℕ, 0 < m → m < ncd R → (m : R) ≠ 0) →
  Nonempty (ULift.{u} (ZMod (ncd R)) ≃+* R)) :
 CCH R ∧ (ncd (GaloisClosedMod.{u} R) = 1 ∨ ncd (GaloisClosedMod.{u} R) = 2) := by
 have:=Fintype.ofFinite R; let: Field (ULift.{u} (ZMod 2)):=f20.{u}.v
 have h1ne: (1: R) ≠ 0:=fun h => by
  have:=subsingleton_of_zero_eq_one h.symm; have: ncd R=1:=Nat.card_unique; omega
 by_cases h2: (2: R)=0
 · have: Fact (NPr 2):=⟨np2⟩
   have hex_α: ∃ α: R,α≠0∧α≠1 := by
    classical
    have hcard: ({0,1} : Finset R).card ≤ 2:=Finset.card_le_two
    have huniv: (fuv: Finset R).card=4:=(card_eq_fintype_card (α:=R)).symm.trans (hc)
    obtain ⟨α,_,hal⟩:=Finset.exists_mem_notMem_of_card_lt_card
     (by omega: ({0,1} : Finset R).card < (fuv: Finset R).card)
    simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at hal; exact ⟨α,hal.1,hal.2⟩
   obtain ⟨α,hα0,hα1⟩:=hex_α
   have h2x: ∀ x: R,x+x=0:=fun x=>by
    calc x+x=(2: R)*x:=(two_mul x).symm
      _=0 := by rw [h2,zero_mul]
   have hneg: ∀ x: R,-x=x:=fun x=>(eq_neg_of_add_eq_zero_left (h2x x)).symm
   have hfour: ∀ x: R,x=0∨x=1∨x = α ∨ x=1 + α := by
    classical
    let S: Finset R := {0,1,α,1 + α}
    have hnodup: S.card=4 := by
     have h1α0: 1 + α≠0:=fun h=>hα1 (by
      have:=eq_neg_of_add_eq_zero_right h; rwa [hneg] at this)
     have h1α1: 1 + α≠1:=fun h=>hα0 (add_left_cancel (h.trans (add_zero 1).symm))
     have h1αα: 1 + α≠α:=fun h=>h1ne (add_right_cancel (h.trans (zero_add α).symm))
     rw [Finset.card_insert_of_notMem (by simp [h1ne.symm,hα0.symm,h1α0.symm]),
      Finset.card_insert_of_notMem (by simp [hα1.symm,h1α1.symm]),
      Finset.card_insert_of_notMem (by simp [h1αα.symm]),Finset.card_singleton]
    have hSeq: S=Finset.univ:=Finset.eq_of_subset_of_card_le (Finset.subset_univ S)
     (by rw [hnodup,Finset.card_univ,← Nat.card_eq_fintype_card,hc])
    intro x; have hx: x∈S:=hSeq ▸ mem_univ x; simpa [S] using hx
   have hsq_zero: ∀ β: R,β≠0 → β * β = 0 →
    Nonempty (TPl (ULift.{u} (ZMod 2)) 1 ≃+* R) := by
    intro β hβ0 hβ2; have hβ1: β≠1:=fun h=>h1ne (by rw [← mul_one (1: R),← h,hβ2])
    let F2:=ULift.{u} (ZMod 2); let castF2: F2→R:=fun c => if c.down=0 then 0 else 1
    have hc0: castF2 ⟨0⟩=0:=if_pos rfl; have hc1: castF2 ⟨1⟩=1:=if_neg one_ne_zero
    have hz2: ∀ a: ZMod 2,a=0∨a=1:=fun a=>by
     have:=a.val_lt; rcases (by omega: a.val=0∨a.val=1) with h | h
     · exact Or.inl (by rw [← nzv a,h,Nat.cast_zero])
     · exact Or.inr (by rw [← nzv a,h,Nat.cast_one])
    have hc_add: ∀ a b: F2,castF2 (a+b)=castF2 a+castF2 b := by
     rintro ⟨a⟩ ⟨b⟩
     rcases hz2 a with rfl | rfl <;> rcases hz2 b with rfl | rfl <;>
      change castF2 ⟨_+_⟩=_ <;>
      simp [hc0,hc1,show (1: ZMod 2)+1=0 from rfl,h2x]
    have hc_mul: ∀ a b: F2,castF2 (a*b)=castF2 a*castF2 b := by
     rintro ⟨a⟩ ⟨b⟩
     rcases hz2 a with rfl | rfl <;> rcases hz2 b with rfl | rfl <;>
      change castF2 ⟨_*_⟩=_ <;> simp [hc0,hc1]
    let ph: TPl F2 1 →+* R :=
     { toFun := fun x => castF2 x.fst + castF2 (x.snd 0) * β
       map_one' := by change castF2 ⟨1⟩+castF2 ⟨0⟩ * β = 1; simp [castF2]
       map_zero' := by change castF2 ⟨0⟩+castF2 ⟨0⟩ * β = 0; simp [castF2]
       map_add':=fun x y=>by
        change castF2 (x.fst+y.fst)+castF2 (x.snd 0+y.snd 0) * β = _
        rw [hc_add,hc_add,add_mul]; abel
       map_mul':=fun x y=>by
        change castF2 (x.fst*y.fst)+castF2 (x.fst*y.snd 0+x.snd 0*y.fst) * β =
         (castF2 x.fst+castF2 (x.snd 0) * β)*(castF2 y.fst+castF2 (y.snd 0) * β)
        rw [hc_add,hc_mul,hc_mul,hc_mul]
        rcases hz2 x.fst.down with hxf | hxf <;> rcases hz2 y.fst.down with hyf | hyf <;>
         rcases hz2 (x.snd 0).down with hxs | hxs <;>
         rcases hz2 (y.snd 0).down with hys | hys <;>
         simp [castF2,hxf,hyf,hxs,hys,hβ2,mul_add,add_mul,h2x,add_assoc] }
    have hφ_inj: Injective ph := by
     rw [injective_iff_map_eq_zero]; rintro ⟨⟨a⟩,b⟩ h0
     have hb: b=fun _=>b 0:=funext fun i=>by fin_cases i; rfl
     rcases hb0: b 0 with ⟨c⟩
     have h0': castF2 ⟨a⟩+castF2 ⟨c⟩ * β = 0 := by simpa [ph,hb0] using h0
     have hac: a=0∧c=0 := by
      rcases hz2 a with rfl | rfl <;> rcases hz2 c with rfl | rfl
      · exact ⟨rfl,rfl⟩
      · simp only [hc0,hc1,zero_add,one_mul] at h0'; exact (hβ0 h0').elim
      · simp only [hc0,hc1,zero_mul,add_zero] at h0'; exact (h1ne h0').elim
      · simp only [hc1,one_mul] at h0'; have:=eq_neg_of_add_eq_zero_right h0'
        rw [hneg] at this; exact (hβ1 this).elim
     exact txe (congr_arg ULift.up hac.1)
      (funext fun i=>by fin_cases i; exact hb0.trans (congr_arg ULift.up hac.2))
    let eq4: TPl F2 1 ≃ ZMod 2 × ZMod 2 :=
     { toFun := fun x => (x.fst.down,(x.snd 0).down)
       invFun:=fun p=>⟨⟨p.1⟩,fun _=>⟨p.2⟩⟩
       left_inv:=fun x=>txe rfl (funext fun i=>by fin_cases i; rfl)
       right_inv:=fun _=>rfl }
    let: Fintype (TPl F2 1):=Fintype.ofEquiv _ eq4.symm
    have hcardT: ftc (TPl F2 1)=4 := by
     rw [Fintype.card_congr eq4,Fintype.card_prod,ZMod.card]
    exact ⟨RingEquiv.ofBijective ph ((Fintype.bijective_iff_injective_and_card ph).2
     ⟨hφ_inj,hcardT.trans ((card_eq_fintype_card (α:=R)).symm.trans (hc)).symm⟩)⟩
   rcases hfour (α * α) with hsq | hsq | hsq | hsq
   · obtain ⟨e⟩:=hsq_zero α hα0 hsq; have hd1:=ku (ULift.{u} (ZMod 2)); have hr:=jr e hd1.1
     exact ⟨hr.1,Or.inr (hr.2.trans hd1.2)⟩
   · have hβ0: 1 + α≠0:=fun h =>
      hα1 ((eq_neg_of_add_eq_zero_right h).trans (hneg 1))
     have hβ2: (1 + α)*(1 + α)=0 := by
      calc (1 + α)*(1 + α)=(1+1)+(α + α) := by
             rw [mul_add,add_mul,add_mul,mul_one,one_mul,mul_one,hsq]; abel
        _=0 := by rw [h2x,h2x,add_zero]
     obtain ⟨e⟩:=hsq_zero (1 + α) hβ0 hβ2; have hd1:=ku (ULift.{u} (ZMod 2))
     have hr:=jr e hd1.1; exact ⟨hr.1,Or.inr (hr.2.trans hd1.2)⟩
   · have hv:=ko (R:=R) fun r=>by
      rcases hfour r with rfl | rfl | rfl | rfl
      · exact ⟨0,by rw [mul_zero]⟩
      · exact ⟨1,by rw [mul_one,one_mul]⟩
      · exact ⟨1,by rw [mul_one,hsq]⟩
      · refine ⟨1,?_⟩
        calc (1 + α)*1*(1 + α)=1+(α + (α + α)) := by
               rw [mul_one,mul_add,add_mul,add_mul,mul_one,one_mul,mul_one,hsq]; abel
          _=1 + α := by rw [h2x,add_zero]
     exact ⟨hv.1,Or.inl hv.2.2⟩
   · have hv:=ko (R:=R) fun r=>by
      rcases hfour r with rfl | rfl | hr | hr
      · exact ⟨0,by rw [mul_zero]⟩
      · exact ⟨1,by rw [mul_one,one_mul]⟩
      · rw [hr]; refine ⟨1 + α,?_⟩
        have hinv: α * (1 + α)=1 := by
         rw [mul_add,mul_one,hsq,← add_assoc,add_comm α 1,add_assoc,h2x α,add_zero]
        rw [hinv,one_mul]
      · rw [hr]; refine ⟨α,?_⟩
        have hinv: (1 + α) * α = 1 := by
         rw [add_mul,one_mul,hsq,← add_assoc,add_comm α 1,add_assoc,h2x α,add_zero]
        rw [hinv,one_mul]
     exact ⟨hv.1,Or.inl hv.2.2⟩
 · have hmin: ∀ m: ℕ, 0 < m→m < ncd R→(m: R) ≠ 0 := by
    intro m hm hmlt; rw [hc] at hmlt; interval_cases m
    · simpa using h1ne
    · exact h2
    · intro h3; have h4: ((4: ℕ): R)=0:=(hc) ▸ hcard_zero; have h3': ((3: ℕ): R)=0:=h3
      rw [show (4: ℕ)=3+1 from rfl,Nat.cast_add,Nat.cast_one,h3',zero_add] at h4; exact h1ne h4
   obtain ⟨e⟩: Nonempty (ULift.{u} (ZMod 4) ≃+* R):=(hc) ▸ hcyclic hmin; have hz4:=js.{u}
   have hr:=jr e hz4.1; exact ⟨hr.1,Or.inr (hr.2.trans hz4.2)⟩
private lemma fr6 (R : Type u) [Ring R] [Finite R] (hc : ncd R = 6) (hcard_zero : (ncd R : R) = 0)
 (hcyclic : (∀ m : ℕ, 0 < m → m < ncd R → (m : R) ≠ 0) →
  Nonempty (ULift.{u} (ZMod (ncd R)) ≃+* R)) :
 CCH R ∧ (ncd (GaloisClosedMod.{u} R) = 1 ∨ ncd (GaloisClosedMod.{u} R) = 2) := by
 have:=Fintype.ofFinite R; have h6: ((6: ℕ): R)=0:=(hc) ▸ hcard_zero
 have hcardR: ftc R=6:=(card_eq_fintype_card (α := R)).symm.trans (hc)
 have h2ne: ((2: ℕ): R) ≠ 0:=fun hp0 => by
  classical
  have h2z: ∀ x: R,x+x=0:=fun x=>by simpa [two_mul] using congrArg (· * x) hp0
  have hgrow: ∀ (n: ℕ) (S: Finset R),ftc R - S.card≤n →
   (0: R)∈S→(∀ a∈S,∀ b∈S,a+b∈S)→(∃ k,S.card=2 ^ k) →
   ∃ k,ftc R=2 ^ k := by
   intro n; induction n with
   | zero=>intro S hn _ _ ⟨k,hk⟩; have:=Finset.card_le_univ S; exact ⟨k,by omega⟩
   | succ n ih =>
    intro S hn h0 hcl ⟨k,hk⟩; by_cases hlt: S.card<ftc R
    · obtain ⟨v,_,hv⟩:=Finset.exists_mem_notMem_of_card_lt_card
       (show S.card<(fuv: Finset R).card by rwa [Finset.card_univ])
      let T:=S.image (· + v)
      have hdisj: Disjoint S T:=Finset.disjoint_left.2 fun _ ha hb=>by
       obtain ⟨x,hx,rfl⟩:=fmi.1 hb
       exact hv (by simpa [← add_assoc,h2z x] using hcl x hx (x+v) ha)
      have hTc: T.card=S.card:=Finset.card_image_of_injective S (add_left_injective v)
      have hSc: (S ∪ T).card=2 ^ (k+1) := by
       rw [Finset.card_union_of_disjoint hdisj,hTc,hk,pow_succ]; ring
      have hpos: 0<S.card:=Finset.card_pos.2 ⟨0,h0⟩
      refine ih (S ∪ T) (by rw [Finset.card_union_of_disjoint hdisj,hTc]; omega)
       (mem_union_left T h0) (fun a ha b hb => ?_) ⟨k+1,hSc⟩
      rcases Finset.mem_union.1 ha with ha | ha <;>
       rcases Finset.mem_union.1 hb with hb | hb
      · exact mem_union_left T (hcl a ha b hb)
      · obtain ⟨y,hy,rfl⟩:=fmi.1 hb
        exact mem_union_right S (fmi.2 ⟨a+y,hcl a ha y hy,add_assoc a y v⟩)
      · obtain ⟨x,hx,rfl⟩:=fmi.1 ha
        exact mem_union_right S (fmi.2 ⟨x+b,hcl x hx b hb,add_right_comm x b v⟩)
      · obtain ⟨x,hx,rfl⟩:=fmi.1 ha
        obtain ⟨y,hy,rfl⟩:=fmi.1 hb; refine mem_union_left T ?_
        rw [add_add_add_comm,h2z v,add_zero]
        exact hcl x hx y hy
    · have:=Finset.card_le_univ S; exact ⟨k,by omega⟩
  obtain ⟨k,hk⟩:=hgrow 6 {0} (by omega) (mem_singleton_self 0)
   (fun _ _ _ hb=>by rwa [Finset.mem_singleton.1 hb,add_zero]) ⟨0,rfl⟩
  have hkl: k<3:=Nat.lt_of_not_ge fun h=>by
   have:=Nat.pow_le_pow_right (by omega: 1≤2) h; omega
  interval_cases k <;> omega
 have h3ne: ((3: ℕ): R) ≠ 0:=fun hp0 => by
  classical
  have h3z: ∀ x: R,x+x+x=0:=fun x=>by
   have:=congrArg (· * x) hp0
   rwa [show ((3: ℕ): R)=1+1+1 by norm_num,add_mul,add_mul,one_mul,zero_mul] at this
  have hgrow: ∀ (n: ℕ) (S: Finset R),ftc R - S.card≤n →
   (0: R)∈S→(∀ a∈S,-a∈S)→(∀ a∈S,∀ b∈S,a+b∈S) →
   (∃ k,S.card=3 ^ k)→∃ k,ftc R=3 ^ k := by
   intro n; induction n with
   | zero=>intro S hn _ _ _ ⟨k,hk⟩; have:=Finset.card_le_univ S; exact ⟨k,by omega⟩
   | succ n ih =>
    intro S hn h0 hng hcl ⟨k,hk⟩; by_cases hlt: S.card<ftc R
    · obtain ⟨v,_,hv⟩:=Finset.exists_mem_notMem_of_card_lt_card
       (show S.card<(fuv: Finset R).card by rwa [Finset.card_univ])
      let T₁:=S.image (· + v); let T₂:=S.image (· + -v)
      have h2v: v+v = -v:=eq_neg_of_add_eq_zero_left (h3z v)
      have h2nv: -v + -v=v := by have:=congrArg Neg.neg h2v; rwa [neg_add,neg_neg] at this
      have hd01: Disjoint S T₁:=Finset.disjoint_left.2 fun _ ha hb=>by
       obtain ⟨x,hx,rfl⟩:=fmi.1 hb
       exact hv (by simpa using hcl (-x) (hng x hx) (x+v) ha)
      have hd02: Disjoint S T₂:=Finset.disjoint_left.2 fun _ ha hb=>by
       obtain ⟨x,hx,rfl⟩:=fmi.1 hb
       exact hv (by simpa using hng _ (hcl (-x) (hng x hx) (x + -v) ha))
      have hd12: Disjoint T₁ T₂:=Finset.disjoint_left.2 fun _ ha hb=>by
       obtain ⟨x,hx,rfl⟩:=fmi.1 ha; obtain ⟨y,hy,he⟩:=fmi.1 hb
       have hnvS: -v∈S := by
        have h1: v+v=y + -x := by
         calc v+v=(x+v) + -x+v := by abel
           _=(y + -v) + -x+v := by rw [he]
           _=y + -x := by abel
        rw [← h2v,h1]; exact hcl y hy (-x) (hng x hx)
       exact hv (by simpa using hng (-v) hnvS)
      have hc1: T₁.card=S.card:=Finset.card_image_of_injective S (add_left_injective v)
      have hc2: T₂.card=S.card:=Finset.card_image_of_injective S (add_left_injective (-v))
      have hU: (S ∪ T₁ ∪ T₂).card=3*S.card := by
       rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.2 ⟨hd02,hd12⟩),
        Finset.card_union_of_disjoint hd01,hc1,hc2]; ring
      have hpos: 0<S.card:=Finset.card_pos.2 ⟨0,h0⟩
      have hm0: ∀ x∈S,x∈S ∪ T₁ ∪ T₂:=fun x hx =>
       mem_union_left T₂ (mem_union_left T₁ hx)
      have hm1: ∀ x∈S,x+v∈S ∪ T₁ ∪ T₂:=fun x hx =>
       mem_union_left T₂ (mem_union_right S (fmi.2 ⟨x,hx,rfl⟩))
      have hm2: ∀ x∈S,x + -v∈S ∪ T₁ ∪ T₂:=fun x hx =>
       mem_union_right _ (fmi.2 ⟨x,hx,rfl⟩)
      have hrep: ∀ z∈S ∪ T₁ ∪ T₂,∃ x∈S,z=x∨z=x+v∨z=x + -v:=fun z hz=>by
        rcases Finset.mem_union.1 hz with hz | hz
        · rcases Finset.mem_union.1 hz with hz | hz
          · exact ⟨z,hz,Or.inl rfl⟩
          · obtain ⟨x,hx,rfl⟩:=fmi.1 hz; exact ⟨x,hx,Or.inr (Or.inl rfl)⟩
        · obtain ⟨x,hx,rfl⟩:=fmi.1 hz; exact ⟨x,hx,Or.inr (Or.inr rfl)⟩
      refine ih (S ∪ T₁ ∪ T₂) (by rw [hU]; omega) (hm0 0 h0)
       (fun a ha => ?_) (fun a ha b hb => ?_) ⟨k+1,by rw [hU,hk,pow_succ]; ring⟩
      · rcases hrep a ha with ⟨x,hx,ha' | ha' | ha'⟩ <;> rw [ha']
        · exact hm0 (-x) (hng x hx)
        · rw [neg_add_rev,add_comm (-v)]; exact hm2 (-x) (hng x hx)
        · rw [neg_add,neg_neg]; exact hm1 (-x) (hng x hx)
      · rcases hrep a ha with ⟨x,hx,ha' | ha' | ha'⟩ <;>
         rcases hrep b hb with ⟨y,hy,hb' | hb' | hb'⟩ <;> rw [ha',hb']
        · exact hm0 _ (hcl x hx y hy)
        · rw [← add_assoc]; exact hm1 _ (hcl x hx y hy)
        · rw [← add_assoc]; exact hm2 _ (hcl x hx y hy)
        · rw [add_right_comm]; exact hm1 _ (hcl x hx y hy)
        · rw [add_add_add_comm,h2v]
          exact hm2 _ (hcl x hx y hy)
        · rw [add_add_add_comm,add_neg_cancel,add_zero]; exact hm0 _ (hcl x hx y hy)
        · rw [add_right_comm]; exact hm2 _ (hcl x hx y hy)
        · rw [add_add_add_comm,neg_add_cancel,add_zero]; exact hm0 _ (hcl x hx y hy)
        · rw [add_add_add_comm,h2nv]
          exact hm1 _ (hcl x hx y hy)
    · have:=Finset.card_le_univ S; exact ⟨k,by omega⟩
  have m1:=@Finset.mem_singleton R; obtain ⟨k,hk⟩:=hgrow 6 {0} (by omega) (m1.2 rfl) (fun _ h =>
   m1.2 ((congrArg (-·) (m1.1 h)).trans neg_zero)) (fun _ _ _ g=>by rwa [m1.1 g,add_zero]) ⟨0,rfl⟩
  have hkl: k<2:=Nat.lt_of_not_ge fun h=>by
   have:=Nat.pow_le_pow_right (by omega: 1≤3) h; omega
  interval_cases k <;> omega
 have hmin: ∀ m: ℕ, 0 < m→m < ncd R→(m: R) ≠ 0 := by
  intro m hm hmlt; rw [hc] at hmlt; interval_cases m
  · intro h1; rw [Nat.cast_one] at h1
    exact h2ne (by rw [show (2: ℕ)=1+1 from rfl,Nat.cast_add,Nat.cast_one,h1,add_zero])
  · exact h2ne
  · exact h3ne
  · intro h4; apply h2ne
    rwa [show (6: ℕ)=4+2 from rfl,Nat.cast_add,h4,zero_add] at h6
  · intro h5; apply h2ne
    rw [show (6: ℕ)=5+1 from rfl,Nat.cast_add,Nat.cast_one,h5,zero_add] at h6
    rw [show (2: ℕ)=1+1 from rfl,Nat.cast_add,Nat.cast_one,h6,add_zero]
 obtain ⟨e⟩: Nonempty (ULift.{u} (ZMod 6) ≃+* R):=(hc) ▸ hcyclic hmin
 have hvnr: VNR R:=fun r => by
  refine ⟨r,?_⟩; let x: ZMod 6:=(e.symm r).down; have hx: e ⟨x⟩=r:=e.apply_symm_apply r
  have hx3: x*x*x=x := by
   obtain ⟨v,hv⟩: ∃ v, x.val=v:=⟨x.val,rfl⟩; have hlt: v<6:=hv ▸ x.val_lt
   rw [← nzv x,hv]; interval_cases v <;> rfl
  rw [← hx,← map_mul,← map_mul]; exact congrArg (fun z: ZMod 6=>e ⟨z⟩) hx3
 have hv:=ko hvnr; exact ⟨hv.1,Or.inl hv.2.2⟩
private lemma fr8 : ∃ (R : Type u) (_ : CommRing R) (_ : Finite R) (M : ModuleCat.{u} Rᵐᵒᵖ),
 IsLocalRing R ∧ ncd R = 8 ∧
  leftOrth (rightOrth ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ))) ≠
   colimitClosure ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ)) := by
 let: Field (ULift.{u} (ZMod 2)):=f20.{u}.v
 let F2: Type u:=ULift.{u} (ZMod 2); let R8: Type u:=TPl F2 2
 let eq8: R8 ≃ (ZMod 2 × ZMod 2 × ZMod 2) :=
  { toFun := fun x => (x.fst.down, (x.snd 0).down, (x.snd 1).down)
    invFun:=fun t=>⟨⟨t.1⟩, Fin.cases ⟨t.2.1⟩ (fun _=>⟨t.2.2⟩)⟩
    left_inv:=fun x=>txe rfl (funext fun i=>by fin_cases i <;> rfl)
    right_inv:=fun _=>rfl }
 have: Finite R8:=Finite.of_equiv _ eq8.symm
 have hcard8: ncd R8=8 := by simp [card_congr eq8]
 have hloc8: IsLocalRing R8 := by
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun x => ?_
  have hunit: ∀ y: R8, y.fst≠0→IsUnit y:=fun y hy =>
   have hy1: y.fst=1 := by
    have hv: y.fst.down≠0:=fun h0=>hy (congr_arg ULift.up h0)
    exact congr_arg ULift.up (ZMod.val_injective 2 (by
     have hlt:=y.fst.down.val_lt
     have hne: y.fst.down.val≠0:=fun h0=>hv (ZMod.val_injective 2 h0)
     change y.fst.down.val=1; omega))
   IsUnit.of_mul_eq_one (⟨1,-y.snd⟩: R8)
    (txe (by change y.fst*1=1; rw [hy1,one_mul]) (funext fun i=>by
     change y.fst•(-y.snd i)+y.snd i•(1: F2)=0
     rw [hy1,one_smul,smul_eq_mul,mul_one,neg_add_cancel]))
  by_cases hx: x.fst=0
  · right; apply hunit
    change (1: F2) - x.fst≠0; rw [hx,sub_zero]; exact one_ne_zero
  · exact Or.inl (hunit x hx)
 obtain ⟨M,hM⟩:=jl F2 (by omega: 2 ≤ 2); exact ⟨R8,inferInstance,inferInstance,M,hloc8,hcard8,hM⟩

/-- **Theorem D2 (Sharp Minimum Ring Cardinality `|R| = 8`)**: in every universe `u`,
(1) every unital associative ring `R : Type u` (not assumed commutative) of cardinality
    `Nat.card R ≤ 7` satisfies `ColimitClosureHolds R`, with `Nat.card (GaloisClosedMod R) ∈ {1,
      2}`;
(2) there exists a finite commutative local ring `R : Type u` of cardinality `Nat.card R = 8`
    (namely `TruncPoly (ULift (ZMod 2)) 2 ≅ 𝔽₂[x, y]/(x², xy, y²)`) and a singleton class `{M}`
    such that `leftOrth (rightOrth {M}) ≠ colimitClosure {M}`. -/
theorem finite_ring_sharp_threshold_eight :
    (∀ (R : Type u) [Ring R] [Finite R], Nat.card R ≤ 7 →
      ColimitClosureHolds R ∧
        (Nat.card (GaloisClosedMod.{u} R) = 1 ∨ Nat.card (GaloisClosedMod.{u} R) = 2)) ∧
    (∃ (R : Type u) (_ : CommRing R) (_ : Finite R) (M : ModuleCat.{u} Rᵐᵒᵖ),
      IsLocalRing R ∧ Nat.card R = 8 ∧
        leftOrth (rightOrth ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ))) ≠
          colimitClosure ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
 refine ⟨fun R _ _ hle => ?_,?_⟩
 · have: Fintype R:=Fintype.ofFinite R; have hcard_pos: 1 ≤ ncd R:=Nat.card_pos
   have hcard_zero: (ncd R: R)=0 := by
    rw [← nsmul_one,card_eq_fintype_card]; have hs: (∑ x: R,(x+(1: R)))=∑ x: R,x :=
     Equiv.sum_comp (Equiv.addRight (1: R)) fun x=>x
    rw [sum_add_distrib,Finset.sum_const,Finset.card_univ] at hs
    exact add_left_cancel (hs.trans (add_zero _).symm)
   have hcyclic: (∀ m: ℕ, 0 < m→m < ncd R→(m: R) ≠ 0) →
    Nonempty (ULift.{u} (ZMod (ncd R)) ≃+* R):=fun hmin => by
    have: NeZero (ncd R):=⟨by omega⟩
    have hmod_cast: ∀ a: ℕ, ((a % ncd R: ℕ): R)=(a: R):=fun a => by
     conv_rhs=>rw [← div_add_mod a (ncd R),Nat.cast_add,Nat.cast_mul,
      hcard_zero, zero_mul, zero_add]
    let ph: ZMod (ncd R) →+* R :=
     { toFun := fun x => (x.val : R)
       map_zero' := by rw [val_zero,Nat.cast_zero]
       map_one' := by
        by_cases h1: ncd R=1
        · have: Subsingleton R:=Finite.card_le_one_iff_subsingleton.1 (by omega); exact sbl _ _
        · have: Fact (1 < ncd R):=⟨by omega⟩; rw [val_one,Nat.cast_one]
       map_add':=fun a b => by rw [val_add,hmod_cast,Nat.cast_add]
       map_mul':=fun a b => by rw [val_mul,hmod_cast,Nat.cast_mul] }
    have hφ_val: ∀ x: ZMod (ncd R), ph x=(x.val: R):=fun _=>rfl
    have hφ_inj: Injective ph := by
     rw [injective_iff_map_eq_zero]; intro x hx; rw [hφ_val] at hx; have: NeZero (ncd R):=⟨by omega⟩
     have hlt: x.val < ncd R:=x.val_lt; by_cases hv: x.val=0
     · exact ZMod.val_injective (ncd R) (hv.trans (val_zero (n:=ncd R)).symm)
     · exact (hmin x.val (by omega) hlt hx).elim
    have hφ_bij: Bijective ph:=(Fintype.bijective_iff_injective_and_card ph).2
      ⟨hφ_inj,by rw [ZMod.card,card_eq_fintype_card]⟩
    let e₀: ZMod (ncd R) ≃+* R:=RingEquiv.ofBijective ph hφ_bij
    let eU: ULift.{u} (ZMod (ncd R)) ≃+* ZMod (ncd R) :=
     { toFun := ULift.down, invFun := ULift.up,
       left_inv:=fun _=>rfl, right_inv:=fun _=>rfl,
       map_mul':=fun _ _=>rfl, map_add':=fun _ _=>rfl }
    exact ⟨eU.trans e₀⟩
   have hprime_case: ∀ p: ℕ, NPr p→ncd R=p→CCH R ∧
     (ncd (GaloisClosedMod.{u} R)=1∨ncd (GaloisClosedMod.{u} R)=2) := by
    intro p hp hcp; have: Fact p.Prime:=⟨hp⟩
    have h1ne: (1: R) ≠ 0:=fun h10 => by
     have: Subsingleton R:=subsingleton_of_zero_eq_one h10.symm
     have: ncd R=1:=Nat.card_unique
     linarith [hp.two_le]
    have hmin: ∀ m: ℕ, 0 < m→m < ncd R→(m: R) ≠ 0 := by
     intro m hm hmlt hm0; rw [hcp] at hmlt
     have hcop: NCp m p:=(hp.coprime_iff_not_dvd.2 (Nat.not_dvd_of_pos_of_lt hm hmlt)).symm
     have hp0: (p: R)=0 := by rwa [← hcp]
     have hgcd: ((Nat.gcd m p: ℕ): R)=0 := by
      have hb:=Nat.gcd_eq_gcd_ab m p
      have h1: ((Nat.gcd m p: ℕ): ℤ)=m*Nat.gcdA m p+p*Nat.gcdB m p:=hb
      have h2:=congrArg (Int.castRingHom R) h1; simpa [hm0,hp0] using h2
     rw [hcop.gcd_eq_one,Nat.cast_one] at hgcd; exact h1ne hgcd
    have he0: Nonempty (ULift.{u} (ZMod p) ≃+* R):=hcp ▸ hcyclic hmin; obtain ⟨e⟩:=he0
    have hvnr: VNR R:=fun r => by
     let x: ZMod p:=(e.symm r).down; have hx: e ⟨x⟩=r:=e.apply_symm_apply r; by_cases hx0: x=0
     · exact ⟨0,by rw [← hx,hx0,show (⟨(0: ZMod p)⟩: ULift (ZMod p))=0 from rfl,
        map_zero, zero_mul, zero_mul]⟩
     · have hxv: 0 < x.val:=Nat.pos_of_ne_zero fun h =>
        hx0 (ZMod.val_injective p (h.trans (val_zero (n:=p)).symm))
       have hcop: NCp x.val p :=
        (hp.coprime_iff_not_dvd.2 (Nat.not_dvd_of_pos_of_lt hxv x.val_lt)).symm
       let y: ZMod p:=(Nat.gcdA x.val p: ZMod p)
       have hxy: x*y=1 := by
        have hb:=congrArg (Int.castRingHom (ZMod p)) (Nat.gcd_eq_gcd_ab x.val p)
        rw [hcop.gcd_eq_one] at hb
        simpa [y,natCast_zmod_val,CharP.cast_eq_zero (ZMod p) p] using hb.symm
       refine ⟨e ⟨y⟩, ?_⟩
       calc r*e ⟨y⟩*r=e ⟨x*y*x⟩ := by rw [← hx,← map_mul,← map_mul]; rfl
         _ = r := by rw [hxy,one_mul,hx]
    have hv:=ko hvnr; exact ⟨hv.1,Or.inl hv.2.2⟩
   obtain ⟨cR,hc⟩: ∃ cR: ℕ, ncd R=cR:=⟨ncd R,rfl⟩
   have hc1: 1 ≤ cR:=hc ▸ hcard_pos; have hc7: cR ≤ 7:=hc ▸ hle
   interval_cases cR
   · have: Subsingleton R:=Finite.card_le_one_iff_subsingleton.1 (by omega)
     have hv:=ko (R:=R) fun r=>⟨0,sbl _ _⟩
     exact ⟨hv.1,Or.inl hv.2.2⟩
   · exact hprime_case 2 np2 (hc)
   · exact hprime_case 3 Nat.prime_three (hc)
   · exact fr4 R hc hcard_zero hcyclic
   · refine hprime_case 5 (Nat.prime_def_lt'.2 ⟨by omega,fun m hm1 hm2 hd => ?_⟩) hc
     interval_cases m <;> omega
   · exact fr6 R hc hcard_zero hcyclic
   · refine hprime_case 7 (Nat.prime_def_lt'.2 ⟨by omega,fun m hm1 hm2 hd => ?_⟩) hc
     interval_cases m <;> omega
 · exact fr8.{u}

/-! ## Section 5: Positive Resolution over Every PID, Complete Kaplansky-Ulm Galois Lattice,
Artinian PIRs `ℤ/nℤ`, and Von Neumann Regular Collapse -/

/-- Kaplansky-Ulm prime-power spectrum `S_p(M) = {k ≥ 1 | M[p] ∩ p^{k-1} M ⊄ p^k M}` of a right
module `M` over a commutative ring `R` at an element `p : R`. -/
def kaplanskySpectrum {R : Type u} [CommRing R] (p : R) (M : ModuleCat.{u} Rᵐᵒᵖ) : Set ℕ :=
  {k : ℕ | 1 ≤ k ∧ ∃ x : M, MulOpposite.op p • x = 0 ∧
    (∃ y : M, MulOpposite.op (p ^ (k - 1)) • y = x) ∧
    ¬ (∃ z : M, MulOpposite.op (p ^ k) • z = x)}

/-- Infinite-height `p`-socle indicator `D_p(M)`: existence of a nonzero `p`-torsion element of `M`
divisible by `p^n` for every `n : ℕ`. -/
def hasInfHeightSocle {R : Type u} [CommRing R] (p : R) (M : ModuleCat.{u} Rᵐᵒᵖ) : Prop :=
  ∃ x : M, x ≠ 0 ∧ MulOpposite.op p • x = 0 ∧
    ∀ n : ℕ, ∃ y : M, MulOpposite.op (p ^ n) • y = x

/-- Joint class spectrum `S_p(𝒜) = ⋃_{M ∈ 𝒜} S_p(M)`. -/
def classKaplanskySpectrum {R : Type u} [CommRing R] (p : R)
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Set ℕ :=
  ⋃ M ∈ 𝒜, kaplanskySpectrum p M

/-- Joint class infinite-height indicator `D_p(𝒜) = (∃ M ∈ 𝒜, D_p(M)) ∨ S_p(𝒜).Infinite`. -/
def classInfHeightSocle {R : Type u} [CommRing R] (p : R)
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  (∃ M ∈ 𝒜, hasInfHeightSocle p M) ∨ (classKaplanskySpectrum p 𝒜).Infinite

/-- Local Kaplansky-Ulm factor lattice `ℒ = {(S, d) ∈ 𝒫(ℕ_{≥ 1}) × Bool | S.Infinite → d = true}`,
ordered componentwise by `S₁ ⊆ S₂ ∧ (d₁ = true → d₂ = true)`. -/
def LocalUlmLattice : Type :=
  {q : Set ℕ × Bool // (∀ k ∈ q.1, 1 ≤ k) ∧ (q.1.Infinite → q.2 = true)}
noncomputable instance instCompleteLatticeLocalUlmLattice : CompleteLattice LocalUlmLattice where
  le a b := a.1.1 ⊆ b.1.1 ∧ (a.1.2 = true → b.1.2 = true)
  le_refl _ := ⟨Set.Subset.rfl, id⟩
  le_trans _ _ _ h₁ h₂ := ⟨h₁.1.trans h₂.1, h₂.2 ∘ h₁.2⟩
  le_antisymm a b h₁ h₂ := Subtype.ext (Prod.ext (Set.Subset.antisymm h₁.1 h₂.1)
    (Bool.eq_iff_iff.2 ⟨h₁.2, h₂.2⟩))
  sup a b :=
    ⟨(a.1.1 ∪ b.1.1, a.1.2 || b.1.2),
     fun k hk => hk.elim (a.2.1 k) (b.2.1 k),
     fun hinf => ((Set.infinite_union.1 hinf).elim (fun ha => Bool.or_eq_true_iff.2 (Or.inl (a.2.2
       ha)))
       (fun hb => Bool.or_eq_true_iff.2 (Or.inr (b.2.2 hb))))⟩
  le_sup_left _ _ := ⟨Set.subset_union_left, fun h => Bool.or_eq_true_iff.2 (Or.inl h)⟩
  le_sup_right _ _ := ⟨Set.subset_union_right, fun h => Bool.or_eq_true_iff.2 (Or.inr h)⟩
  sup_le _ _ _ ha hb :=
    ⟨Set.union_subset ha.1 hb.1,
     fun h => (Bool.or_eq_true_iff.1 h).elim ha.2 hb.2⟩
  inf a b :=
    ⟨(a.1.1 ∩ b.1.1, a.1.2 && b.1.2),
     fun k hk => a.2.1 k hk.1,
     fun hinf => Bool.and_eq_true_iff.2
       ⟨a.2.2 (hinf.mono Set.inter_subset_left), b.2.2 (hinf.mono Set.inter_subset_right)⟩⟩
  inf_le_left _ _ := ⟨Set.inter_subset_left, fun h => (Bool.and_eq_true_iff.1 h).1⟩
  inf_le_right _ _ := ⟨Set.inter_subset_right, fun h => (Bool.and_eq_true_iff.1 h).2⟩
  le_inf _ _ _ ha hb :=
    ⟨Set.subset_inter ha.1 hb.1, fun h => Bool.and_eq_true_iff.2 ⟨ha.2 h, hb.2 h⟩⟩
  sSup T :=
    ⟨(⋃ x ∈ T, x.1.1,
      @dite Bool ((∃ x ∈ T, x.1.2 = true) ∨ (⋃ x ∈ T, x.1.1).Infinite)
        (Classical.propDecidable _) (fun _ => true) (fun _ => false)),
     fun k hk =>
       let ⟨x, hx⟩ := Set.mem_iUnion.1 hk
       let ⟨_, hkx⟩ := Set.mem_iUnion.1 hx
       x.2.1 k hkx,
     fun hinf => @dif_pos ((∃ x ∈ T, x.1.2 = true) ∨ (⋃ x ∈ T, x.1.1).Infinite)
       (Classical.propDecidable _) (Or.inr hinf) Bool (fun _ => true) (fun _ => false)⟩
  isLUB_sSup T :=
    ⟨fun x hx => ⟨fun _ hk => Set.mem_biUnion hx hk,
      fun hd => @dif_pos ((∃ y ∈ T, y.1.2 = true) ∨ (⋃ y ∈ T, y.1.1).Infinite)
        (Classical.propDecidable _) (Or.inl ⟨x, hx, hd⟩) Bool (fun _ => true) (fun _ => false)⟩,
     fun z hz => ⟨Set.iUnion₂_subset fun _ hx => (hz hx).1, fun hd =>
       (Classical.propDecidable ((∃ x ∈ T, x.1.2 = true) ∨ (⋃ x ∈ T, x.1.1).Infinite)).byCases
         (fun hor => hor.elim (fun ⟨_, hx, hxd⟩ => (hz hx).2 hxd)
           (fun hinf => z.2.2 (hinf.mono (Set.iUnion₂_subset fun _ hx => (hz hx).1))))
         (fun hn => False.elim (Bool.false_ne_true
           ((@dif_neg _ (Classical.propDecidable _) hn Bool
             (fun _ => true) (fun _ => false)).symm.trans hd)))⟩⟩
  sInf T :=
    ⟨({k : ℕ | 1 ≤ k ∧ ∀ x ∈ T, k ∈ x.1.1},
      @dite Bool (∀ x ∈ T, x.1.2 = true) (Classical.propDecidable _)
        (fun _ => true) (fun _ => false)),
     fun _ hk => hk.1,
     fun hinf => @dif_pos (∀ x ∈ T, x.1.2 = true) (Classical.propDecidable _)
       (fun x hx => x.2.2 (hinf.mono fun _ hk => hk.2 x hx)) Bool
       (fun _ => true) (fun _ => false)⟩
  isGLB_sInf T :=
    ⟨fun x hx => ⟨fun _ hk => hk.2 x hx, fun hd =>
      (Classical.propDecidable (∀ y ∈ T, y.1.2 = true)).byCases (fun hall => hall x hx)
        (fun hn => False.elim (Bool.false_ne_true
          ((@dif_neg _ (Classical.propDecidable _) hn Bool
            (fun _ => true) (fun _ => false)).symm.trans hd)))⟩,
     fun z hz => ⟨fun k hk => ⟨z.2.1 k hk, fun _ hx => (hz hx).1 hk⟩,
      fun hd => @dif_pos (∀ x ∈ T, x.1.2 = true) (Classical.propDecidable _)
        (fun _ hx => (hz hx).2 hd) Bool (fun _ => true) (fun _ => false)⟩⟩
  top := ⟨({k : ℕ | 1 ≤ k}, true), fun _ hk => hk, fun _ => rfl⟩
  le_top a := ⟨a.2.1, fun _ => rfl⟩
  bot := ⟨(∅, false), fun _ h => False.elim h, fun h => False.elim (h Set.finite_empty)⟩
  bot_le _ := ⟨Set.empty_subset _, fun h => False.elim (Bool.false_ne_true h)⟩

/-- Setoid of associate equivalence on irreducible elements of a commutative ring `R`. -/
def primeRepSetoid (R : Type u) [CommRing R] : Setoid {p : R // Irreducible p} where
  r a b := Associated a.1 b.1
  iseqv := ⟨fun a => Associated.refl a.1, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩

/-- Associate classes of irreducible elements of a commutative ring `R` (the maximal spectrum of a
Principal Ideal Domain `R`). -/
def PrimeRep (R : Type u) [CommRing R] : Type u :=
  Quotient (primeRepSetoid R)

/-- Galois-closed right-module class determined by a prime-indexed Kaplansky-Ulm profile
`I : PrimeRep R → LocalUlmLattice`. -/
def pidProfileClass {R : Type u} [CommRing R] (I : PrimeRep R → LocalUlmLattice) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {M | ∀ p : {p : R // Irreducible p},
    kaplanskySpectrum p.1 M ⊆ (I (Quotient.mk (primeRepSetoid R) p)).1.1 ∧
      (hasInfHeightSocle p.1 M → (I (Quotient.mk (primeRepSetoid R) p)).1.2 = true)}
open Mathoverflow424900 renaming LocalUlmLattice -> LUL, primeRepSetoid -> prs, PrimeRep -> PRp,
  pidProfileClass -> ppc

/-! ### Core Kaplansky-Ulm proof over an arbitrary Principal Ideal Domain `R : Type u` -/

private lemma jt {R : Type u} [CommRing R] (M : ModuleCat.{u} Rᵐᵒᵖ) (r : R) :
 ∃ e : BT R M (mco R (R ⧸ isp ({r} : Set R))) ≃+ (M ⧸ range (lsmul Rᵐᵒᵖ M (op r))),
  ∀ m: M, e (balancedTmul R m (qmk _ 1))=smk m := by
 let I:=isp ({r} : Set R); let rM:=range (lsmul Rᵐᵒᵖ M (op r))
 let toQ: BT R M (mco R (R ⧸ I)) →+ (M ⧸ rM):=qk (amk (fun m =>
     agl I.toAddSubgroup (amk (fun s: R=>smk (op s•m))
       (fun s1 s2=>by rw [moa,add_smul,smka]))
      (fun s hs=>by
       obtain ⟨t,rfl⟩:=mss.1 hs
       exact (sez rM).2 ⟨op t•m, by
         change op r•(op t•m)=op (r*t)•m; rw [← mul_smul,← op_mul,mul_comm]⟩))
    (fun m1 m2=>axt fun q=>by
     obtain ⟨s,rfl⟩:=qms q; exact congrArg (mkQ rM) (smul_add (op s) m1 m2)))
   (fun c m q=>by
    obtain ⟨s,rfl⟩:=qms q
    change smk (op s•(op c•m))=smk (op (c*s)•m)
    rw [op_mul,mul_smul])
 let fromQ: (M ⧸ rM) →+ BT R M (mco R (R ⧸ I)):=agl rM.toAddSubgroup (amk
    (fun m=>balancedTmul R m (qmk I 1))
    (fun m1 m2=>qb m1 m2 _))
   (by
    rintro _ ⟨m,rfl⟩; change balancedTmul R (op r•m) (qmk I 1)=0; rw [qa]
    have h0: r•qmk I (1: R)=0 :=
     qez.2 (by change r*1∈I; rw [mul_one]; exact iss rfl)
    rw [h0,qe])
 refine ⟨{ toFun := toQ, invFun := fromQ,
           left_inv:=qi (by rw [map_zero,map_zero]) (fun m q=>by
             obtain ⟨s,rfl⟩:=qms q; change balancedTmul R (op s•m) (qmk I 1)=_; rw [qa]; congr 1
             change qmk I (s*1)=_; rw [mul_one])
            (fun x y hx hy=>by rw [map_add,map_add,hx,hy]),
           right_inv:=fun w=>by
            obtain ⟨m,rfl⟩:=mkQ_surjective rM w; exact congrArg smk (one_smul Rᵐᵒᵖ m),
           map_add':=toQ.map_add }, fun m=>by
  change smk (op (1: R)•m)=_; rw [op_one,one_smul]⟩
private lemma ju1 {R : Type u} [CommRing R] [IsDomain R] (p : R) (hp : p ≠ 0) (k : ℕ) (hk : 1 ≤ k) :
 ∃ Epk : LeftShortExact.{u} R,
  ∀ M : ModuleCat.{u} Rᵐᵒᵖ, TensorExact M Epk ↔ k ∉ kaplanskySpectrum p M := by
   let Ik: ℕ→Ideal R:=fun n=>isp ({p ^ n}: Set R)
   let A:=mco R (R ⧸ Ik k); let B1:=R ⧸ Ik (k+1); let B2:=R ⧸ Ik (k - 1)
   let B:=mco R (B1 × B2); let f: A ⟶ B:=moh (Submodule.liftQ (Ik k)
    { toFun := fun r => (qmk (Ik (k + 1)) (p * r),
       qmk (Ik (k - 1)) r)
      map_add':=fun _ _=>Prod.ext (by rw [mul_add,map_add]; rfl) rfl
      map_smul':=fun s r=>Prod.ext
       (congrArg (qmk (Ik (k+1))) (mul_left_comm p s r))
       rfl }
    (fun r hr=>by
     obtain ⟨t,rfl⟩:=mss.1 hr; refine Prod.ext (qez.2 (mss.2
      ⟨t,by rw [pow_succ',mul_assoc]⟩))
      (qez.2 (mss.2 ⟨p*t, by
        have hpk: p ^ k=p ^ (k - 1)*p := by
         cases k with | zero=>omega | succ n=>simp [pow_succ]
        rw [hpk,mul_assoc]⟩))))
   have hfinj: Injective f := by
    rw [injective_iff_map_eq_zero]; intro q hq; obtain ⟨r,rfl⟩:=qms q
    obtain ⟨t,ht⟩:=mss.1 (qez.1 (congrArg Prod.fst hq))
    exact qez.2 (mss.2 ⟨t,mul_left_cancel₀ hp (by rw [← mul_assoc,← pow_succ',ht])⟩)
   let Epk:=qv f hfinj; refine ⟨Epk,fun M => ?_⟩
   rw [txi]; obtain ⟨eA,heA⟩:=jt M (p ^ k); obtain ⟨eB₁,heB₁⟩:=jt M (p ^ (k+1))
   obtain ⟨eB₂,heB₂⟩:=jt M (p ^ (k - 1)); let p1: B →ₗ[R] B1:=lfs R B1 B2
   let p₂: B →ₗ[R] B2:=lsn R B1 B2; have hB_inj: ∀ z: BT R M B,
    balancedLTensor M p1 z=0→balancedLTensor M p₂ z=0→z=0:=fun z h₁ h₂ => by
    have hext: (balancedLTensor M (lin R B1 B2)).comp (balancedLTensor M p1) +
     (balancedLTensor M (lir R B1 B2)).comp (balancedLTensor M p₂) =
     AddMonoidHom.id _:=qj fun m (b: B1 × B2) =>
     (qc (M:=M) (N:=B) m (b.1,0) (0,b.2)).symm.trans
      (congrArg (balancedTmul R (M:=M) (N:=B) m) (Prod.ext (add_zero b.1) (zero_add b.2)))
    have hz:=dcf hext z; change balancedLTensor M _ (balancedLTensor M p1 z) +
     balancedLTensor M _ (balancedLTensor M p₂ z)=z at hz
    rw [h₁,h₂,map_zero,map_zero,add_zero] at hz; exact hz.symm
   have hc₁: ∀ m: M, eB₁ (balancedLTensor M p1
    (balancedLTensor M f.hom (eA.symm (smk m)))) =
    smk (op p•m):=fun m=>by
    have hsym: eA.symm (smk m)=balancedTmul R m (qmk (Ik k) 1) :=
     eA.injective (by rw [eA.apply_symm_apply,heA])
    rw [hsym]; change eB₁ (balancedTmul R m (p•qmk (Ik (k+1)) (1: R)))=_; rw [← qa,heB₁]
   have hc₂: ∀ m: M, eB₂ (balancedLTensor M p₂
    (balancedLTensor M f.hom (eA.symm (smk m)))) =
    smk m:=fun m=>by
    have hsym: eA.symm (smk m)=balancedTmul R m (qmk (Ik k) 1) :=
     eA.injective (by rw [eA.apply_symm_apply,heA])
    rw [hsym]; exact heB₂ m
   constructor
   · intro hinj ⟨_, x, hpx, ⟨y,hy⟩, hnot⟩
     have hz0: balancedLTensor M f.hom (eA.symm (smk x))=0 := by
      refine hB_inj _ (eB₁.injective ?_) (eB₂.injective ?_)
      · rw [hc₁,hpx,map_zero,Submodule.Quotient.mk_zero]
      · rw [hc₂,map_zero]; exact (sez _).2 ⟨y,hy⟩
     have hx0: smk x=0 :=
      eA.symm.injective (hinj (hz0.trans (map_zero _).symm) |>.trans (map_zero _).symm)
     obtain ⟨z,hz⟩:=(sez _).1 hx0; exact hnot ⟨z,hz⟩
   · intro hnot z₁ z2 hz; apply sub_eq_zero.1
     obtain ⟨x,hx⟩:=mkQ_surjective _ (eA (z₁ - z2))
     have hfz: balancedLTensor M f.hom (eA.symm (smk x))=0 := by
      have hx': eA.symm (smk x)=z₁ - z2 :=
       (congrArg eA.symm hx).trans (eA.symm_apply_apply (z₁ - z2))
      exact (congrArg (balancedLTensor M f.hom) hx').trans ((map_sub (balancedLTensor M f.hom) z₁
        z2).trans (sub_eq_zero.2 hz))
     have h1: (smk (op p•x): M ⧸ range (lsmul Rᵐᵒᵖ M
       (op (p ^ (k+1)))))=0 := by
      rw [← hc₁,hfz,map_zero,map_zero]
     have h2: (smk x: M ⧸ range (lsmul Rᵐᵒᵖ M (op (p ^ (k - 1)))))=0 := by
      rw [← hc₂,hfz,map_zero,map_zero]
     obtain ⟨w,hw⟩:=(sez _).1 h1; obtain ⟨y,hy⟩:=(sez _).1 h2; let x': M:=x - op (p ^ k)•w
     have hpx': op p•x'=0 := by
      have hw': op (p ^ (k+1))•w=op p•x:=hw; change op p•(x - op (p ^ k)•w)=0
      rw [smul_sub,← hw',← zn,← pow_succ',sub_self]
     have hy': ∃ y₀: M, op (p ^ (k - 1))•y₀=x' := by
      have hy0: op (p ^ (k - 1))•y=x:=hy; refine ⟨y - op p•w,?_⟩; rw [smul_sub,hy0,← zn]
      have hk': p ^ (k - 1)*p=p ^ k := by
       cases k with | zero=>omega | succ n=>exact (pow_succ p n).symm
      rw [hk']
     have hx'k: ∃ z: M, op (p ^ k)•z=x' := by
      by_contra hnk; exact hnot ⟨hk,x',hpx',hy',hnk⟩
     obtain ⟨z,hz'⟩:=hx'k; have hxk: op (p ^ k)•(z+w)=x := by rw [smul_add,hz']; dsimp [x']; abel
     exact eA.injective ((hx.symm.trans ((sez _).2 ⟨z+w,hxk⟩)).trans (map_zero eA).symm)
private lemma ju2 {R : Type u} [CommRing R] [IsDomain R] (p : R) (hp : p ≠ 0) (K : ℕ) :
 ∃ EpK : LeftShortExact.{u} R, ∀ M : ModuleCat.{u} Rᵐᵒᵖ, TensorExact M EpK ↔
  (∀ k: ℕ, K < k → k ∉ kaplanskySpectrum p M)∧¬ hasInfHeightSocle p M := by
   let Ik: ℕ→Ideal R:=fun n=>isp ({p ^ n}: Set R)
   let A:=mco R R; let B2:=R ⧸ Ik K; let B:=mco R (R × B2); let f: A ⟶ B:=moh
    { toFun := fun r => (p * r, qmk (Ik K) r)
      map_add':=fun _ _=>Prod.ext (mul_add p _ _) rfl
      map_smul':=fun s r=>Prod.ext (mul_left_comm p s r) rfl }
   have hfinj: Injective f:=fun r1 r2 h=>mul_left_cancel₀ hp (congrArg Prod.fst h)
   let EpK:=qv f hfinj; refine ⟨EpK,fun M => ?_⟩
   rw [txi]; let eR: BT R M (mco R R) ≃+ M :=
    { toFun := qk
       (amk (fun m=>amk (fun r=>op r•m)
         (fun r1 r2=>by rw [moa,add_smul]))
        (fun m1 m2=>axt fun r=>smul_add _ m1 m2))
       (fun c m r=>by change op r•(op c•m)=op (c*r)•m; rw [op_mul,mul_smul])
      invFun:=fun m=>balancedTmul R m 1
      left_inv:=qi (by simp only [map_zero,qd]) (fun m r=>by
        change balancedTmul R (op r•m) (1: R)=balancedTmul R m r; rw [qa,smul_eq_mul,mul_one])
       (fun x y hx hy=>by dsimp at hx hy ⊢; rw [map_add,qb,hx,hy])
      right_inv:=fun m=>by change op (1: R)•m=m; rw [op_one,one_smul]
      map_add':=map_add _ }
   obtain ⟨eB₂,heB₂⟩:=jt M (p ^ K); let p1: B →ₗ[R] R:=lfs R R B2; let p₂: B →ₗ[R] B2:=lsn R R B2
   have hcond_iff: Injective (balancedLTensor M f.hom)↔∀ x: M, op p•x=0 →
     (∃ y: M, op (p ^ K)•y=x)→x=0 := by
    constructor
    · intro hinj x hpx ⟨y,hy⟩
      have hz: balancedLTensor M f.hom (eR.symm x)=0 := by
       have h1: balancedLTensor M p1 (balancedLTensor M f.hom (eR.symm x))=0 :=
        eR.injective ((show eR (balancedLTensor M p1 (balancedLTensor M f.hom (eR.symm x))) =
         op (p*1)•x from rfl).trans (by rw [mul_one,hpx,map_zero]))
       have h2: balancedLTensor M p₂ (balancedLTensor M f.hom (eR.symm x))=0 :=
        eB₂.injective ((show eB₂ (balancedLTensor M p₂ (balancedLTensor M f.hom (eR.symm x))) =
         eB₂ (balancedTmul R x (qmk (Ik K) 1)) from rfl).trans
         (by rw [heB₂,map_zero]; exact (sez _).2 ⟨y,hy⟩))
       have hsum: ∀ w: BT R M B, balancedLTensor M (lin R R B2) (balancedLTensor M p1 w) +
         balancedLTensor M (lir R R B2) (balancedLTensor M p₂ w)=w :=
        qi (by simp only [map_zero,add_zero]) (fun m (b: R × B2) =>
          (qc m ((b.1,0): B) ((0,b.2): B)).symm.trans
           (congrArg (balancedTmul R m) (Prod.ext (add_zero b.1) (zero_add b.2))))
         (fun a b ha hb=>by
          simp only [map_add]; calc _ = _+_ := by abel
           _=a+b:=congrArg₂ (· + ·) ha hb)
       rw [← hsum (balancedLTensor M f.hom (eR.symm x)),h1,h2,map_zero,map_zero,add_zero]
      exact eR.symm.injective ((hinj (hz.trans (map_zero _).symm)).trans (map_zero eR.symm).symm)
    · intro hc z₁ z2 hz; apply sub_eq_zero.1
      set x:=eR (z₁ - z2)
      have hfx: balancedLTensor M f.hom (balancedTmul R x 1)=0 := by
       change balancedLTensor M f.hom (eR.symm (eR (z₁ - z2)))=0
       rw [eR.symm_apply_apply,map_sub,hz,sub_self]
      have hpx: op p•x=0 := by
       have h1: op (p*1)•x=0 :=
        (congrArg (fun w=>eR (balancedLTensor M p1 w)) hfx).trans (by simp only [map_zero])
       rwa [mul_one] at h1
      have hKx: ∃ y: M, op (p ^ K)•y=x := by
       have h2:=congrArg (fun w=>eB₂ (balancedLTensor M p₂ w)) hfx
       simp only [map_zero,p₂,f,qg] at h2; change eB₂ (balancedTmul R x (qmk (Ik K) 1))=0 at h2
       rw [heB₂] at h2; exact (sez _).1 h2
      exact eR.injective (by rw [map_zero]; exact hc x hpx hKx)
   refine hcond_iff.trans ?_; constructor
   · intro hc
     refine ⟨fun k hKk ⟨_, x, hpx, ⟨y,hy⟩, hnk⟩ => ?_, fun ⟨x,hx0,hpx,hall⟩ =>
      hx0 (hc x hpx (hall K))⟩
     have hKx: ∃ y₀: M, op (p ^ K)•y₀=x:=⟨op (p ^ (k - 1 - K))•y, by
       rw [← mul_smul,← op_mul,← pow_add,show k - 1 - K+K=k - 1 by omega,hy]⟩
     exact hnk ⟨0,by rw [smul_zero,hc x hpx hKx]⟩
   · rintro ⟨hnk,hnD⟩ x hpx hKx; by_contra hx0; apply hnD
     refine ⟨x,hx0,hpx,fun n => ?_⟩
     by_cases hn: n≤K
     · obtain ⟨y,hy⟩:=hKx
       exact ⟨op (p ^ (K - n))•y, by
        rw [← mul_smul,← op_mul,← pow_add,show K - n+n=K by omega,hy]⟩
     · have hind: ∀ d: ℕ, ∃ y: M, op (p ^ (K+d))•y=x := by
        intro d; induction d with
        | zero=>simpa using hKx
        | succ d ih =>
         by_contra hnot; exact hnk (K+d+1) (by omega) ⟨by omega,x,hpx,by simpa using ih,hnot⟩
       simpa [show K+(n - K)=n by omega] using hind (n - K)

private lemma jv {R : Type u} [CommRing R] [IsDomain R]
 [IsPrincipalIdealRing R] {p : R} (hp : Irreducible p) {k : ℕ} {M : ModuleCat.{u} Rᵐᵒᵖ}
 (hk : k ∈ kaplanskySpectrum p M) :
 IsDirectSummandMod (crm (R ⧸ isp ({p ^ k} : Set R))) M := by
 obtain ⟨hk1, x, hpx, ⟨y,hy⟩, hnot⟩:=hk; let Qk:=R ⧸ isp ({p ^ k} : Set R)
 have hpk_y: op (p ^ k)•y=0 := by
  have: p ^ k=p*p ^ (k - 1) := by cases k with | zero=>omega | succ n=>simp [pow_succ']
  rw [this,zn,hy,hpx]
 let secLin: Qk →+ M:=agl (isp ({p ^ k} : Set R)).toAddSubgroup
  (amk (fun r: R=>op r•y) fun a b=>by rw [moa,add_smul])
  fun r hr=>by
   obtain ⟨t,rfl⟩:=mss.1 hr; change op (p ^ k*t)•y=0; rw [mul_comm,zn,hpk_y,smul_zero]
 let sec: crm (R:=R) Qk ⟶ M:=zp secLin fun s q => by obtain ⟨r,rfl⟩:=qms q; exact zn s r y
 let pkM: Submodule Rᵐᵒᵖ M:=range (lsmul Rᵐᵒᵖ M (op (p ^ k))); let Mbar:=M ⧸ pkM
 let modQkM: Module Qk Mbar :=
  { smul := fun q w =>
     agl (isp ({p ^ k}: Set R)).toAddSubgroup (amk (fun r: R=>amk
        (fun z: Mbar=>op r•z) (smul_add _))
       (fun r1 r2=>axt fun z=>by
         change op (r1+r2)•z=op r1•z+op r2•z; rw [moa,add_smul]))
      (fun r hr=>by
       ext z
       obtain ⟨m,rfl⟩:=mkQ_surjective pkM z; obtain ⟨t,rfl⟩:=mss.1 hr
       change smk (op (p ^ k*t)•m)=(0: Mbar)
       exact (sez pkM).2 ⟨op t•m, by
        change op (p ^ k)•(op t•m)=_; rw [← mul_smul,← op_mul,mul_comm]⟩) q w
    one_smul:=fun z=>by change op (1: R)•z=z; rw [op_one,one_smul]
    mul_smul:=fun q1 q2 z=>by
     obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2
     change op (r1*r2)•z=op r1•(op r2•z); rw [op_mul,mul_comm,mul_smul]
    smul_zero:=fun q=>by obtain ⟨r,rfl⟩:=qms q; exact smul_zero (op r)
    smul_add:=fun q z₁ z2=>by obtain ⟨r,rfl⟩:=qms q; exact smul_add (op r) z₁ z2
    add_smul:=fun q1 q2 z=>by
     obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2
     change op (r1+r2)•z=op r1•z+op r2•z; rw [moa,add_smul]
    zero_smul:=fun z=>by exact _root_.zero_smul Rᵐᵒᵖ z }
 let secQk: Qk →ₗ[Qk] Mbar :=
  { toFun := fun q => mkQ pkM (sec q)
    map_add':=fun q1 q2=>(congrArg (mkQ pkM) (sec.hom.map_add q1 q2)).trans (map_add (mkQ pkM) _ _)
    map_smul':=fun s q=>by
     obtain ⟨rs,rfl⟩:=qms s; obtain ⟨rq,rfl⟩:=qms q
     change mkQ pkM (op (rs*rq)•y)=op rs•mkQ pkM (op rq•y)
     rw [← map_smul,← mul_smul,← op_mul,mul_comm] }
 have hfactor_p: ∀ r: R, ∃ s: ℕ, s ≤ k ∧
  ((s=k∧p ^ k∣r)∨(s<k∧∃ u: R, r=p ^ s*u∧¬ (p∣u))) := by
  intro r; have hind: ∀ t: ℕ, t≤k→p ^ t∣r→∃ s: ℕ, s≤k ∧
    ((s=k∧p ^ k∣r)∨(s<k∧∃ u: R, r=p ^ s*u∧¬ (p∣u))) := by
   intro t
   induction hk_sub: k - t generalizing t with
   | zero =>
    intro htk hd; have htk': t=k := by omega
    subst htk'; exact ⟨t, le_rfl, Or.inl ⟨rfl,hd⟩⟩
   | succ d ih =>
    intro htk ⟨u,hu⟩; by_cases hpu: p∣u
    · obtain ⟨v,rfl⟩:=hpu; exact ih (t+1) (by omega) (by omega) ⟨v,by rw [hu,pow_succ]; ring⟩
    · exact ⟨t, htk, Or.inr ⟨by omega,u,hu,hpu⟩⟩
  exact hind 0 (Nat.zero_le k) ⟨r,by rw [pow_zero,one_mul]⟩
 have hsecQk_inj: Injective secQk := by
  rw [injective_iff_map_eq_zero]; intro q hq; obtain ⟨r,rfl⟩:=qms q; obtain ⟨z,hz⟩:=(sez pkM).1 hq
  rcases hfactor_p r with ⟨s, _, ⟨_,hd⟩ | ⟨hsk,u,rfl,hpu⟩⟩
  · exact qez.2 (mss.2 hd)
  · exfalso; apply hnot
    obtain ⟨a,b,hab⟩: IsCoprime u p:=((cin hp).2 hpu).symm
    have hz': op (p ^ k)•z=op (p ^ s*u)•y:=hz; have hux: op u•x =
     op (p ^ k)•(op (p ^ (k - 1 - s))•z) := by
     calc op u•x
           = op (u*p ^ (k - 1))•y := by rw [← hy,zn]
       _=op (p ^ (k - 1 - s))•(op (p ^ s*u)•y) := by
        rw [← zn]; congr 2
        have: p ^ (k - 1)=p ^ s*p ^ (k - 1 - s) := by
         rw [← pow_add,show s+(k - 1 - s)=k - 1 by omega]
        rw [this]; ring
       _=op (p ^ (k - 1 - s))•(op (p ^ k)•z) := by rw [hz']
       _=_:=smul_comm _ _ z
    refine ⟨op a•(op (p ^ (k - 1 - s))•z),?_⟩
    calc op (p ^ k)•(op a•(op (p ^ (k - 1 - s))•z))
          = op a•(op u•x) := by rw [hux,smul_comm]
      _=op (a*u+b*p)•x := by
       rw [moa,add_smul,← mul_smul,← op_mul,mul_comm u a]
       have hbp: op (b*p)•x=0 := by rw [mul_comm,op_mul,mul_smul,hpx,smul_zero]
       rw [hbp,add_zero]
      _=x := by rw [hab,op_one,one_smul]
 have hQk_baer: Baer Qk Qk:=fun J g => by
  let Jpre: Ideal R:=J.comap (qmk (isp ({p ^ k}: Set R))); obtain ⟨d,hd⟩:=principal Jpre
  have hpk_Jpre: p ^ k∈Jpre := by
   have h0: qmk (isp ({p ^ k}: Set R)) (p ^ k)=0:=qez.2 (iss rfl)
   change qmk (isp ({p ^ k}: Set R)) (p ^ k)∈J; rw [h0]; exact J.zero_mem
  rcases hfactor_p d with ⟨s, _, ⟨_,hpkd⟩ | ⟨hsk,u,rfl,hpu⟩⟩
  · refine ⟨0,fun q hq => ?_⟩
    obtain ⟨r,rfl⟩:=qms q; have hr: r∈Jpre:=hq; rw [hd,mss] at hr
    have hq0: (qmk (isp ({p ^ k}: Set R)) r)=0:=qez.2 (mss.2 (dvd_trans hpkd hr))
    have: (⟨qmk _ r,hq⟩: J)=0:=sxt hq0; rw [this,map_zero]; rfl
  · have hps_mem: qmk (isp ({p ^ k}: Set R)) (p ^ s)∈J := by
     have hcop: IsCoprime u (p ^ k):=((cin hp).2 hpu).symm.pow_right; obtain ⟨a,b,hab⟩:=hcop
     have hd_mem: p ^ s*u∈Jpre:=hd ▸ iss rfl
     have: p ^ s=a*(p ^ s*u)+(b*p ^ s)*p ^ k := by
       rw [show a*(p ^ s*u)+(b*p ^ s)*p ^ k=p ^ s*(a*u+b*p ^ k) by ring,hab,mul_one]
     change p ^ s∈Jpre; rw [this]
     exact Jpre.add_mem (Jpre.mul_mem_left a hd_mem) (Jpre.mul_mem_left _ hpk_Jpre)
    obtain ⟨w,hw⟩:=qms (g ⟨_,hps_mem⟩)
    have hkill: p ^ k∣p ^ (k - s)*w := by
     apply mss.1
     apply qez.1
     have h1: qmk (isp ({p ^ k}: Set R)) (p ^ (k - s)) •
      g ⟨_,hps_mem⟩=0 := by
      rw [← map_smul]; have h0: (qmk (isp ({p ^ k}: Set R)) (p ^ (k - s)) •
       ⟨qmk _ (p ^ s),hps_mem⟩: J)=0:=sxt
       (qez.2 (by
        change p ^ (k - s)*p ^ s∈isp ({p ^ k}: Set R)
        rw [← pow_add,show k - s+s=k by omega]; exact iss rfl))
      rw [h0,map_zero]
     rwa [← hw,smul_eq_mul,← map_mul] at h1
    obtain ⟨c,hc⟩:=hkill; have hps_w: w=p ^ s*c:=mul_left_cancel₀ (pow_ne_zero (k - s) hp.ne_zero)
     (by rw [hc,← mul_assoc,← pow_add,show k - s+s=k by omega])
    let q₀: Qk:=qmk _ c
    refine ⟨{ toFun := fun q => q * q₀
              map_add':=fun a b=>add_mul a b q₀
              map_smul':=fun a b=>mul_assoc a b q₀ }, fun q hq => ?_⟩
    obtain ⟨r,rfl⟩:=qms q; have hrJ: r∈Jpre:=hq; rw [hd] at hrJ; obtain ⟨t,rfl⟩:=mss.1 hrJ
    have hsub: (⟨qmk (isp ({p ^ k}: Set R)) (p ^ s*u*t),hq⟩: J) =
     qmk (isp ({p ^ k}: Set R)) (u*t)•⟨qmk _ (p ^ s),hps_mem⟩ :=
     sxt (congrArg (qmk (isp ({p ^ k}: Set R))) (show p ^ s*u*t=u*t*p ^ s by ring))
    rw [hsub,map_smul,← hw,hps_w]; change qmk _ (p ^ s*u*t*c)=qmk _ ((u*t)*(p ^ s*c)); congr 1; ring
 let: MIj Qk Qk:=hQk_baer.injective
 obtain ⟨retQk,hretQk⟩:=mdu secQk hsecQk_inj (LinearMap.id: Qk →ₗ[Qk] Qk)
 let:=(crm (R:=R) Qk).isModule
 let ret: M ⟶ crm (R:=R) Qk:=moh (X:=M) (Y:=crm (R:=R) Qk)
  { toFun := fun m => retQk (mkQ pkM m)
    map_add':=fun m1 m2=>(congrArg retQk (map_add (mkQ pkM) m1 m2)).trans (retQk.map_add _ _)
    map_smul':=fun r m =>
     retQk.map_smul (qmk (isp ({p ^ k}: Set R)) (unop r)) (mkQ pkM m) }
 exact ⟨sec,ret,mhe (lxt fun q => by exact hretQk q)⟩
private noncomputable def jw {R : Type u} [CommRing R] (p : R) :
 ULift.{u} ℕ ⥤ ModuleCat.{u} Rᵐᵒᵖ where
 obj n:=crm (R:=R) (R ⧸ isp ({p ^ n.down} : Set R))
 map {a b} f :=
  let m: (R ⧸ isp ({p ^ a.down} : Set R)) →ₗ[R] (R ⧸ isp ({p ^ b.down} : Set R)) :=
   Submodule.liftQ _ ((Ideal.Quotient.mkₐ R _).toLinearMap.comp
    (lsmul R R (p ^ (b.down - a.down)))) fun r hr => by
     obtain ⟨t,rfl⟩:=mss.1 hr; have hle: a.down ≤ b.down:=f.down.down; exact qez.2 (mss.2
      ⟨t, by change p ^ (b.down - a.down)*(p ^ a.down*t)=p ^ b.down*t
             rw [← mul_assoc,← pow_add,Nat.sub_add_cancel hle]⟩)
  zo m
 map_id n:=mhe <| lxt fun q => by
  obtain ⟨r,rfl⟩:=qms q; change qmk _ (p ^ (n.down - n.down)*r)=qmk _ r
  rw [Nat.sub_self,pow_zero,one_mul]
 map_comp {a b c} f g:=mhe <| lxt fun q => by
  obtain ⟨r,rfl⟩:=qms q; have h1: a.down ≤ b.down:=f.down.down
  have h2: b.down ≤ c.down:=g.down.down; change qmk _ (p ^ (c.down - a.down)*r) =
   qmk _ (p ^ (c.down - b.down)*(p ^ (b.down - a.down)*r))
  rw [← mul_assoc,← pow_add,show c.down - b.down+(b.down - a.down)=c.down - a.down by omega]
private noncomputable def jz {R : Type u} [CommRing R] (p : R) : ModuleCat.{u} Rᵐᵒᵖ := fcl.{u,u}
 (jw p)
private lemma ga {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] (D : ModuleCat.{u}
  Rᵐᵒᵖ)
 (hdiv : ∀ (r : R) (x : D), r ≠ 0 → ∃ y : D, op r • y = x) :
 MIj Rᵐᵒᵖ D := by
 refine (Module.Baer.injective fun I g => ?_)
 let I₀: Ideal R :=
  { carrier := {r : R | op r ∈ I}
    zero_mem':=zero_mem I
    add_mem':=fun ha hb=>I.add_mem ha hb
    smul_mem':=fun s r hr=>by
     change op (s*r)∈I; rw [op_mul,mul_comm]; exact I.smul_mem (op s) hr }
 obtain ⟨d,hd⟩:=principal I₀; by_cases hd0: d=0
 · refine ⟨0,fun r hr => ?_⟩
   have hmem0: unop r∈I₀ := by change op _∈I; simpa using hr
   rw [hd,hd0] at hmem0; have: unop r=0 := by simpa [Ideal.mem_span_singleton] using hmem0
   have: (⟨r,hr⟩: I)=0:=sxt (unj this); rw [this,map_zero]; rfl
 · have hdI: op d∈I := by
    change d∈I₀; rw [hd]; exact iss rfl
   obtain ⟨y,hy⟩:=hdiv d (g ⟨op d,hdI⟩) hd0
   refine ⟨{ toFun := fun r => r • y
             map_add':=fun a b=>add_smul a b y
             map_smul':=fun a b=>mul_smul a b y }, fun r hr => ?_⟩
   have hmem: unop r∈I₀ := by simpa [I₀] using hr
   obtain ⟨t,ht⟩:=mss.1 (hd ▸ hmem)
   have hrop: r=op t•op d := by apply unj; simpa [mul_comm] using ht
   have hsub: (⟨r,hr⟩: I)=op t•⟨op d,hdI⟩:=sxt hrop
   have h1: g ⟨r,hr⟩=r•y:=(congrArg g hsub).trans ((g.map_smul (op t) ⟨op d,hdI⟩).trans
     (by rw [← hy,← mul_smul]; exact congrArg (· • y) hrop.symm))
   exact h1.symm
private lemma gb {R : Type u} [CommRing R] [IsDomain R]
 [IsPrincipalIdealRing R] {p : R} (hp : Irreducible p) :
 (∀ (r : R) (x : jz p), r ≠ 0 → ∃ y : jz p, op r • y = x) ∧
 (kaplanskySpectrum p (jz p) = ∅ ∧ hasInfHeightSocle p (jz p)) ∧
 (∀ q : R, Irreducible q → ¬ Associated p q →
  kaplanskySpectrum q (jz p) = ∅∧¬ hasInfHeightSocle q (jz p)) ∧
 (∀ (M: ModuleCat.{u} Rᵐᵒᵖ) (seq: ℕ → M),seq 0 = 0 → seq 1 ≠ 0 → (∀ n: ℕ,op p • seq (n + 1) = seq n)
   →
  ∃ f: jz p ⟶ M, Injective f∧∀ n: ℕ, f (fmk (jw p)
    ⟨⟨n⟩, qmk _ 1⟩)=seq n) := by
 let F:=jw p
 let mkP: ∀ (n: ℕ) (r: R), jz p:=fun n r=>fmk F ⟨⟨n⟩, qmk _ r⟩
 have hmk_eq0: ∀ (n: ℕ) (r: R), mkP n r=0↔p ^ n ∣ r:=fun n r => by
  constructor
  · intro h0; have h1: mkP n r=fmk F ⟨⟨n⟩, 0⟩:=h0.trans (fcz F ⟨n⟩)
    obtain ⟨⟨m⟩,u1,_,hu⟩:=(zz F _ _).1 h1; rw [map_zero] at hu; have hnm: n ≤ m:=u1.down.down
    have hd: p ^ m ∣ p ^ (m - n)*r:=mss.1 ((qez (I:=isp ({p ^ m} : Set R))).1 hu)
    have hpm: p ^ m=p ^ (m - n)*p ^ n := by rw [← pow_add,show m - n+n=m by omega]
    rw [hpm] at hd; exact (mul_dvd_mul_iff_left (pow_ne_zero (m - n) hp.ne_zero)).1 hd
  · intro hd; have hq: (qmk (isp ({p ^ n} : Set R)) r)=0:=qez.2 (mss.2 hd)
    change fmk F ⟨⟨n⟩,qmk _ r⟩=0; rw [hq]; exact Eq.symm <| fcz F ⟨n⟩
 have hmk_step: ∀ (n d: ℕ) (r: R), mkP (n+d) (p ^ d*r)=mkP n r:=fun n d r => by
  have h1: mkP (n+d) (p ^ (n+d - n)*r)=mkP n r :=
   fmm F (ULift.up (PLift.up (Nat.le_add_right n d))) (qmk (isp ({p ^ n} : Set R)) r)
  rwa [Nat.add_sub_cancel_left] at h1
 have hmk_smul: ∀ (s: R) (n: ℕ) (r: R), op s•mkP n r=mkP n (s*r) :=
  fun s n r=>fcs F (op s) _
 have hp_div: ∀ x: jz p, ∃ y: jz p, op p•y=x:=fun x => by
  obtain ⟨⟨n⟩, q, rfl⟩:=fms F x; obtain ⟨r,rfl⟩:=qms q; refine ⟨mkP (n+1) r,?_⟩
  rw [hmk_smul]; simpa using hmk_step n 1 r
 have hp_pow_div: ∀ (d: ℕ) (x: jz p),
  ∃ y: jz p, op (p ^ d)•y=x:=fun d=>by
  induction d with
  | zero=>exact fun x=>⟨x,by rw [pow_zero,op_one,one_smul]⟩
  | succ d ih =>
   intro x; obtain ⟨y1,rfl⟩:=ih x; obtain ⟨y2,rfl⟩:=hp_div y1
   exact ⟨y2,by rw [← mul_smul,← op_mul,← pow_succ']⟩
 have hdiv: ∀ (r: R) (x: jz p), r ≠ 0 →
  ∃ y: jz p, op r•y=x := by
  intro r x hr; obtain ⟨⟨n⟩, q, rfl⟩:=fms F x; obtain ⟨s,rfl⟩:=qms q
  have hfact: ∃ (d: ℕ) (u: R), ¬ p ∣ u∧r=p ^ d*u := by exact zr hp hr
  obtain ⟨d,u,hpu,rfl⟩:=hfact; have hcop: IsCoprime u (p ^ (n+d)):=((cin hp).2 hpu).symm.pow_right
  obtain ⟨a,b,hab⟩:=hcop; refine ⟨mkP (n+d) (a*s),?_⟩; rw [hmk_smul]
  have heq: (p ^ d*u)*(a*s)=p ^ d*((u*a)*s) := by ring
  rw [heq]
  have hmod: mkP (n+d) (p ^ d*((u*a)*s))=mkP (n+d) (p ^ d*s) := by
   rw [← sub_eq_zero]; have hsub: mkP (n+d) (p ^ d*(u*a*s)) - mkP (n+d) (p ^ d*s) =
    mkP (n+d) (p ^ d*((u*a - 1)*s)) := by
    change fmk F _ - fmk F _=_
    have h1: p ^ d*(u*a*s)=p ^ d*((u*a - 1)*s)+p ^ d*s := by ring
    refine sub_eq_of_eq_add (Eq.symm ?_); rw [fca F _ _ ⟨n+d⟩ (𝟙 _) (𝟙 _),
     F.map_id]; exact congrArg (fun q=>fmk F ⟨⟨n+d⟩,q⟩)
      (congrArg (qmk _) h1.symm)
   rw [hsub,hmk_eq0]; refine ⟨-b*p ^ d*s,?_⟩
   have hua: u*a - 1 = -b*p ^ (n+d) := by linear_combination hab
   rw [hua]; ring
  rw [hmod,hmk_step]
 have hspec_p: kaplanskySpectrum p (jz p) = ∅ :=
  Set.eq_empty_iff_forall_notMem.2 fun k ⟨_,x,_,_,hnk⟩=>hnk (hp_pow_div k x)
 have hD_p: hasInfHeightSocle p (jz p) :=
  ⟨mkP 1 1, fun h0=>hp.not_isUnit (isUnit_of_dvd_one (by simpa using (hmk_eq0 1 1).1 h0)),
   by rw [hmk_smul,mul_one]; exact (hmk_eq0 1 p).2 (by simp),
   fun n=>hp_pow_div n (mkP 1 1)⟩
 have hother: ∀ q: R, Irreducible q→¬ Associated p q →
  kaplanskySpectrum q (jz p) = ∅∧¬ hasInfHeightSocle q (jz p) := by
  intro q hq hna
  have hq_inj: ∀ x: jz p, op q•x=0→x=0:=fun x hx=>by
   obtain ⟨⟨n⟩, w, rfl⟩:=fms F x; obtain ⟨r,rfl⟩:=qms w; change op q•mkP n r=0 at hx
   rw [hmk_smul,hmk_eq0] at hx; have hnpq: ¬ (p ∣ q):=fun hd=>hna (associated_of_dvd hp hq hd)
   have hcop: IsCoprime (p ^ n) q:=((cin hp).2 hnpq).pow_left
   exact (hmk_eq0 n r).2 (hcop.dvd_of_dvd_mul_left hx)
  refine ⟨Set.eq_empty_iff_forall_notMem.2 fun k ⟨_,x,hqx,_,hnk⟩ =>
   hnk ⟨0,by rw [smul_zero,hq_inj x hqx]⟩,
   fun ⟨x,hx0,hqx,_⟩=>hx0 (hq_inj x hqx)⟩
 have hemb: ∀ (M: ModuleCat.{u} Rᵐᵒᵖ) (seq: ℕ→M),
  seq 0=0→seq 1 ≠ 0→(∀ n: ℕ, op p•seq (n+1)=seq n) →
  ∃ f: jz p ⟶ M, Injective f∧∀ n: ℕ, f (mkP n 1)=seq n := by
  intro M seq hs0 hs1 hstep
  have hpow_step: ∀ (n d: ℕ), op (p ^ d)•seq (n+d)=seq n:=fun n d=>by
   induction d with
   | zero=>simp
   | succ d ih =>
    rw [pow_succ,zn,show n+(d+1)=(n+d)+1 by omega,hstep,ih]
  have hkill: ∀ n: ℕ, op (p ^ n)•seq n=0:=fun n=>by simpa [hs0] using hpow_step 0 n
  let coc: Cocone F :=
   { pt := M
     ι := { app := fun n => zq (isp ({p ^ n.down} : Set R)) (seq n.down)
             fun r hr=>by
              obtain ⟨t,rfl⟩:=mss.1 hr; change op (p ^ n.down*t)•seq n.down=0
              rw [zn,smul_comm,hkill n.down,smul_zero]
            naturality:=fun a b g=>by
             have hab: a.down ≤ b.down:=g.down.down
             simp only [fco,Functor.const_obj_map]; ext q; obtain ⟨r,rfl⟩:=qms q
             change op (p ^ (b.down - a.down)*r)•seq b.down=op r•seq a.down
             rw [mul_comm,zn]; have:=hpow_step a.down (b.down - a.down)
             rw [show a.down+(b.down - a.down)=b.down by omega] at this
             rw [this] } }
  let f:=fcd.{u, u} F coc
  have hf_app: ∀ (n: ℕ) (r: R), f.hom (mkP n r)=op r•seq n:=fun n r =>
   congrArg (fun k: F.obj ⟨n⟩ ⟶ M=>k.hom (qmk _ r)) ((fci.{u,u} F).fac coc ⟨n⟩)
  refine ⟨f,?_,fun n=>(hf_app n 1).trans (by rw [MulOpposite.op_one,one_smul])⟩
  rw [injective_iff_map_eq_zero]; intro x hx; obtain ⟨⟨n⟩,q,rfl⟩:=fms F x; obtain ⟨r,rfl⟩:=qms q
  change mkP n r=0; rw [hmk_eq0]; by_cases hr0: r=0
  · simp [hr0]
  · obtain ⟨d,u,hpu,rfl⟩:=zr hp hr0; by_contra hnd
    have hdn: d < n := by
     by_contra hge; exact hnd (dvd_mul_of_dvd_left (pow_dvd_pow p (by omega)) u)
    have hfx: op (p ^ d*u)•seq n=0:=(hf_app n (p ^ d*u)).symm.trans hx
    have hcop: IsCoprime u (p ^ n):=((cin hp).2 hpu).symm.pow_right; obtain ⟨a,b,hab⟩:=hcop
    have hus: op u•seq (n - d)=0 := by
     have:=hpow_step (n - d) d; rw [show n - d+d=n by omega] at this
     rw [← this,← zn,mul_comm u (p ^ d)]; exact hfx
    have hs_nd: seq (n - d)=0 := by
     calc seq (n - d)=op (a*u+b*p ^ n)•seq (n - d) := by
            rw [hab,op_one,one_smul]
       _=0 := by
        rw [moa,add_smul,zn,hus,smul_zero,zero_add]
        have hkn: op (p ^ n)•seq (n - d)=0 := by
         have h1: p ^ n=p ^ d*p ^ (n - d) := by rw [← pow_add,show d+(n - d)=n by omega]
         rw [h1,zn,hkill (n - d),smul_zero]
        rw [zn,hkn,smul_zero]
    have hs1_0: seq 1=0 := by
     have:=hpow_step 1 (n - d - 1)
     rw [show 1+(n - d - 1)=n - d by omega,hs_nd,smul_zero] at this
     exact this.symm
    exact hs1 hs1_0
 exact ⟨hdiv, ⟨hspec_p,hD_p⟩, hother, hemb⟩
private lemma gc {R : Type u} [CommRing R] [IsDomain R]
 [IsPrincipalIdealRing R] {p : R} (hp : Irreducible p) (M : ModuleCat.{u} Rᵐᵒᵖ)
 {K : ℕ} (hK : ∀ k ∈ kaplanskySpectrum p M, k ≤ K) :
 let Hp : Submodule Rᵐᵒᵖ M :=
  { carrier := {x : M | (∃ s : ℕ, op (p ^ s) • x = 0) ∧
     ∀ n: ℕ, ∃ y: M, op (p ^ n)•y=x}
    zero_mem':=⟨⟨0,by rw [pow_zero,op_one,one_smul]⟩, fun _=>⟨0,smul_zero _⟩⟩
    add_mem' := by
     rintro x1 x₂ ⟨⟨s1,h₁⟩, hd₁⟩ ⟨⟨s2,h₂⟩, hd₂⟩; refine ⟨⟨max s1 s2,?_⟩, fun n => ?_⟩
     · have hk₁: op (p ^ max s1 s2)•x1=0 := by
        rw [show p ^ max s1 s2=p ^ (max s1 s2 - s1)*p ^ s1 by
         rw [← pow_add]; congr 1; omega,zn,h₁,smul_zero]
       have hk₂: op (p ^ max s1 s2)•x₂=0 := by
        rw [show p ^ max s1 s2=p ^ (max s1 s2 - s2)*p ^ s2 by
         rw [← pow_add]; congr 1; omega,zn,h₂,smul_zero]
       rw [smul_add,hk₁,hk₂,add_zero]
     · obtain ⟨y1,rfl⟩:=hd₁ n; obtain ⟨y2,rfl⟩:=hd₂ n; exact ⟨y1+y2,smul_add _ y1 y2⟩
    smul_mem' := by
     rintro r x ⟨⟨s,hs⟩,hd⟩; refine ⟨⟨s,by rw [smul_comm,hs,smul_zero]⟩,fun n => ?_⟩
     obtain ⟨y,rfl⟩:=hd n; exact ⟨r•y,smul_comm _ r y⟩ }
 (∀ (r: R) (x: Hp), r ≠ 0→∃ y: Hp, op r•y=x) ∧
 (∀ A9: Set (ModuleCat.{u} Rᵐᵒᵖ), jz p∈colimitClosure A9→mco Rᵐᵒᵖ Hp∈colimitClosure A9) := by
 intro Hp
 have hp_div: ∀ x: Hp, ∃ y: Hp, op p•y=x := by
  rintro ⟨x, ⟨s,hs⟩, hall⟩; obtain ⟨y₀,hy₀⟩:=hall (K+1); let z: M:=op (p ^ K)•y₀
  have hpz: op p•z=x:=(zn p (p ^ K) y₀).symm.trans (by rw [← pow_succ',hy₀])
  have hzs: op (p ^ (s+1))•z=0 := by rw [pow_succ,zn,hpz,hs]
  have hzall: ∀ m: ℕ, ∃ w: M, op (p ^ m)•w=z := by
   intro m; by_cases hm: m ≤ K
   · exact ⟨op (p ^ (K - m))•y₀, (zn (p ^ m) (p ^ (K - m)) y₀).symm.trans
       (by rw [← pow_add,show m+(K - m)=K by omega])⟩
   · obtain ⟨wm,hwm⟩:=hall (m+1)
     have hind: ∀ t: ℕ, t ≤ m - K→∃ w: M, op (p ^ (K+t))•w=z := by
      intro t
      induction t with
      | zero=>exact fun _=>⟨y₀,rfl⟩
      | succ t ih =>
       intro htm; obtain ⟨wt,hwt⟩:=ih (by omega); let u: M:=z - op (p ^ m)•wm
       have hpu: op p•u=0 := by
        change op p•(z - op (p ^ m)•wm)=0; rw [smul_sub,hpz,← zn,← pow_succ',hwm,sub_self]
       have hut: ∃ w₀: M, op (p ^ (K+t))•w₀=u:=⟨wt - op (p ^ (m - (K+t)))•wm, by
         rw [smul_sub,hwt,← zn (p ^ (K+t)) _ wm,← pow_add,
          show K+t+(m - (K+t))=m by omega]⟩
       have hu_next: ∃ w1: M, op (p ^ (K+t+1))•w1=u := by
        by_contra hnu; have:=hK _ ⟨by omega,u,hpu,by simpa using hut,hnu⟩; omega
       obtain ⟨w1,hw₁⟩:=hu_next; refine ⟨w1+op (p ^ (m - (K+t+1)))•wm,?_⟩
       rw [smul_add,show K+(t+1)=K+t+1 by omega,hw₁,
        ← zn (p ^ (K+t+1)) _ wm, ← pow_add,
        show K+t+1+(m - (K+t+1))=m by omega]
       dsimp [u]; abel
     simpa [show K+(m - K)=m by omega] using hind (m - K) le_rfl
  exact ⟨⟨z, ⟨s+1,hzs⟩, hzall⟩, sxt hpz⟩
 have hdiv: ∀ (r: R) (x: Hp), r ≠ 0→∃ y: Hp, op r•y=x := by
  intro r x hr; obtain ⟨d,u,hpu,rfl⟩:=zr hp hr
  have hpow: ∀ t: ℕ, ∀ v: Hp, ∃ y: Hp, op (p ^ t)•y=v:=fun t=>by
   induction t with
   | zero=>exact fun v=>⟨v,by rw [pow_zero,op_one,one_smul]⟩
   | succ t ih =>
    intro v; obtain ⟨y1,rfl⟩:=ih v; obtain ⟨y2,rfl⟩:=hp_div y1; exact ⟨y2,by rw [pow_succ,zn]⟩
  obtain ⟨s,hs⟩:=x.2.1; have hcop: IsCoprime u (p ^ s):=((cin hp).2 hpu).symm.pow_right
  obtain ⟨a,b,hab⟩:=hcop
  have hux: op u•(op a•x)=x := by
   apply sxt
   change op u•(op a•x.1)=x.1; have: a*u=1 - b*p ^ s := by rw [← hab]; ring
   rw [← zn u a x.1,mul_comm u a,this,MulOpposite.op_sub,sub_smul,
    op_one, one_smul, zn b (p ^ s) x.1, hs, smul_zero, sub_zero]
  obtain ⟨y,hy⟩:=hpow d (op a•x); exact ⟨y,by rw [mul_comm,zn,hy,hux]⟩
 refine ⟨hdiv,fun A9 hPr => ?_⟩
 let k_p:=R ⧸ isp ({p} : Set R)
 have: Ideal.IsMaximal (isp ({p} : Set R)):=PrincipalIdealRing.isMaximal_of_irreducible hp
 let pEnd: Hp →ₗ[Rᵐᵒᵖ] Hp :=
  { toFun := fun x => op p • x, map_add' := smul_add _
    map_smul':=fun r x=>smul_comm _ r x }
 let soc:=ker pEnd
 let kpSmul: k_p→soc→soc:=fun q a =>
  agl (isp ({p} : Set R)).toAddSubgroup (amk (fun r: R=>(⟨op r•a.1, by
    change op p•(op r•a.1)=0; rw [smul_comm,show op p•a.1=0 from a.2,smul_zero]⟩: soc))
    fun r1 r2=>sxt (by
     change op (r1+r2)•a.1=op r1•a.1+op r2•a.1; rw [moa,add_smul]))
   (fun r hr=>sxt (by
    obtain ⟨t,rfl⟩:=mss.1 hr; change op (p*t)•a.1=0
    rw [mul_comm,zn,show op p•a.1=0 from a.2,smul_zero])) q
 let: Module k_p soc :=
  { smul := kpSmul
    one_smul:=fun a=>sxt (one_smul Rᵐᵒᵖ a.1)
    mul_smul:=fun q1 q2 a=>sxt (by
     obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2; exact zn r1 r2 a.1)
    smul_zero:=fun q=>sxt (by
     obtain ⟨_,rfl⟩:=qms q; exact smul_zero _)
    smul_add:=fun q a b=>sxt (by
     obtain ⟨_,rfl⟩:=qms q; exact smul_add _ a.1 b.1)
    add_smul:=fun q1 q2 a=>sxt (by
     obtain ⟨r1,rfl⟩:=qms q1; obtain ⟨r2,rfl⟩:=qms q2
     change op (r1+r2)•a.1=op r1•a.1+op r2•a.1; rw [moa,add_smul])
    zero_smul:=fun a=>sxt (zero_smul Rᵐᵒᵖ a.1) }
 obtain ⟨J, ⟨B⟩⟩:=kr (by assumption: (isp ({p} : Set R)).IsMaximal) soc; have hpr:=gb hp
 let seqPos: J→ℕ→Hp:=fun j=>Nat.rec (B j).1 fun _ prev=>Classical.choose (hp_div prev)
 let seqJ: J→ℕ→Hp:=fun j n=>Nat.casesOn n 0 (seqPos j)
 have hseq_step: ∀ (j: J) (n: ℕ), op p•seqJ j (n+1)=seqJ j n:=fun j n => by
  cases n with
  | zero=>exact (B j).2
  | succ m=>exact Classical.choose_spec (hp_div (seqPos j m))
 have hfJ: ∀ j: J, ∃ f: jz p ⟶ mco Rᵐᵒᵖ Hp, Injective f∧∀ n: ℕ,
   f (fmk (jw p) ⟨⟨n⟩, qmk _ 1⟩)=seqJ j n:=fun j =>
  hpr.2.2.2 (mco Rᵐᵒᵖ Hp) (seqJ j) rfl (fun h0=>B.ne_zero j (sxt h0)) (hseq_step j)
 classical
 let F: J→ModuleCat.{u} Rᵐᵒᵖ := fun _=>jz p
 let Ph: (⨁ j: J, ↥(F j)) →ₗ[Rᵐᵒᵖ] Hp :=
  toModule Rᵐᵒᵖ J Hp fun j=>(Classical.choose (hfJ j)).hom
 have u3: Injective Ph := by
  classical
  rw [injective_iff_map_eq_zero]; intro z hz; by_contra hne
  have hp_ord: ∀ x: jz p, ∃ s: ℕ, op (p ^ s)•x=0:=fun x=>by
   obtain ⟨⟨n⟩, q, rfl⟩:=fms (jw p) x; obtain ⟨r,rfl⟩:=qms q
   refine ⟨n,(fcs (jw p) (op (p ^ n)) _).trans ?_⟩
   have hq: qmk (isp ({p ^ n} : Set R)) (p ^ n*r)=0:=qez.2 (mss.2 ⟨r,rfl⟩)
   exact (congrArg (fun t=>fmk (jw p) ⟨⟨n⟩, t⟩)
    hq).trans (fcz (jw p) ⟨n⟩).symm
  have hz_ord: ∃ s: ℕ, op (p ^ (s+1))•z=0 := by
   let S:=z.support; have hord_j: ∀ j: J, ∃ s: ℕ, op (p ^ s)•z j=0:=fun j=>hp_ord (z j)
   let N:=S.sup fun j=>Classical.choose (hord_j j)
   refine ⟨N,?_⟩; ext j
   by_cases hj: j∈S
   · have hle: Classical.choose (hord_j j) ≤ N+1 :=
      Nat.le_succ_of_le (Finset.le_sup (f:=fun j=>Classical.choose (hord_j j)) hj)
     have h1: p ^ (N+1)=p ^ (N+1 - Classical.choose (hord_j j)) *
      p ^ Classical.choose (hord_j j) := by rw [← pow_add]; congr 1; omega
     change op (p ^ (N+1))•z j=0; rw [h1,zn,Classical.choose_spec (hord_j j),smul_zero]
   · change op (p ^ (N+1))•z j=0; rw [nms.1 hj,smul_zero]
  let m:=Nat.find hz_ord; have hm0: op (p ^ (m+1))•z=0:=find_spec hz_ord
  have hm_ne: op (p ^ m)•z ≠ 0 := by
   cases hm: m with
   | zero=>simpa using hne
   | succ m0=>exact find_min hz_ord (by omega: m0 < m)
  set w:=op (p ^ m)•z
  have hpw: ∀ j: J, op p•w j=0:=fun j=>by
   have:=congrArg (fun g: ⨁ i: J, ↥(F i)=>g j) hm0
   change op (p ^ (m+1))•z j=0 at this; rwa [pow_succ',zn] at this
  have hsoc_rep: ∀ x: jz p, op p•x=0→∃ c: R, x=op c •
    fmk (jw p) ⟨⟨1⟩, qmk _ 1⟩ := by
   intro x hpx; obtain ⟨⟨n⟩, q, rfl⟩:=fms (jw p) x; obtain ⟨r,rfl⟩:=qms q
   cases n with
   | zero =>
    have h0: qmk (isp ({p ^ 0}: Set R)) r=0:=qez.2 (mss.2 ⟨r,by rw [pow_zero,one_mul]⟩)
    refine ⟨0, (congrArg (fun t=>fmk (jw p) ⟨⟨0⟩, t⟩) h0).trans ((fcz
     (jw p) ⟨0⟩).symm.trans (by rw [MulOpposite.op_zero,zero_smul]))⟩
   | succ n0 =>
    have h1: fmk (jw p) ⟨⟨n0+1⟩, qmk _ (p*r)⟩ =
     fmk (jw p) ⟨⟨n0+1⟩, 0⟩ :=
     hpx.trans (fcz _ _)
    obtain ⟨⟨t⟩,u1,_,hu⟩:=(zz _ _ _).1 h1; rw [map_zero] at hu; have hle: n0+1 ≤ t:=u1.down.down
    have hd: p ^ t ∣ p ^ (t - (n0+1))*(p*r):=mss.1 (qez.1 hu); have hpr_dvd: p ^ (n0+1) ∣ p*r :=
     (mul_dvd_mul_iff_left (pow_ne_zero (t - (n0+1)) hp.ne_zero)).1
      (by rwa [show p ^ t=p ^ (t - (n0+1))*p ^ (n0+1) by
       rw [← pow_add]; congr 1; omega] at hd)
    have hr_dvd: p ^ n0 ∣ r:=(mul_dvd_mul_iff_left hp.ne_zero).1 (by rwa [pow_succ'] at hpr_dvd)
    obtain ⟨c,rfl⟩:=hr_dvd; refine ⟨c,?_⟩
    rw [fcs,← fmm (jw p) (ULift.up (PLift.up (by omega: 1 ≤ n0+1)))]
    exact congrArg (fun t=>fmk (jw p)
     ⟨⟨n0+1⟩, qmk (isp ({p ^ (n0+1)} : Set R)) t⟩)
     (by change p ^ n0*c=p ^ (n0+1 - 1)*(c*1)
         rw [show n0+1 - 1=n0 by omega,mul_one])
  let cJ: J→R:=fun j=>Classical.choose (hsoc_rep (w j) (hpw j))
  have hcJ: ∀ j: J, w j=op (cJ j)•fmk (jw p) ⟨⟨1⟩, qmk _ 1⟩ :=
   fun j=>Classical.choose_spec (hsoc_rep (w j) (hpw j))
  have hΦw: Ph w=0 := by simp [w,map_smul,hz]
  have hlin: ∑ j∈w.support, (qmk _ (cJ j): k_p)•B j=0 := by
   apply sxt
   have hdw:=zm Rᵐᵒᵖ w; rw [hdw,map_sum] at hΦw
   change soc.subtype (∑ j∈w.support, (qmk _ (cJ j): k_p)•B j)=0
   rw [map_sum]; refine Eq.trans ?_ hΦw; refine fsc rfl fun j _ => ?_
   have hL: soc.subtype ((qmk _ (cJ j): k_p)•B j)=op (cJ j)•(B j).1:=rfl
   have hR: Ph (lof Rᵐᵒᵖ J (fun i=>↥(F i)) j (w j))=op (cJ j)•(B j).1 :=
    ((zh (S:=Rᵐᵒᵖ) (β:=fun i=>↥(F i)) (fun i=>(Classical.choose (hfJ i)).hom) j (w j)).trans
     (congrArg (Classical.choose (hfJ j)).hom (hcJ j))).trans
     (((Classical.choose (hfJ j)).hom.map_smul _ _).trans (congrArg (op (cJ j) • ·)
       ((Classical.choose_spec (hfJ j)).2 1)))
   exact hL.trans hR.symm
  have hall0:=(linearIndependent_iff'.1 B.linearIndependent) w.support _ hlin; apply hm_ne
  ext j
  by_cases hj: j∈w.support
  · obtain ⟨t,ht⟩:=mss.1 (qez.1 (hall0 j hj)); have hcj: cJ j=p*t:=ht
    rw [hcJ j,hcj,mul_comm,zn]; have h0: op p•fmk (jw p)
     ⟨⟨1⟩, qmk (isp ({p ^ 1} : Set R)) 1⟩=0 :=
     (fcs (jw p) (op p) _).trans ((congrArg (fun t=>fmk (jw p)
       ⟨⟨1⟩, t⟩) (qez.2
        (by change p*1∈_; rw [mul_one,pow_one]; exact iss rfl))).trans
       (fcz (jw p) ⟨1⟩).symm)
    rw [h0,smul_zero]; rfl
  · exact nms.1 hj
 have hΦ_surj: Surjective Ph := by
  let Im:=range Ph
  have hIm_div: ∀ (r: R) (y: Im), r ≠ 0→∃ y': Im, op r•y'=y := by
   rintro r ⟨_, ⟨z,rfl⟩⟩ hr
   classical
   have hj: ∀ j: J, ∃ u: F j, op r•u=z j:=fun j=>hpr.1 r (z j) hr
   let z': ⨁ j: J, ↥(F j):=∑ j∈z.support,
    lof Rᵐᵒᵖ J (fun i=>↥(F i)) j (Classical.choose (hj j))
   have hz': op r•z'=z := by
    ext j; simp only [z',smul_sum,DirectSum.sum_apply]; by_cases hjm: j∈z.support
    · rw [fss j
       (fun b _ hb=>by rw [dsm,zk hb,smul_zero])
       (fun h=>(h hjm).elim), dsm, zl,
       Classical.choose_spec (hj j)]
    · rw [fsz fun b hb=>by
       rw [dsm,zk (fun h=>hjm (by rw [← h]; exact hb)),
        smul_zero]]
      exact (nms.1 hjm).symm
   exact ⟨⟨Ph z',⟨z',rfl⟩⟩,sxt (by change op r•Ph z'=Ph z; rw [← map_smul,hz'])⟩
  let: MIj Rᵐᵒᵖ (mco Rᵐᵒᵖ Im):=ga (mco Rᵐᵒᵖ Im) hIm_div
  obtain ⟨ret,hret⟩:=mdu Im.subtype Im.injective_subtype (LinearMap.id: Im →ₗ[Rᵐᵒᵖ] Im); intro x
  let c: Hp:=x - (ret x).1
  suffices hc0: c=0 by exact ⟨Classical.choose (ret x).2,
   (Classical.choose_spec (ret x).2).trans (sub_eq_zero.1 hc0).symm⟩
  have hret_c: ret c=0:=(map_sub ret x (Im.subtype (ret x))).trans (sub_eq_zero.2 (hret (ret
    x)).symm)
  have hsoc_Im: ∀ a: soc, a.1∈Im:=fun a=>by
   have ha: a.1=∑ j∈(B.repr a).support, ((B.repr a) j•B j).1 := by
    have h1:=congrArg soc.subtype (B.linearCombination_repr a)
    rw [Finsupp.linearCombination_apply,Finsupp.sum,map_sum] at h1
    exact h1.symm
   rw [ha]; refine Submodule.sum_mem Im fun j _ => ?_
   obtain ⟨r,hr⟩:=qms ((B.repr a) j); rw [← hr]
   refine ⟨lof Rᵐᵒᵖ J (fun i=>↥(F i)) j (op r•fmk (jw p)
     ⟨⟨1⟩, qmk _ 1⟩), ?_⟩
   exact (zh (S:=Rᵐᵒᵖ) (β:=fun i=>↥(F i)) (fun i=>(Classical.choose (hfJ i)).hom) j _).trans
    (((Classical.choose (hfJ j)).hom.map_smul _ _).trans (congrArg (op r • ·)
      ((Classical.choose_spec (hfJ j)).2 1)))
  by_contra hcne; obtain ⟨s,hs⟩:=c.2.1; have hex: ∃ t: ℕ, op (p ^ (t+1))•c=0 :=
   ⟨s,sxt (by change op (p ^ (s+1))•c.1=0; rw [pow_succ',zn,hs,smul_zero])⟩
  classical
  let t:=Nat.find hex; have ht0: op (p ^ (t+1))•c=0:=find_spec hex
  have ht_ne: op (p ^ t)•c ≠ 0 := by
   cases htc: t with
   | zero=>simpa using hcne
   | succ t₀=>exact find_min hex (by omega: t₀ < t)
  have hpt: op p•(op (p ^ t)•c)=0 := by rwa [← zn,← pow_succ']
  have hmem: op (p ^ t)•c∈Im:=hsoc_Im ⟨_,hpt⟩; have heq:=hret ⟨_,hmem⟩
  change ret (op (p ^ t)•c)=⟨op (p ^ t)•c,hmem⟩ at heq
  rw [map_smul,hret_c,smul_zero] at heq; exact ht_ne (congrArg sbv heq.symm)
 have hcl:=(hsp (R:=R)).2.2 A9
 exact hcl.2.1.1 (zs hcl.2.1 F fun _=>hPr) ⟨(obij Ph ⟨u3,hΦ_surj⟩).toModuleIso⟩

private abbrev gd {R : Type u} [CommRing R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Type u :=
 gd0 R fun p k => Irreducible p ∧ k ∈ classKaplanskySpectrum p A9

private def gf {R : Type u} [CommRing R] {A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)} :
 gd A9 → ModuleCat.{u} Rᵐᵒᵖ
 | .free b => mco Rᵐᵒᵖ (Fin b → Rᵐᵒᵖ)
 | .tor p k _ => crm (R := R) (R ⧸ isp ({p ^ k} : Set R))
 | .prod P Q => mco Rᵐᵒᵖ (↥(gf P) × ↥(gf Q))
private def gg {R : Type u} [CommRing R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ))
 (N : ModuleCat.{u} Rᵐᵒᵖ) : Type u := Σ obj : gd A9, gf obj ⟶ N
private def gh {R : Type u} [CommRing R] {A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)}
 {N : ModuleCat.{u} Rᵐᵒᵖ} (X Y : gg A9 N) : Type u := {f : gf X.1 ⟶ gf Y.1 // f ≫ Y.2 = X.2}
private instance gj {R : Type u} [CommRing R] (A9 : Set (ModuleCat.{u} Rᵐᵒᵖ))
 (N : ModuleCat.{u} Rᵐᵒᵖ) : SmallCategory (gg A9 N) where
 Hom:=gh
 id X:=⟨𝟙 _,cic X.2⟩
 comp f g:=⟨f.1≫g.1,by rw [cas,g.2,f.2]⟩
 id_comp f:=sxt (cic f.1)
 comp_id f:=sxt (cci f.1)
 assoc f g h:=sxt (cas f.1 g.1 h.1)
private def gk {R : Type u} [CommRing R] {A9 : Set (ModuleCat.{u} Rᵐᵒᵖ)}
 (P1 P2 : gd A9) : Σ' P: gd A9,
  (gf P1 ⟶ gf P) ×
  (gf P2 ⟶ gf P) ×
  (∀ {N : ModuleCat.{u} Rᵐᵒᵖ}, (gf P1 ⟶ N) → (gf P2 ⟶ N) → (gf P ⟶ N)) :=
 let:=(gf P1).isModule; let:=(gf P2).isModule
 ⟨.prod P1 P2, moh (X:=gf P1) (Y:=gf (.prod P1 P2)) (lin Rᵐᵒᵖ ↥(gf P1) ↥(gf P2)),
  moh (X:=gf P2) (Y:=gf (.prod P1 P2)) (lir Rᵐᵒᵖ ↥(gf P1) ↥(gf P2)),
  fun f1 f2=>moh (X:=gf (.prod P1 P2)) (f1.hom.coprod f2.hom)⟩

private def pc0 {R : Type u} [CommRing R] (V : ModuleCat.{u} Rᵐᵒᵖ) : Bx (Module R V) := ⟨
 { smul:=fun r x=>op r•x, one_smul:=one_smul Rᵐᵒᵖ, mul_smul:=zn,
   smul_zero:=fun r=>smul_zero (op r), smul_add:=fun r=>smul_add (op r),
   add_smul:=fun r s x => by change op (r+s)•x=op r•x+op s•x; rw [moa,add_smul]
   zero_smul:=zero_smul Rᵐᵒᵖ }⟩
private lemma pc1 {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
 (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : ∀ (p : R), Irreducible p → classInfHeightSocle p 𝒜 →
  jz p∈colimitClosure 𝒜 := by
 have hcl:=(hsp (R:=R)).2.2 𝒜
 have hcyc_mem: ∀ (p: R), Irreducible p→∀ k∈classKaplanskySpectrum p 𝒜,
  crm (R ⧸ isp ({p ^ k}: Set R))∈colimitClosure 𝒜 := fun p hp k hk =>
  let ⟨M,hM,hkM⟩:=mi2.1 hk; let ⟨i,r,hir⟩:=jv hp hkM; hcl.2.1.2.2.2.1 i r hir (hcl.1 hM)
 intro p hp hD
 classical
 by_cases hinf: (classKaplanskySpectrum p 𝒜).Infinite
 · let nextK: ℕ → {k: ℕ // k∈classKaplanskySpectrum p 𝒜} :=
    Nat.rec ⟨Classical.choose hinf.nonempty,Classical.choose_spec hinf.nonempty⟩ fun _ prev =>
      have hrem: (classKaplanskySpectrum p 𝒜 \ Set.Iic prev.1).Infinite :=
       hinf.sdiff (Set.finite_Iic prev.1)
      ⟨Classical.choose hrem.nonempty,(Classical.choose_spec hrem.nonempty).1⟩
   have hinc: ∀ n: ℕ, (nextK n).1<(nextK (n+1)).1:=fun n=>by
    have hrem: (classKaplanskySpectrum p 𝒜 \ Set.Iic (nextK n).1).Infinite :=
     hinf.sdiff (Set.finite_Iic (nextK n).1)
    exact Nat.lt_of_not_ge (Classical.choose_spec hrem.nonempty).2
   have hmono: ∀ {a b: ℕ}, a ≤ b→(nextK a).1 ≤ (nextK b).1:=fun h => by
    induction h with
    | refl=>exact le_rfl
    | @step m _ ih=>exact le_trans ih (le_of_lt (hinc m))
   have hge: ∀ n: ℕ, n≤(nextK n).1:=fun n=>by
    induction n with | zero=>exact Nat.zero_le _ | succ n ih=>have:=hinc n; omega
   let G: ULift.{u} ℕ ⥤ ModuleCat.{u} Rᵐᵒᵖ :=
    { obj := fun n => (jw p).obj ⟨(nextK n.down).1⟩
      map:=fun {a b} f=>(jw p).map (ULift.up (PLift.up (hmono f.down.down)))
      map_id:=fun n=>(jw p).map_id ⟨(nextK n.down).1⟩
      map_comp:=fun f g=>(jw p).map_comp _ _ }
   let coc: Cocone G :=
    { pt := jz p
      ι := { app := fun n =>
              fcm.{u, u} (jw p) ⟨(nextK n.down).1⟩
             naturality:=fun _ _ f =>
              (fcc.{u, u} (jw p)).w (ULift.up (PLift.up (hmono f.down.down))) } }
   let desc:=fcd.{u, u} G coc
   have hbij: Bijective desc := by
    refine ⟨?_,?_⟩
    · rw [injective_iff_map_eq_zero]; intro x hx; obtain ⟨⟨n⟩,q,rfl⟩:=fms G x
      obtain ⟨r,rfl⟩:=qms q
      have h1a: fmk (jw p) ⟨⟨(nextK n).1⟩, qmk _ r⟩=0 :=
       (dcf (congrArg mhh (fid.{u,u} G coc ⟨n⟩)) (qmk _ r)).symm.trans hx
      have h1: fmk (jw p) ⟨⟨(nextK n).1⟩, qmk _ r⟩ =
       fmk (jw p) ⟨⟨(nextK n).1⟩, 0⟩ :=
       h1a.trans (fcz (jw p) ⟨(nextK n).1⟩)
      obtain ⟨⟨t⟩,u1,_,hu⟩:=(zz _ _ _).1 h1; rw [map_zero] at hu
      have hle: (nextK n).1≤t:=u1.down.down; have hd: p ^ t∣p ^ (t - (nextK n).1)*r:=mss.1
       ((qez (I:=isp ({p ^ t}: Set R))).1 hu)
      have hr: p ^ (nextK n).1∣r :=
       (mul_dvd_mul_iff_left (pow_ne_zero (t - (nextK n).1) hp.ne_zero)).1
        (by rwa [show p ^ t=p ^ (t - (nextK n).1)*p ^ (nextK n).1 by
         rw [← pow_add]; congr 1; omega] at hd)
      have hq0: qmk (isp ({p ^ (nextK n).1}: Set R)) r=0:=qez.2 (mss.2 hr)
      change fmk G ⟨⟨n⟩, qmk _ r⟩=0
      rw [hq0]; exact Eq.symm <| fcz G ⟨n⟩
    · intro y; obtain ⟨⟨m⟩, q, rfl⟩:=fms (jw p) y; refine ⟨fmk G
       ⟨⟨m⟩, (jw p).map (ULift.up (PLift.up (hge m))) q⟩, ?_⟩
      have hda: desc (fmk G
       ⟨⟨m⟩, (jw p).map (ULift.up (PLift.up (hge m))) q⟩) =
       fmk (jw p)
        ⟨⟨(nextK m).1⟩, (jw p).map (ULift.up (PLift.up (hge m))) q⟩ :=
       dcf (congrArg mhh (fid.{u,u} G coc ⟨m⟩)) _
      exact hda.trans (fmm (jw p)
       (ULift.up (PLift.up (hge m)): (⟨m⟩: ULift.{u} ℕ) ⟶ ⟨(nextK m).1⟩) q)
   exact hcl.2.1.1 (hcl.2.1.2.2.1 (ULift.{u} ℕ) G
    (fun n=>hcyc_mem p hp (nextK n.down).1 (nextK n.down).2)
    (fcc.{u,u} G)
    ⟨fci.{u,u} G⟩)
    ⟨(obij desc.hom hbij).toModuleIso⟩
 · have hfin: (classKaplanskySpectrum p 𝒜).Finite:=Set.not_infinite.1 hinf
   obtain ⟨M,hM,x,hx0,hpx,hall⟩:=hD.resolve_right hinf; let K:=hfin.toFinset.sup id
   have hKM: ∀ k∈kaplanskySpectrum p M, k≤K:=fun k hk =>
    Finset.le_sup (f:=id) (hfin.mem_toFinset.2 (mbu hM hk))
   have hHp:=(gc hp M hKM).1
   let x₀:=(⟨x, ⟨1,by simpa using hpx⟩, hall⟩ : {w: M // (∃ s: ℕ, op (p ^ s)•w=0) ∧
     ∀ n: ℕ, ∃ y: M, op (p ^ n)•y=w})
   let seqH: ℕ→_:=Nat.rec x₀ fun _ v=>Classical.choose (hHp p v hp.ne_zero)
   let seq': ℕ→M:=fun n=>match n with | 0=>0 | m+1=>(seqH m).1
   have hstep: ∀ n: ℕ, op p•seq' (n+1)=seq' n:=fun n=>by
    cases n with
    | zero=>exact hpx
    | succ m =>
     exact congrArg sbv (Classical.choose_spec (hHp p (seqH m) hp.ne_zero))
   have hpr:=gb hp; obtain ⟨emb,hemb_inj,_⟩:=hpr.2.2.2 M seq' rfl hx0 hstep
   let: MIj Rᵐᵒᵖ (jz p):=ga (jz p) hpr.1
   obtain ⟨ret,hret⟩:=mdu emb.hom hemb_inj LinearMap.id
   exact hcl.2.1.2.2.2.1 emb (moh ret) (mhe (lxt hret)) (hcl.1 hM)
private lemma pc2 {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
 (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : ∀ (N0 : ModuleCat.{u} Rᵐᵒᵖ), (∀ p : R, Irreducible p →
  kaplanskySpectrum p N0⊆classKaplanskySpectrum p 𝒜 ∧
   (hasInfHeightSocle p N0 → (classKaplanskySpectrum p 𝒜).Infinite)) →
  ∀ (p: R) (_: Irreducible p) (r: ℕ) (x: N0), op (p ^ r) • x=0 →
   ∃ (P: gd 𝒜) (f: gf P ⟶ N0) (v: gf P), op (p ^ r) • v=0∧f v=x := by
 intro N0 hN₀ p hp r
 induction r with
 | zero =>
  intro x hx; rw [pow_zero,op_one,one_smul] at hx; subst hx
  exact ⟨.free 0,0,0,smul_zero _,map_zero _⟩
 | succ r ih =>
  intro x hx; let z: N0:=op (p ^ r)•x; by_cases hz0: z=0
  · obtain ⟨P,f,v,hv,hfv⟩:=ih x hz0; exact ⟨P,f,v,by rw [pow_succ',zn,hv,smul_zero],hfv⟩
  · have hpz: op p•z=0 := by
     change op p•(op (p ^ r)•x)=0; rwa [← zn,← pow_succ']
    have hex_k: ∃ k∈classKaplanskySpectrum p 𝒜, r+1≤k ∧
     ∃ y: N0, op (p ^ (k - 1))•y=z := by
     by_cases hall: ∀ n: ℕ, ∃ y: N0, op (p ^ n)•y=z
     · have hinf:=(hN₀ p hp).2 ⟨z,hz0,hpz,hall⟩
       obtain ⟨k,hkS,hkgt⟩:=(hinf.sdiff (Set.finite_Iic r)).nonempty
       exact ⟨k,hkS,by have: ¬ k≤r:=hkgt; omega,hall (k - 1)⟩
     · have hexh: ∃ n: ℕ, ¬ ∃ y: N0, op (p ^ n)•y=z:=not_forall.1 hall
       classical
       let h:=Nat.find hexh; have hh_not: ¬ ∃ y: N0, op (p ^ h)•y=z:=find_spec hexh
       have hhr: r+1≤h := by
        by_contra hlt
        exact hh_not ⟨op (p ^ (r - h))•x,by rw [← zn,← pow_add,show h+(r - h)=r by omega]⟩
       have hh_prev: ∃ y: N0, op (p ^ (h - 1))•y=z :=
        Classical.not_not.1 (find_min hexh (by omega: h - 1<h))
       have hh_mem: h∈classKaplanskySpectrum p 𝒜 :=
        (hN₀ p hp).1 ⟨by omega,z,hpz,hh_prev,hh_not⟩
       exact ⟨h,hh_mem,hhr,hh_prev⟩
    obtain ⟨k,hkS,hrk,y,hy⟩:=hex_k
    have hpky: op (p ^ k)•y=0 := by
     rw [show p ^ k=p*p ^ (k - 1) by rw [← pow_succ']; congr 1; omega,zn,hy,hpz]
    let x': N0:=x - op (p ^ (k - (r+1)))•y
    have hx'r: op (p ^ r)•x'=0 := by
     change op (p ^ r)•(x - op (p ^ (k - (r+1)))•y)=0
     rw [smul_sub,← zn,← pow_add,show r+(k - (r+1))=k - 1 by omega,hy,sub_self]
    obtain ⟨P2,f2,v2,hv₂,hfv₂⟩:=ih x' hx'r; let P1: gd 𝒜 := .tor p k ⟨hp,hkS⟩
    let f1: gf P1 ⟶ N0:=zq (isp ({p ^ k}: Set R)) y fun c hc => by
      obtain ⟨t,rfl⟩:=mss.1 hc; rw [zn,smul_comm,hpky,smul_zero]
    let v1: gf P1:=qmk (isp ({p ^ k}: Set R)) (p ^ (k - (r+1)))
    have hv₁: op (p ^ (r+1))•v1=0:=qez.2 (by
      change p ^ (r+1)*p ^ (k - (r+1))∈isp ({p ^ k}: Set R)
      rw [← pow_add,show r+1+(k - (r+1))=k by omega]
      exact iss rfl)
    have hv₂': op (p ^ (r+1))•v2=0 := by rw [pow_succ',zn,hv₂,smul_zero]
    let S:=gk P1 P2; let fS: gf S.1 ⟶ N0:=S.2.2.2 f1 f2; let vS: gf S.1:=S.2.1 v1+S.2.2.1 v2
    refine ⟨S.1,fS,vS,by rw [smul_add,← map_smul,← map_smul,hv₁,hv₂',map_zero,
     map_zero, add_zero], ?_⟩
    have hf1: fS (S.2.1 v1)=op (p ^ (k - (r+1)))•y := by
     change f1 v1+f2 0=_; rw [map_zero,add_zero]; rfl
    have hf2: fS (S.2.2.1 v2)=x' := by
     change f1 0+f2 v2=_; rw [map_zero,zero_add]; exact hfv₂
    rw [map_add,hf1,hf2]; dsimp [x']; abel
private lemma pc3a {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
 (A : Set (ModuleCat.{u} Rᵐᵒᵖ)) (N0 : ModuleCat.{u} Rᵐᵒᵖ)
 (hN₀ : ∀ p : R, Irreducible p → kaplanskySpectrum p N0 ⊆ classKaplanskySpectrum p A ∧
  (hasInfHeightSocle p N0 → (classKaplanskySpectrum p A).Infinite))
 (V : ModuleCat.{u} Rᵐᵒᵖ) [hfin : Finite Rᵐᵒᵖ V] (u : V ⟶ N0) :
 ∃ (P : gd A) (v : V ⟶ gf P) (f : gf P ⟶ N0), v ≫ f = u := by
  have hcyc_fac:=pc2 A; let mRV: Module R V:=(pc0 V).v
  have: Finite R V := by
   obtain ⟨S,hS⟩:=hfin.fg_top; refine ⟨⟨S,?_⟩⟩; rw [eq_top_iff]; intro x _
   have hx: x∈ssp Rᵐᵒᵖ (S: Set V):=hS ▸ mem_top
   exact Submodule.span_induction (fun y hy=>subset_span hy) (zero_mem _) (fun _ _ _ _=>sam _)
    (fun r y _ hy=>sml _ (unop r) hy) hx
  obtain ⟨b, (ι: Type u), hio, pv, hpv, ev, ⟨eqv⟩⟩ :=
   Module.equiv_free_prod_directSum (R:=R) (M:=V)
  let:=hio; classical
  let eι:=Fintype.equivFin ι; let Pf: gd A := .free b; let ff: gf Pf ⟶ N0:=moh (X:=gf Pf)
   { toFun := fun q => ∑ i : Fin b, (q i) • u (eqv.symm (fsg i 1, 0))
     map_add':=fun q1 q2=>by
      change (∑ i: Fin b,(q1 i+q2 i)•_)=_; simp only [add_smul,sum_add_distrib]
     map_smul':=fun r q=>by
      change (∑ i: Fin b,(r*q i)•_)=r•∑ i: Fin b,q i•_; simp only [smul_sum,mul_smul] }
  let vf: (Fin b →₀ R)→gf Pf:=fun g i=>op (g i)
  have htor_fac: ∀ (m: ℕ) (p': Fin m→R) (hp': ∀ i, Irreducible (p' i))
   (e': Fin m→ℕ) (x': Fin m→N0)
   (hx': ∀ i, op (p' i ^ e' i)•x' i=0),
   ∃ (Pt: gd A) (ft: gf Pt ⟶ N0) (vt: Fin m→gf Pt),
    (∀ i, op (p' i ^ e' i)•vt i=0∧ft (vt i)=x' i) := by
   intro m; induction m with
   | zero=>exact fun _ _ _ _ _=>⟨.free 0,0,fe0,fun i=>fe0 i⟩
   | succ m ih =>
    intro p' hp' e' x' hx'; obtain ⟨P1,f1,v1,h₁⟩:=ih (fun i=>p' i.castSucc) (fun i=>hp' i.castSucc)
     (fun i=>e' i.castSucc) (fun i=>x' i.castSucc) (fun i=>hx' i.castSucc)
    obtain ⟨P2,f2,v2,hv₂,hfv₂⟩ :=
     hcyc_fac N0 hN₀ (p' (Fin.last m)) (hp' (Fin.last m)) (e' (Fin.last m))
      (x' (Fin.last m)) (hx' (Fin.last m))
    let S:=gk P1 P2; let fS:=S.2.2.2 f1 f2
    refine ⟨S.1, fS, Fin.lastCases (S.2.2.1 v2) (fun i=>S.2.1 (v1 i)),
     Fin.lastCases ?_ fun i => ?_⟩
    · simp only [Fin.lastCases_last]; exact ⟨by rw [← map_smul,hv₂,map_zero],
       by change f1 0+f2 v2=_; rw [map_zero,zero_add,hfv₂]⟩
    · simp only [Fin.lastCases_castSucc]; exact ⟨by rw [← map_smul,(h₁ i).1,map_zero],
       by change f1 (v1 i)+f2 0=_; rw [map_zero,add_zero,(h₁ i).2]⟩
  obtain ⟨Pt,ft,vt,hvt⟩:=htor_fac (ftc ι) (fun k=>pv (eι.symm k))
   (fun k=>hpv (eι.symm k)) (fun k=>ev (eι.symm k))
   (fun k=>u (eqv.symm (0, lof R ι (fun j=>R ⧸ isp ({pv j ^ ev j}: Set R)) (eι.symm k)
    (qmk _ 1))))
   (fun k=>by
    let rk:=pv (eι.symm k) ^ ev (eι.symm k)
    let lk:=lof R ι (fun j=>R ⧸ isp ({pv j ^ ev j}: Set R)) (eι.symm k)
    have h0: rk•(qmk (isp ({rk}: Set R)) 1)=0:=qez.2
      (by change rk*1∈_; rw [mul_one]; exact iss rfl)
    have h1: eqv.symm (rk•((0: Fin b →₀ R), lk (qmk _ 1)))=0 := by
     rw [Prod.smul_mk,smul_zero,← lk.map_smul,h0,map_zero]; exact map_zero eqv.symm
    have h2: op rk•eqv.symm (0, lk (qmk _ 1))=eqv.symm (rk•(0, lk (qmk _ 1))) :=
     (eqv.symm.map_smul rk _).symm
    rw [← map_smul,h2,h1,map_zero])
  let Stot:=gk Pf Pt; let ftot:=Stot.2.2.2 ff ft; let liftK: ∀ k: Fin (ftc ι),
   (R ⧸ isp ({pv (eι.symm k) ^ ev (eι.symm k)}: Set R)) →+ gf Pt :=
   fun k=>agl _ (amk (fun r: R=>op r•vt k)
     (fun r1 r2=>by rw [moa,add_smul]))
    (fun r hr=>by
     obtain ⟨t,rfl⟩:=mss.1 hr; change op (_*t)•vt k=0; rw [zn,smul_comm,(hvt k).1,smul_zero])
  let vtot: V ⟶ gf Stot.1:=moh
   { toFun := fun x =>
      Stot.2.1 (vf (eqv x).1) +
       Stot.2.2.1 (∑ k: Fin (ftc ι), liftK k ((eqv x).2 (eι.symm k)))
     map_add':=fun x1 x₂ => by
      have hvf: vf (eqv (x1+x₂)).1=vf (eqv x1).1+vf (eqv x₂).1:=funext fun i=>by
       change op ((eqv (x1+x₂)).1 i)=op ((eqv x1).1 i)+op ((eqv x₂).1 i)
       rw [map_add,fst_add,Finsupp.coe_add,Pi.add_apply,moa]
      rw [hvf,map_add,map_add]
      simp only [Prod.snd_add,DirectSum.add_apply,map_add,sum_add_distrib,map_add]; abel
     map_smul':=fun r x=>by
      have hsm: eqv (r•x)=unop r•eqv x:=map_smul eqv (unop r) x
      have hvf: vf (eqv (r•x)).1=r•vf (eqv x).1 := by
       funext i; rw [hsm]; change op (unop r*(eqv x).1 i)=r*op ((eqv x).1 i)
       rw [op_mul,mul_comm,op_unop]
      have hlk: ∀ k, liftK k ((eqv (r•x)).2 (eι.symm k)) =
       r•liftK k ((eqv x).2 (eι.symm k)):=fun k=>by
       rw [hsm]; simp only [smul_snd,DirectSum.smul_apply]
       obtain ⟨s,hs⟩:=qms ((eqv x).2 (eι.symm k)); rw [← hs]
       change op (unop r*s)•vt k=r•(op s•vt k); rw [op_mul,mul_comm,op_unop,mul_smul]
      change Stot.2.1 (vf (eqv (r•x)).1)+Stot.2.2.1 _ =
       r•(Stot.2.1 (vf (eqv x).1)+Stot.2.2.1 _)
      rw [hvf,smul_add,← map_smul,← map_smul,smul_sum]
      exact congrArg (Stot.2.1 _+Stot.2.2.1 ·) (fsc rfl fun k _=>hlk k) }
  refine ⟨Stot.1,vtot,ftot,?_⟩; ext x
  change ftot (Stot.2.1 (vf (eqv x).1)+Stot.2.2.1 _)=u x; rw [map_add]
  have h1: ftot (Stot.2.1 (vf (eqv x).1))=u (eqv.symm ((eqv x).1, 0)) := by
   change ff (vf (eqv x).1)+ft 0=_; rw [map_zero,add_zero]
   have hfs: (eqv x).1=∑ i: Fin b, ((eqv x).1 i)•fsg i 1 := by ext i; simp
   conv_rhs=>rw [hfs]
   have hpair: (∑ i: Fin b, ((eqv x).1 i)•fsg i (1: R), (0: ⨁ j,_)) =
    ∑ i: Fin b, ((eqv x).1 i)•(fsg i 1, (0: ⨁ j,_)) :=
    Prod.ext (@Prod.fst_sum (Fin b) (Fin b →₀ R) (⨁ j, R ⧸ isp ({pv j ^ ev j}: Set R)) _ _ fuv
     fun i=>((eqv x).1 i)•(fsg i (1: R), 0)).symm
     (Eq.symm (Prod.snd_sum.trans (fsz fun i _ =>
      smul_zero (A := ⨁ j, R ⧸ isp ({pv j ^ ev j}: Set R)) ((eqv x).1 i))))
   rw [hpair,map_sum eqv.symm,map_sum u.hom]
   change (∑ i: Fin b, op ((eqv x).1 i)•u.hom (eqv.symm (fsg i 1,0))) =
    ∑ i: Fin b, u.hom (eqv.symm (((eqv x).1 i)•(fsg i 1,0)))
   refine fsc rfl fun i _ => ?_
   let ei: (Fin b →₀ R) × (⨁ j, R ⧸ isp ({pv j ^ ev j}: Set R)):=(fsg i 1,0)
   change op ((eqv x).1 i)•u.hom (eqv.symm ei)=u.hom (eqv.symm (((eqv x).1 i)•ei))
   rw [eqv.symm.map_smul]; exact (u.hom.map_smul (op ((eqv x).1 i)) _).symm
  have h2: ftot (Stot.2.2.1 (∑ k, liftK k ((eqv x).2 (eι.symm k)))) =
   u (eqv.symm (0, (eqv x).2)) := by
   change ff 0+ft _=_; rw [map_zero,zero_add]; have hds: (eqv x).2=∑ k: Fin (ftc ι),
    lof R ι (fun j=>R ⧸ isp ({pv j ^ ev j}: Set R))
     (eι.symm k) ((eqv x).2 (eι.symm k)) := by
    refine dfe fun j => ?_
    rw [fsa,fss (eι j) (fun k _ hk=>by
      have hne: eι.symm k≠j:=fun h=>hk (by rw [← h,eι.apply_symm_apply]); exact zk hne _)
     (fun h=>(h (mem_univ _)).elim)]
    have hej: eι.symm (eι j)=j:=eι.symm_apply_apply j; rw [hej,zl]
   let bT : ι → Type u:=fun j=>R ⧸ isp ({pv j ^ ev j}: Set R)
   have hpair: ((0: Fin b →₀ R), ∑ k: Fin (ftc ι),
    lof R ι bT (eι.symm k) ((eqv x).2 (eι.symm k))) =
    ∑ k: Fin (ftc ι),
     ((0: Fin b →₀ R), lof R ι bT (eι.symm k) ((eqv x).2 (eι.symm k))) :=
    Prod.ext (by rw [fst_sum]; simp) (by rw [snd_sum])
   have hrhs: u (eqv.symm (0, (eqv x).2))=∑ k: Fin (ftc ι),
    u (eqv.symm (0, lof R ι bT (eι.symm k) ((eqv x).2 (eι.symm k)))) := by
    conv_lhs=>rw [hds]
    rw [hpair,map_sum eqv.symm,map_sum u.hom]
   change ft.hom (∑ k: Fin (ftc ι), liftK k ((eqv x).2 (eι.symm k)))=_
   rw [hrhs,map_sum ft.hom]; refine fsc rfl fun k _ => ?_
   obtain ⟨s,hs⟩:=qms ((eqv x).2 (eι.symm k)); rw [← hs]; change ft.hom (op s•vt k)=_
   rw [ft.hom.map_smul,(hvt k).2,← u.hom.map_smul]
   refine congrArg u.hom (Eq.trans (eqv.symm.map_smul s _).symm ?_)
   exact congrArg eqv.symm (Prod.ext (smul_zero s)
    (by change s•lof R ι bT (eι.symm k) (qmk _ 1)=_
        rw [← (lof R ι bT (eι.symm k)).map_smul]
        exact congrArg (lof R ι bT (eι.symm k)) (congrArg (qmk _) (mul_one s))))
  rw [h1,h2,← map_add,← map_add,mk_add_mk,add_zero,zero_add,Prod.mk.eta,
   eqv.symm_apply_apply]
private lemma pc3 {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
 (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) (hElem_mem : ∀ P : gd 𝒜, gf P ∈ colimitClosure 𝒜)
 (N0 : ModuleCat.{u} Rᵐᵒᵖ) (hN₀ : ∀ p : R, Irreducible p → kaplanskySpectrum p N0 ⊆
  classKaplanskySpectrum p 𝒜∧(hasInfHeightSocle p N0 → (classKaplanskySpectrum p 𝒜).Infinite)) :
 N0 ∈ colimitClosure 𝒜 := by
 have hcl:=(hsp (R:=R)).2.2 𝒜; have hfg_fac:=@pc3a R _ _ _ 𝒜 N0 hN₀
 have hP_fin: ∀ P: gd 𝒜, Finite Rᵐᵒᵖ (gf P):=fun P => by induction P with
  | free b=>change Finite Rᵐᵒᵖ (Fin b→Rᵐᵒᵖ); infer_instance
  | tor p k _ =>
   let Mpk:=crm (R:=R) (R ⧸ isp ({p ^ k}: Set R)); let:=Mpk.isModule
   let g1: ↥Mpk:=qmk (isp ({p ^ k}: Set R)) 1
   exact ⟨⟨{g1}, eq_top_iff.2 fun q _ => by
    obtain ⟨r,rfl⟩:=qms q
    have hg: g1∈(↑({g1} : Finset ↥Mpk): Set ↥Mpk):=Finset.mem_coe.2 (mem_singleton_self g1)
    have hs: op r•g1=qmk _ r:=congrArg (qmk _) (mul_one r)
    exact hs ▸ sml _ (op r) (subset_span hg)⟩⟩
  | prod P Q ihP ihQ =>
   classical
   let MP:=↥(gf P); let MQ:=↥(gf Q); let:=(gf P).isModule; let:=(gf Q).isModule
   obtain ⟨⟨sP,hsP⟩⟩:=ihP; obtain ⟨⟨sQ,hsQ⟩⟩:=ihQ
   let iP: MP →ₗ[Rᵐᵒᵖ] MP × MQ:=lin Rᵐᵒᵖ MP MQ; let iQ: MQ →ₗ[Rᵐᵒᵖ] MP × MQ:=lir Rᵐᵒᵖ MP MQ
   obtain ⟨sPQ,hsPQ⟩: ∃ sPQ: Finset (MP × MQ),
    (↑sPQ: Set (MP × MQ))=(iP '' (↑sP: Set MP)) ∪ (iQ '' (↑sQ: Set MQ)) :=
    ⟨sP.image iP ∪ sQ.image iQ,by rw [coe_union,coe_image,coe_image]⟩
   refine ⟨⟨sPQ, eq_top_iff.2 fun ⟨xp,xq⟩ _ => ?_⟩⟩
   have hp: iP xp∈ssp Rᵐᵒᵖ (↑sPQ: Set (MP × MQ)) :=
    span_mono (fun _ hz=>hsPQ ▸ Or.inl hz) (by
      rw [← Submodule.map_span,hsP]; exact ⟨xp,mem_top,rfl⟩)
   have hq: iQ xq∈ssp Rᵐᵒᵖ (↑sPQ: Set (MP × MQ)) :=
    span_mono (fun _ hz=>hsPQ ▸ Or.inr hz) (by
      rw [← Submodule.map_span,hsQ]; exact ⟨xq,mem_top,rfl⟩)
   have hsum: iP xp+iQ xq=(xp,xq):=Prod.ext (add_zero xp) (zero_add xq); exact hsum ▸ sam _ hp hq
 have: IsFilteredOrEmpty (gg 𝒜 N0) :=
  { cocone_objs := fun X Y => by
     let S:=gk X.1 Y.1; refine ⟨⟨S.1,S.2.2.2 X.2 Y.2⟩, ⟨S.2.1,?_⟩, ⟨S.2.2.1,?_⟩, trivial⟩
     · refine mhe (lxt fun x => ?_)
       change X.2 x+Y.2 0=X.2 x; rw [map_zero,add_zero]
     · refine mhe (lxt fun y => ?_)
       change X.2 0+Y.2 y=Y.2 y; rw [map_zero,zero_add]
    cocone_maps:=fun {X Y} f g => by
     let K:=range (f.1 - g.1).hom; let C:=mco Rᵐᵒᵖ ((gf Y.1: Type u) ⧸ K)
     have:=hP_fin Y.1
     have: Finite Rᵐᵒᵖ C:=Module.Finite.of_surjective (mkQ K) (mkQ_surjective K)
     let u: C ⟶ N0:=moh (Submodule.liftQ K Y.2.hom (by
      rintro _ ⟨x,rfl⟩; simp only [mem_ker,ModuleCat.hom_sub,LinearMap.sub_apply,map_sub]
      exact sub_eq_zero.2 (congrArg (fun k=>k x) (f.2.trans g.2.symm))))
     obtain ⟨P,v,h,hvh⟩:=hfg_fac C u; refine ⟨⟨P,h⟩, ⟨moh (mkQ K)≫v,?_⟩, ?_⟩
     · rw [cas,hvh]; rfl
     · suffices hm: f.1≫moh (mkQ K)≫v =
        g.1≫moh (mkQ K)≫v by
        have hext: ∀ {Z: gg 𝒜 N0} (a b: X ⟶ Z), a.1=b.1→a=b :=
         fun _ _ h=>sxt h
        exact hext _ _ hm
       ext x
       change v (mkQ K (f.1 x))=v (mkQ K (g.1 x)); rw [← sub_eq_zero,← map_sub,← map_sub]
       have h0: mkQ K (f.1 x - g.1 x)=0:=(sez K).2 ⟨x,rfl⟩; rw [h0,map_zero] }
 have: Nonempty (gg 𝒜 N0):=⟨⟨.free 0,0⟩⟩; have: IsFiltered (gg 𝒜 N0) := {}
 let D: gg 𝒜 N0 ⥤ ModuleCat.{u} Rᵐᵒᵖ :=
  { obj := fun X => gf X.1
    map:=fun f=>f.1
    map_id:=fun _=>rfl
    map_comp:=fun _ _=>rfl }
 let coc: Cocone D :=
  { pt := N0
    ι := { app := fun X => X.2
           naturality:=fun _ _ f=>by
            simp only [fco,Functor.const_obj_map,cci]; exact f.2 } }
 let desc:=fcd.{u, u} D coc
 have hbij: Bijective desc := by
  refine ⟨?_,?_⟩
  · rw [injective_iff_map_eq_zero]; intro a ha; obtain ⟨X,x,rfl⟩:=fms D a
    have hx0: X.2 x=0:=(dcf (congrArg mhh (fid.{u,u} D coc X)) x).symm.trans ha
    let R1: gg 𝒜 N0:=⟨.free 1,0⟩; let f1: R1 ⟶ X:=⟨moh (X:=gf R1.1)
      { toFun := fun q => (q 0) • x
        map_add':=fun a b=>add_smul (a 0) (b 0) x
        map_smul':=fun r q=>mul_smul r (q 0) x },
      mhe <| lxt fun q=>(X.2.hom.map_smul (q 0) x).trans (by rw [hx0,smul_zero]; rfl)⟩
    let f2: R1 ⟶ X:=⟨0,mhe (lxt fun _=>map_zero X.2.hom)⟩
    let e:=IsFiltered.coeqHom f1 f2
    have he: e.1 x=0 := by
     have h1:=congrArg (fun k: R1 ⟶ _=>k.1.hom (fun _=>(1: Rᵐᵒᵖ)))
      (icc f1 f2)
     change e.1.hom ((1: Rᵐᵒᵖ)•x)=e.1.hom 0 at h1; rwa [one_smul,map_zero] at h1
    rw [← fmm D e x]; change fmk D ⟨_,e.1 x⟩=0
    rw [he]; exact Eq.symm <| fcz D _
  · intro y; let X: gg 𝒜 N0:=⟨.free 1, moh (X:=gf (A9:=𝒜) (.free 1))
      { toFun := fun q => (q 0) • y
        map_add':=fun a b=>add_smul (a 0) (b 0) y
        map_smul':=fun r q=>mul_smul r (q 0) y }⟩; refine ⟨fcm.{u,u} D X fun _=>(1: Rᵐᵒᵖ),?_⟩
    exact (dcf (congrArg mhh (fid.{u,u} D coc X)) _).trans (one_smul Rᵐᵒᵖ y)
 exact hcl.2.1.1 (hcl.2.1.2.2.1 _ D (fun X=>hElem_mem X.1) (fcc.{u,u} D) ⟨fci.{u,u} D⟩)
  ⟨(obij desc.hom hbij).toModuleIso⟩
private lemma pc4 {R : Type u} [CommRing R] : ∀ {p q : R}, Associated p q →
 ∀ M : ModuleCat.{u} Rᵐᵒᵖ, kaplanskySpectrum p M = kaplanskySpectrum q M ∧
  (hasInfHeightSocle p M ↔ hasInfHeightSocle q M) := by
 rintro p q ⟨u,rfl⟩ M; have hdiv_iff: ∀ (n: ℕ) (x: M), (∃ y: M, op (p ^ n)•y=x) ↔
   (∃ y: M, op ((p * ↑u) ^ n)•y=x):=fun n x =>
  ⟨fun ⟨y,hy⟩=>⟨op ((↑u⁻¹: R) ^ n)•y, by
   rw [← zn,mul_pow,mul_assoc,← mul_pow,umi,one_pow,mul_one,hy]⟩,
   fun ⟨y,hy⟩=>⟨op ((u: R) ^ n)•y,by rw [← zn,← mul_pow,hy]⟩⟩
 have hsoc_iff: ∀ x: M, op p•x=0↔op (p * ↑u)•x=0 :=
  fun x=>⟨fun h=>by rw [zn,smul_comm,h,smul_zero],fun h=>by
    have:=congrArg (op (↑u⁻¹: R) • ·) h
    rwa [smul_zero, ← zn, show (↑u⁻¹: R)*(p*(u: R))=p by
      rw [mul_comm (↑u⁻¹: R),mul_assoc,umi,mul_one]]
     at this⟩
 exact ⟨Set.ext fun k=>and_congr_right fun _=>exists_congr fun x =>
  and_congr (hsoc_iff x) (and_congr (hdiv_iff (k - 1) x) (not_congr (hdiv_iff k x))),
  exists_congr fun x=>and_congr_right fun _ =>
   and_congr (hsoc_iff x) (forall_congr' fun n=>hdiv_iff n x)⟩
private lemma pc5 {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
 (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) (hElem_mem : ∀ P : gd 𝒜, gf P ∈ colimitClosure 𝒜) :
 ∀ N : ModuleCat.{u} Rᵐᵒᵖ, (∀ p : R, Irreducible p →
  kaplanskySpectrum p N⊆classKaplanskySpectrum p 𝒜 ∧
   (hasInfHeightSocle p N → classInfHeightSocle p 𝒜)) → N∈colimitClosure 𝒜 := by
 have hcl:=(hsp (R:=R)).2.2 𝒜; have hpruf_mem:=pc1 𝒜; have hreduced_mem:=pc3 𝒜 hElem_mem
 have hspec_assoc:=@pc4 R _
 intro N hN
 classical
 let rep: PRp R → {p: R // Irreducible p} := fun c=>Classical.choose c.exists_rep
 have hrep: ∀ c: PRp R, Quotient.mk (prs R) (rep c)=c:=fun c=>Classical.choose_spec c.exists_rep
 let P9: Type u := {c: PRp R //
  (classKaplanskySpectrum (rep c).1 𝒜).Finite∧classInfHeightSocle (rep c).1 𝒜}
 let HpSub: P9→Submodule Rᵐᵒᵖ N:=fun c =>
  { carrier := {x : N | (∃ s : ℕ, op ((rep c.1).1 ^ s) • x = 0) ∧
     ∀ n: ℕ, ∃ y: N, op ((rep c.1).1 ^ n)•y=x}
    zero_mem':=⟨⟨0,by rw [pow_zero,op_one,one_smul]⟩, fun _=>⟨0,smul_zero _⟩⟩
    add_mem' := by
     rintro x1 x₂ ⟨⟨s1,h₁⟩, hd₁⟩ ⟨⟨s2,h₂⟩, hd₂⟩; refine ⟨⟨max s1 s2,?_⟩, fun n => ?_⟩
     · refine (smul_add _ _ _).trans ((congrArg₂ (· + ·) ?_ ?_).trans (add_zero 0))
       · rw [show (rep c.1).1 ^ max s1 s2 =
          (rep c.1).1 ^ (max s1 s2 - s1)*(rep c.1).1 ^ s1 by
          rw [← pow_add]; congr 1; omega,zn,h₁,smul_zero]
       · rw [show (rep c.1).1 ^ max s1 s2 =
          (rep c.1).1 ^ (max s1 s2 - s2)*(rep c.1).1 ^ s2 by
          rw [← pow_add]; congr 1; omega,zn,h₂,smul_zero]
     · obtain ⟨y1,rfl⟩:=hd₁ n; obtain ⟨y2,rfl⟩:=hd₂ n; exact ⟨y1+y2,smul_add _ y1 y2⟩
    smul_mem':=fun r x ⟨⟨s,hs⟩, hd⟩ =>
     ⟨⟨s,by rw [smul_comm,hs,smul_zero]⟩,
      fun n=>let ⟨y,hy⟩:=hd n; ⟨r•y,(smul_comm _ r y).trans (congrArg (r • ·) hy)⟩⟩ }
 have hHp_prop: ∀ c: P9, (∀ (r: R) (x: HpSub c), r ≠ 0→∃ y: HpSub c, op r•y=x) ∧
   mco Rᵐᵒᵖ (HpSub c)∈colimitClosure 𝒜:=fun c=>by
  let K:=c.2.1.toFinset.sup id
  have hKN: ∀ k∈kaplanskySpectrum (rep c.1).1 N, k≤K:=fun k hk =>
   Finset.le_sup (f:=id) (c.2.1.mem_toFinset.2 ((hN _ (rep c.1).2).1 hk))
  have hd:=gc (rep c.1).2 N hKN; exact ⟨hd.1,hd.2 𝒜 (hpruf_mem (rep c.1).1 (rep c.1).2 c.2.2)⟩
 let Emod:=mco Rᵐᵒᵖ (⨁ c: P9, mco Rᵐᵒᵖ (HpSub c))
 have hE_mem: Emod∈colimitClosure 𝒜 := zs hcl.2.1 _ fun c=>(hHp_prop c).2
 let embE: Emod ⟶ N:=moh (toModule Rᵐᵒᵖ P9 N fun c=>(HpSub c).subtype)
 have hembE_inj: Injective embE := by
  rw [injective_iff_map_eq_zero]; intro z hz; ext c
  by_cases hc: c∈z.support
  · have hsum: (z c).1+∑ d∈z.support.erase c, (z d).1=0 := by
     have hd: z=∑ d∈z.support,
      lof Rᵐᵒᵖ P9 (fun i=>mco Rᵐᵒᵖ (HpSub i)) d (z d) := by
      ext d; rw [dsa]; by_cases hdm: d∈z.support
      · rw [fss d
         (fun b _ hb=>by exact DFinsupp.single_eq_of_ne (Ne.symm hb))
         (fun h=>(h hdm).elim)]; simp [lof_eq_of]
      · rw [fsz fun b hb=>by
         exact DFinsupp.single_eq_of_ne fun h=>hdm (h.symm ▸ hb),
         nms.1 hdm]
     have hsum0: (embE.hom z: N)=(z c).1+∑ d∈z.support.erase c, (z d).1 := by
      conv_lhs=>rw [hd]
      rw [map_sum,← add_sum_erase _ _ hc]
      exact congrArg₂ (· + ·) (zh (S:=Rᵐᵒᵖ) (β:=fun i=>↥(HpSub i)) _ c (z c))
       (fsc rfl fun d _=>zh (S:=Rᵐᵒᵖ) (β:=fun i=>↥(HpSub i)) _ d (z d))
     exact hsum0.symm.trans hz
    obtain ⟨sc,hsc⟩:=(z c).2.1; let sd: P9→ℕ:=fun d=>Classical.choose (z d).2.1
    let M_prod: R:=∏ d∈z.support.erase c, (rep d.1).1 ^ sd d
    have hkill_rest: op M_prod•∑ d∈z.support.erase c, (z d).1=0 := by
     rw [smul_sum]; refine fsz fun d hd => ?_
     obtain ⟨q,hq⟩:=Finset.dvd_prod_of_mem (fun i=>(rep i.1).1 ^ sd i) hd
     change op M_prod•(z d).1=0; have hmq: M_prod=(rep d.1).1 ^ sd d*q:=hq
     rw [hmq,zn,smul_comm,Classical.choose_spec (z d).2.1,smul_zero]
    have hkill_c: op M_prod•(z c).1=0 := by
     have:=congrArg (op M_prod • ·) hsum; rwa [smul_add,hkill_rest,add_zero,smul_zero] at this
    have hcop: IsCoprime M_prod ((rep c.1).1 ^ sc):=IsCoprime.prod_left fun d hd=>by
      have hne: d.1≠c.1:=fun h=>(Finset.ne_of_mem_erase hd) (sxt h)
      have hna: ¬ Associated (rep d.1).1 (rep c.1).1:=fun ha =>
       hne ((hrep d.1).symm.trans ((Quotient.sound ha).trans (hrep c.1)))
      have hnd: ¬ ((rep d.1).1∣(rep c.1).1):=fun hdv =>
       hna (associated_of_dvd (rep d.1).2 (rep c.1).2 hdv)
      exact (((cin (rep d.1).2).2 hnd).pow_left).pow_right
    obtain ⟨a,b,hab⟩:=hcop
    calc (z c).1=op (a*M_prod+b*(rep c.1).1 ^ sc)•(z c).1 := by
           rw [hab,op_one,one_smul]
      _=0 := by
       rw [moa,add_smul,mul_comm a M_prod,op_mul,mul_smul,
        hkill_c, smul_zero, zero_add, mul_comm b, op_mul, mul_smul, hsc,
        smul_zero]
  · exact congrArg sbv (nms.1 hc)
 have hE_div: ∀ (r: R) (z: Emod), r ≠ 0→∃ w: Emod, op r•w=z := by
  intro r z hr; let w: Emod:=∑ c∈z.support, lof Rᵐᵒᵖ P9 (fun i=>mco Rᵐᵒᵖ (HpSub i)) c
    (Classical.choose ((hHp_prop c).1 r (z c) hr))
  refine ⟨w,?_⟩; refine dfe fun c => ?_
  change (op r•w) c=z c; dsimp only [w]; rw [smul_sum,fsa]; by_cases hc: c∈z.support
  · rw [fss c
     (fun b _ hb=>by rw [← map_smul]; exact zk hb _)
     (fun h=>(h hc).elim), ← map_smul, zl]
    exact Classical.choose_spec ((hHp_prop c).1 r (z c) hr)
  · rw [fsz fun b hb=>by
     rw [← map_smul]; exact zk (fun h: b=c=>hc (h ▸ hb)) _]
    exact (nms.1 hc).symm
 let: MIj Rᵐᵒᵖ Emod:=ga Emod hE_div
 obtain ⟨retE,hretE⟩:=mdu embE.hom hembE_inj LinearMap.id; let N0:=mco Rᵐᵒᵖ (ker retE)
 let splitIso: (Emod × N0) ≃ₗ[Rᵐᵒᵖ] N :=
  { toFun := fun q => embE q.1 + q.2.1
    invFun:=fun x=>(retE x, ⟨x - embE (retE x),by simp [map_sub,hretE]⟩)
    map_add':=fun q1 q2=>by
     change embE (q1.1+q2.1)+(q1.2.1+q2.2.1)=(embE q1.1+q1.2.1)+(embE q2.1+q2.2.1)
     rw [map_add]; exact add_add_add_comm _ _ _ _
    map_smul':=fun r q=>by
     change embE (r•q.1)+r•q.2.1=r•(embE q.1+q.2.1); rw [map_smul,smul_add]
    left_inv:=fun q=>Prod.ext
     (by have hq: retE q.2.1=0:=q.2.2
         have he: retE (embE q.1)=q.1:=hretE q.1
         change retE (embE q.1+q.2.1)=q.1; rw [map_add,he,hq,add_zero])
     (sxt (by
      have hq: retE q.2.1=0:=q.2.2; have he: retE (embE q.1)=q.1:=hretE q.1
      change (embE q.1+q.2.1) - embE (retE (embE q.1+q.2.1))=q.2.1
      rw [map_add,he,hq,add_zero,add_sub_cancel_left]))
    right_inv:=fun x=>by simp }
 have hN₀_mem: N0∈colimitClosure 𝒜 := by
  refine hreduced_mem N0 fun p hp => ?_
  constructor
  · rintro k ⟨hk1, x, hpx, ⟨y,hy⟩, hnk⟩
    refine (hN p hp).1 ⟨hk1, x.1, congrArg sbv hpx, ⟨y.1,congrArg sbv hy⟩, fun ⟨z,hz⟩=>hnk ?_⟩
    exact ⟨⟨z - embE (retE z), show retE (z - embE (retE z))=0 by
     have hre: retE (embE (retE z))=retE z:=hretE (retE z); rw [map_sub,hre,sub_self]⟩,sxt (by
     change op (p ^ k)•(z - embE (retE z))=x.1
     have hrz: retE (op (p ^ k)•z)=0:=hz.symm ▸ x.2; rw [map_smul] at hrz
     rw [smul_sub,hz,← embE.hom.map_smul,hrz,map_zero,sub_zero])⟩
  · rintro ⟨x,hx0,hpx,hall⟩; by_contra hnot_inf
    have hfin: (classKaplanskySpectrum p 𝒜).Finite:=Set.not_infinite.1 hnot_inf
    have hDN: hasInfHeightSocle p N:=⟨x.1, fun h=>hx0 (sxt h), congrArg sbv hpx,
      fun n=>let ⟨y,hy⟩:=hall n; ⟨y.1,congrArg sbv hy⟩⟩
    have hD𝒜:=(hN p hp).2 hDN; let c0: PRp R:=Quotient.mk (prs R) ⟨p,hp⟩
    have hassoc: Associated (rep c0).1 p:=Quotient.exact (hrep c0)
    have hfin': (classKaplanskySpectrum (rep c0).1 𝒜).Finite := by
     have heq: classKaplanskySpectrum (rep c0).1 𝒜 = classKaplanskySpectrum p 𝒜 :=
      iUnion₂_congr fun M _=>(hspec_assoc hassoc M).1
     rwa [heq]
    have hD': classInfHeightSocle (rep c0).1 𝒜 := by
     rcases hD𝒜 with ⟨M,hM,hDM⟩ | hi
     · exact Or.inl ⟨M,hM,(hspec_assoc hassoc M).2.2 hDM⟩
     · exact (hnot_inf hi).elim
    let c1: P9:=⟨c0,hfin',hD'⟩; obtain ⟨u,hu⟩:=hassoc.symm
    have hxHp: x.1∈HpSub c1:=⟨⟨1, by
      have hpx1: op p•x.1=0:=congrArg sbv hpx; rw [pow_one,← hu,op_mul,mul_smul,hpx1,smul_zero]⟩,
      fun n=>by
       obtain ⟨y,hy⟩:=hall n
       exact ⟨op ((↑u⁻¹: R) ^ n)•y.1, by
        rw [← zn,← hu,mul_pow,mul_assoc (p ^ n),← mul_pow,umi,one_pow,mul_one]
        exact congrArg sbv hy⟩⟩
    let zE: Emod:=lof Rᵐᵒᵖ P9 (fun i=>mco Rᵐᵒᵖ (HpSub i)) c1 ⟨x.1,hxHp⟩
    have hembz: embE zE=x.1:=zh (S:=Rᵐᵒᵖ) (β:=fun i=>↥(HpSub i)) _ c1 ⟨x.1,hxHp⟩
    have hz0: zE=0:=(hretE zE).symm.trans (by rw [hembz]; exact x.2)
    have: x.1=0 := by rw [← hembz,hz0,map_zero]
    exact hx0 (sxt this)
 exact hcl.2.1.1 (zu hcl.2.1 hE_mem hN₀_mem) ⟨splitIso.toModuleIso⟩

/-- **Theorem E1 (Unconditional Positive Resolution of MathOverflow 424900 over Every Principal
Ideal Domain)**: for every universe `u`, every Principal Ideal Domain `R : Type u` (including `ℤ`
and `k[X]` over any field `k`), and every class `𝒜` of right `R`-modules:
(1) `leftOrth (rightOrth 𝒜) = colimitClosure 𝒜` holds unconditionally;
(2) a right `R`-module `N` belongs to `leftOrth (rightOrth 𝒜)` if and only if for every
    irreducible `p : R`, `kaplanskySpectrum p N ⊆ classKaplanskySpectrum p 𝒜` and
    `hasInfHeightSocle p N → classInfHeightSocle p 𝒜`;
(3) `leftOrth (rightOrth 𝒜)` is closed under arbitrary small direct products (definable). -/
theorem pid_colimitClosure_holds (R : Type u) [CommRing R] [IsDomain R]
    [IsPrincipalIdealRing R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    leftOrth (rightOrth 𝒜) = colimitClosure 𝒜 ∧
      (∀ N : ModuleCat.{u} Rᵐᵒᵖ, N ∈ leftOrth (rightOrth 𝒜) ↔
        ∀ p : R, Irreducible p →
          kaplanskySpectrum p N ⊆ classKaplanskySpectrum p 𝒜 ∧
            (hasInfHeightSocle p N → classInfHeightSocle p 𝒜)) ∧
      (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ),
        (∀ i, F i ∈ leftOrth (rightOrth 𝒜)) →
        ModuleCat.of Rᵐᵒᵖ (∀ i, F i) ∈ leftOrth (rightOrth 𝒜)) := by
 have hfwd: ∀ N∈leftOrth (rightOrth 𝒜), ∀ p: R, Irreducible p →
  kaplanskySpectrum p N⊆classKaplanskySpectrum p 𝒜 ∧
   (hasInfHeightSocle p N→classInfHeightSocle p 𝒜) := by
  intro N hN p hp
  have hS: kaplanskySpectrum p N⊆classKaplanskySpectrum p 𝒜 := by
   intro k hk; by_contra hnk; obtain ⟨Epk,hEpk⟩:=ju1 p hp.ne_zero k hk.1
   have hEmem: Epk∈rightOrth 𝒜 := fun M hM=>(hEpk M).2 fun hkM=>hnk (mbu hM hkM)
   exact (hEpk N).1 (hN Epk hEmem) hk
  refine ⟨hS,fun hDN => ?_⟩
  by_contra hnot; simp only [classInfHeightSocle,not_or,Set.not_infinite,not_exists,not_and] at hnot
  classical
  let K: ℕ := hnot.2.toFinset.sup id
  have hKbdd: ∀ k∈classKaplanskySpectrum p 𝒜, k ≤ K:=fun k hk =>
   Finset.le_sup (f:=id) (hnot.2.mem_toFinset.2 hk)
  obtain ⟨EpK,hEpK⟩:=ju2 p hp.ne_zero K
  have hEmem: EpK∈rightOrth 𝒜 := fun M hM =>
   (hEpK M).2 ⟨fun k hKk hkM=>Nat.not_le_of_gt hKk (hKbdd k (mbu hM hkM)),
    hnot.1 M hM⟩
  exact ((hEpK N).1 (hN EpK hEmem)).2 hDN
 have hcl:=(hsp (R:=R)).2.2 𝒜; have hR_mem: rrm R∈colimitClosure 𝒜 :=
  ((hsp (R:=R)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
 have hcyc_mem: ∀ (p: R), Irreducible p→∀ k∈classKaplanskySpectrum p 𝒜,
  crm (R ⧸ isp ({p ^ k} : Set R))∈colimitClosure 𝒜 := by
  intro p hp k hk; obtain ⟨M,hM,hkM⟩:=mi2.1 hk; obtain ⟨i,r,hir⟩:=jv hp hkM
  exact hcl.2.1.2.2.2.1 i r hir (hcl.1 hM)
 have hRop_mem: mco Rᵐᵒᵖ Rᵐᵒᵖ ∈ colimitClosure 𝒜 := hcl.2.1.1 hR_mem ⟨(LinearEquiv.mk
   ({ toFun := op, map_add' := fun _ _ => rfl
      map_smul':=fun r s => by change op (s*unop r)=r*op s; rw [op_mul,op_unop] } :
    (rrm R: Type u) →ₗ[Rᵐᵒᵖ] Rᵐᵒᵖ)
   unop (fun _=>rfl) (fun _=>rfl)).toModuleIso⟩
 have hElem_mem: ∀ P: gd 𝒜, gf P∈colimitClosure 𝒜 := fun P => by
  induction P with
  | free b =>
   exact zt hcl.2.1.1 hcl.2.1.2.1 (fun _: Fin b=>mco Rᵐᵒᵖ Rᵐᵒᵖ) fun _=>hRop_mem
  | tor p k h=>exact hcyc_mem p h.1 k h.2
  | prod P Q ihP ihQ=>exact zu hcl.2.1 ihP ihQ
 have hbwd:=pc5 𝒜 hElem_mem
 have hsub:=(csg 𝒜).2.1
 have heq: leftOrth (rightOrth 𝒜)=colimitClosure 𝒜 := ssa (fun N hN=>hbwd N (hfwd N hN)) hsub
 have hiff: ∀ N: ModuleCat.{u} Rᵐᵒᵖ, N∈leftOrth (rightOrth 𝒜)↔∀ p: R, Irreducible p →
   kaplanskySpectrum p N⊆classKaplanskySpectrum p 𝒜 ∧
    (hasInfHeightSocle p N→classInfHeightSocle p 𝒜) :=
  fun N=>⟨hfwd N,fun h=>hsub (hbwd N h)⟩
 have hprod: ∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i∈leftOrth (rightOrth 𝒜)) →
  mco Rᵐᵒᵖ (∀ i,F i)∈leftOrth (rightOrth 𝒜) := by
  intro ι F hF; refine (hiff _).2 fun p hp=>⟨?_,?_⟩
  · rintro k ⟨hk1, x, hpx, ⟨y,hy⟩, hnk⟩
    have hex_i: ∃ i : ι, ¬ ∃ zi: F i, op (p ^ k)•zi=x i := by
     by_contra hall; push Not at hall
     exact hnk ⟨fun i=>Classical.choose (hall i),
      funext fun i=>Classical.choose_spec (hall i)⟩
    obtain ⟨i,hi⟩:=hex_i
    exact ((hiff (F i)).1 (hF i) p hp).1 ⟨hk1, x i, congrArg (fun g: ∀ j,F j=>g i) hpx,
      ⟨y i,congrArg (fun g: ∀ j,F j=>g i) hy⟩, hi⟩
  · rintro ⟨x,hx0,hpx,hall⟩
    have hex_i: ∃ i : ι, x i ≠ 0 := by by_contra h0; push Not at h0; exact hx0 (funext h0)
    obtain ⟨i,hi⟩:=hex_i
    exact ((hiff (F i)).1 (hF i) p hp).2 ⟨x i, hi, congrArg (fun g: ∀ j,F j=>g i) hpx,
      fun n=>let ⟨y,hy⟩:=hall n; ⟨y i,congrArg (fun g: ∀ j,F j=>g i) hy⟩⟩
 exact ⟨heq,hiff,hprod⟩

private lemma po1 {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] :
 ∀ (p : R) (_ : Irreducible p) (E : LeftShortExact.{u} R), TensorExact (jz p) E ↔
  ∀ (k: ℕ) (c: E.C), p ^ k • c=0 → ∃ (m: ℕ) (b: E.B), p ^ m • b=0∧E.g b=c := by
 intro p hp E; let F:=jw p; rw [txi]; have hvan: ∀ (X: ModuleCat.{u} R) (n: ℕ) (x: X),
  balancedTmul R (fmk F ⟨⟨n⟩,qmk _ 1⟩) x=0 ↔
   ∃ m: ℕ, ∃ x': X, p ^ m•x=p ^ (n+m)•x':=fun X n x=>by
  constructor
  · intro h0; obtain ⟨⟨t⟩, u, hu⟩:=wl (ULift.{u} ℕ) F X ⟨n⟩ (balancedTmul R (qmk _ 1) x) h0
    have hnt: n ≤ t:=u.down.down; let It:=isp ({p ^ t}: Set R)
    let rX:=range (lsmul R X (p ^ t))
    let smX: R →+ (X →+ X ⧸ rX):=amk (fun s=>amk (fun y=>smk (s•y))
      fun y1 y2=>by rw [smul_add,smka])
     fun s1 s2=>axt fun y=>by
      change smk ((s1+s2)•y)=_; rw [add_smul,smka]; rfl
    let qX: R ⧸ It →+ (X →+ X ⧸ rX):=agl It.toAddSubgroup smX fun s hs=>axt fun y=>by
      obtain ⟨c,rfl⟩:=mss.1 hs; exact (sez rX).2 ⟨c•y,(mul_smul (p ^ t) c y).symm⟩
    let toQX: BT R (F.obj ⟨t⟩) X →+ (X ⧸ rX):=qk (M:=F.obj ⟨t⟩) qX fun c q y=>by
      obtain ⟨s,rfl⟩:=qms q; have hcs: @HSMul.hSMul Rᵐᵒᵖ ↥(F.obj ⟨t⟩) ↥(F.obj ⟨t⟩)
       (@instHSMul _ _ (F.obj ⟨t⟩).isModule.toSMul)
       (op c) (qmk It s)=qmk It (s*c) :=
       congrArg (qmk It) (mul_comm c s)
      exact (congrArg (fun q'=>qX q' y) hcs).trans
       (congrArg (smk (p:=rX)) (mul_smul s c y))
    have hq0: (smk (p ^ (t - n)•x): X ⧸ rX)=0 := by
     have h1:=(congrArg toQX hu).trans (map_zero toQX)
     change smk ((p ^ (t - n)*1)•x)=0 at h1; rwa [mul_one] at h1
    obtain ⟨x',hx'⟩:=(sez rX).1 hq0
    exact ⟨t - n,x',by rw [show n+(t - n)=t by omega]; exact hx'.symm⟩
  · rintro ⟨m,x',hx'⟩; have hmap:=fmm F (ULift.up (PLift.up (Nat.le_add_right n m))) (qmk _ 1)
    have hsm:=fcs F (op (p ^ m)) ⟨⟨n+m⟩, qmk _ 1⟩
    have hme: fmk F ⟨⟨n⟩, qmk _ 1⟩=op (p ^ m) •
      fmk F ⟨⟨n+m⟩, qmk _ 1⟩ :=
     hmap.symm.trans (by
      refine Eq.trans ?_ hsm.symm; exact congrArg (fun q=>fmk F ⟨⟨n+m⟩,q⟩)
       (by change qmk _ (p ^ (n+m - n)*1)=qmk _ (p ^ m*1)
           rw [Nat.add_sub_cancel_left]))
    rw [hme]; rw [qa,hx',← qa]; have h0: op (p ^ (n+m)) •
     fmk F ⟨⟨n+m⟩, qmk _ 1⟩=0 := by
     rw [fcs]; have hq: qmk (isp ({p ^ (n+m)}: Set R)) (p ^ (n+m)*1)=0:=qez.2 (mss.2 ⟨1,rfl⟩)
     exact (congrArg (fun q=>fmk F ⟨⟨n+m⟩,q⟩) hq).trans
      (fcz F ⟨n+m⟩).symm
    rw [h0,qd]
 have hsingle: ∀ z: BT R (jz p) E.A, ∃ (n: ℕ) (a: E.A),
   z=balancedTmul R (fmk F ⟨⟨n⟩,qmk _ 1⟩) a :=
  qi ⟨0,0,(qe _).symm⟩ (fun w a=>by
    obtain ⟨⟨n⟩,q,rfl⟩:=fms F w; obtain ⟨r,rfl⟩:=qms q; refine ⟨n,r•a,?_⟩; rw [← qa,fcs]
    exact congrArg (fun t=>balancedTmul R (fmk F ⟨⟨n⟩,t⟩) a)
     (congrArg (qmk _) (mul_one r).symm))
   (fun z₁ z2 ⟨n1,a1,h₁⟩ ⟨n2,a2,h₂⟩ => by
    let n:=max n1 n2; refine ⟨n,p ^ (n - n1)•a1+p ^ (n - n2)•a2,?_⟩; rw [h₁,h₂,qc,← qa,← qa]
    have hm1:=fmm F (ULift.up (PLift.up (Nat.le_max_left n1 n2))) (qmk _ 1)
    have hm2:=fmm F (ULift.up (PLift.up (Nat.le_max_right n1 n2))) (qmk _ 1)
    rw [fcs,fcs,← hm1,← hm2]; rfl)
 constructor
 · intro hinj k c hc; obtain ⟨b0,rfl⟩:=E.surjective_g c
   obtain ⟨a,ha⟩:=(E.exact_fg (p ^ k•b0)).1 (by rw [map_smul,hc])
   have hfb: balancedLTensor _ E.f.hom
    (balancedTmul R (fmk F ⟨⟨k⟩,qmk _ 1⟩) a)=0 :=
    (hvan E.B k (E.f a)).2 ⟨0,b0,by simpa using ha⟩
   obtain ⟨m,a',ha'⟩:=(hvan E.A k a).1 (hinj (hfb.trans (map_zero _).symm))
   refine ⟨k+m,b0 - E.f a',?_,by rw [map_sub,E.exact_fg.apply_apply_eq_zero,sub_zero]⟩
   have hbeq: p ^ (k+m)•b0=p ^ (k+m)•E.f a':=calc
    p ^ (k+m)•b0=p ^ m•(p ^ k•b0) := by rw [add_comm k m,pow_add,mul_smul]
    _=p ^ m•E.f.hom a := by rw [ha]
    _=E.f.hom (p ^ m•a):=(E.f.hom.map_smul (p ^ m) a).symm
    _=E.f.hom (p ^ (k+m)•a') := by rw [ha']
    _=p ^ (k+m)•E.f a':=E.f.hom.map_smul (p ^ (k+m)) a'
   rw [smul_sub,hbeq,sub_self]
 · intro hsurj z₁ z2 hz; apply sub_eq_zero.1
   obtain ⟨n,a,ha⟩:=hsingle (z₁ - z2)
   have hfb: balancedTmul R (fmk F ⟨⟨n⟩,qmk _ 1⟩)
    (E.f a)=0 := by
    have:=congrArg (balancedLTensor (jz p) E.f.hom) ha.symm
    exact this.trans ((map_sub _ z₁ z2).trans (sub_eq_zero.2 hz))
   obtain ⟨m1,b0,hb₀⟩:=(hvan E.B n (E.f a)).1 hfb
   have hc: p ^ (n+m1)•E.g b0=0 := by
    rw [← map_smul,← hb₀,← map_smul,E.exact_fg.apply_apply_eq_zero]
   obtain ⟨m2,b,hb_tor,hgb⟩:=hsurj (n+m1) (E.g b0) hc
   obtain ⟨a',ha'⟩:=(E.exact_fg (b0 - b)).1 (by rw [map_sub,hgb,sub_self]); rw [ha]
   refine (hvan E.A n a).2 ⟨m1+m2,a',E.injective_f ?_⟩
   have hpb: p ^ m2•(p ^ (n+m1)•b)=0 := by rw [smul_comm,hb_tor,smul_zero]
   rw [map_smul,map_smul,add_comm m1 m2,pow_add,mul_smul,hb₀,
    show b0=E.f a'+b by rw [ha']; abel,smul_add,smul_add,hpb,add_zero,
    ← mul_smul, ← pow_add, show m2+(n+m1)=n+(m2+m1) by omega]

/-- **Theorem E2 (Complete Both-Sided Kaplansky-Ulm Galois Lattice Isomorphism and Explicit Dual
Sequence-Side Closure over Every PID)**: for every universe `u` and every Principal Ideal Domain
`R : Type u`, `I ↦ pidProfileClass I` is a complete-lattice order isomorphism
`(PrimeRep R → LocalUlmLattice) ≃o GaloisClosedMod R` (inducing
`GaloisClosedSES R ≃o (PrimeRep R → LocalUlmLatticeᵒᵈ)`), and for every profile `I` and short exact
sequence `E : 0 → A → B → C → 0`, `E ∈ rightOrth (pidProfileClass I)` iff at every irreducible `p`
of class `c`, `E.f(A) ∩ p^k B = p^k E.f(A)` for all `k ∈ (I c).1.1` and, when `(I c).1.2 = true`,
`E.g` maps `B[p^∞]` surjectively onto `C[p^∞]`. -/
theorem pid_galoisLattice_orderIso (R : Type u) [CommRing R] [IsDomain R]
    [IsPrincipalIdealRing R] :
    (∃ Φ : (PrimeRep R → LocalUlmLattice) ≃o GaloisClosedMod.{u} R,
      ∀ I, (Φ I).1 = pidProfileClass I) ∧
    Nonempty (GaloisClosedSES.{u} R ≃o (PrimeRep R → LocalUlmLatticeᵒᵈ)) ∧
    (∀ (I : PrimeRep R → LocalUlmLattice) (E : LeftShortExact.{u} R),
      E ∈ rightOrth (pidProfileClass I) ↔
        ∀ p : {p : R // Irreducible p},
          (∀ k ∈ (I (Quotient.mk (primeRepSetoid R) p)).1.1,
            ∀ a : E.A, (∃ b : E.B, E.f a = p.1 ^ k • b) → ∃ a' : E.A, a = p.1 ^ k • a') ∧
          ((I (Quotient.mk (primeRepSetoid R) p)).1.2 = true →
            ∀ (k : ℕ) (c : E.C), p.1 ^ k • c = 0 →
              ∃ (m : ℕ) (b : E.B), p.1 ^ m • b = 0 ∧ E.g b = c)) := by
 have hspec_assoc:=@pc4 R _
 have hcyc_spec: ∀ (p: R) (hp: Irreducible p) {k: ℕ} (hk: 1 ≤ k),
  let M:=crm (R ⧸ isp ({p ^ k} : Set R))
  kaplanskySpectrum p M = {k} ∧ ¬ hasInfHeightSocle p M ∧
   ∀ q: R, Irreducible q→¬ Associated p q →
    kaplanskySpectrum q M = ∅ ∧ ¬ hasInfHeightSocle q M := by
  intro p hp k hk M; have hmem: k∈kaplanskySpectrum p M:=⟨hk, qmk _ (p ^ (k - 1)), qez.2 (mss.2
     ⟨1, by change p*p ^ (k - 1)=p ^ k*1
            rw [mul_one,← pow_succ',show k - 1+1=k by omega]⟩),
    ⟨qmk _ 1,by change qmk _ (p ^ (k - 1)*1)=_; rw [mul_one]⟩,
    fun ⟨z,hz⟩ => by
     obtain ⟨r,rfl⟩:=qms z
     have h0: qmk (isp ({p ^ k} : Set R)) (p ^ k*r)=0:=qez.2 (mss.2 ⟨r,rfl⟩)
     have hpk: p ^ k ∣ p ^ (k - 1):=mss.1 (qez.1 (hz.symm.trans h0)); obtain ⟨c,hc⟩:=hpk
     have hpc: p*c=1:=mul_left_cancel₀ (pow_ne_zero (k - 1) hp.ne_zero)
      (by rw [← mul_assoc,← pow_succ,show k - 1+1=k by omega,← hc,mul_one])
     exact hp.not_isUnit (IsUnit.of_mul_eq_one c hpc)⟩
  have hsub: kaplanskySpectrum p M ⊆ {k} := by
   rintro m ⟨hm1, x, hpx, ⟨y,hy⟩, hnm⟩; by_contra hmk; obtain ⟨rx,rfl⟩:=qms x
   obtain ⟨ry,rfl⟩:=qms y; by_cases hlt: k < m
   · have hy0: (qmk (isp ({p ^ k} : Set R)) (p ^ (m - 1)*ry))=0:=qez.2 (mss.2
       (dvd_mul_of_dvd_left (pow_dvd_pow p (by omega)) ry))
     exact hnm ⟨0,by rw [smul_zero,← hy]; exact hy0.symm⟩
   · have hmk': m ≠ k:=hmk; have hmk_lt: m < k := by omega
     have h1: p ^ k ∣ p*rx:=mss.1 (qez.1 hpx)
     have hrx: p ^ (k - 1) ∣ rx:=(mul_dvd_mul_iff_left hp.ne_zero).1
      (by rwa [show p*p ^ (k - 1)=p ^ k by rw [← pow_succ']; congr 1; omega] )
     obtain ⟨c,rfl⟩:=hrx
     exact hnm ⟨qmk _ (p ^ (k - 1 - m)*c), by
      change qmk _ (p ^ m*(p ^ (k - 1 - m)*c))=_
      rw [← mul_assoc,← pow_add,show m+(k - 1 - m)=k - 1 by omega]⟩
  have hnD: ¬ hasInfHeightSocle p M:=fun ⟨x,hx0,_,hall⟩ => by
   obtain ⟨y,hy⟩:=hall k; obtain ⟨r,rfl⟩:=qms y; exact hx0 (hy.symm.trans (qez.2 (mss.2 ⟨r,rfl⟩)))
  refine ⟨ssa hsub (s1s.2 hmem),hnD,fun q hq hna => ?_⟩
  have hq_inj: ∀ x: M, op q•x=0→x=0:=fun x hqx => by
   obtain ⟨r,rfl⟩:=qms x; have hd: p ^ k ∣ q*r:=mss.1 (qez.1 hqx)
   have hpp: Prime p:=UniqueFactorizationMonoid.irreducible_iff_prime.1 hp
   have hcop: IsCoprime (p ^ k) q:=(hpp.coprime_iff_not_dvd.2
     fun hdv=>hna (associated_of_dvd hp hq hdv)).pow_left
   exact qez.2 (mss.2 (hcop.dvd_of_dvd_mul_left hd))
  exact ⟨Set.eq_empty_iff_forall_notMem.2 fun m ⟨_,x,hqx,_,hnm⟩ =>
   hnm ⟨0,by rw [smul_zero,hq_inj x hqx]⟩,
   fun ⟨x,hx0,hqx,_⟩=>hx0 (hq_inj x hqx)⟩
 have hcyc_in: ∀ (I: PRp R→LUL) (p : {p: R // Irreducible p}) {k: ℕ},
  k∈(I (Quotient.mk (prs R) p)).1.1 →
  crm (R ⧸ isp ({p.1 ^ k} : Set R))∈ppc I := by
  intro I p k hk q; have hk1:=(I (Quotient.mk (prs R) p)).2.1 k hk
  have hcs:=hcyc_spec p.1 p.2 hk1; by_cases ha: Associated p.1 q.1
  · have hcq: Quotient.mk (prs R) q=Quotient.mk (prs R) p:=Quotient.sound ha.symm
    rw [← (hspec_assoc ha _).1,← (hspec_assoc ha _).2,hcq,hcs.1]
    exact ⟨s1s.2 hk,fun h=>(hcs.2.1 h).elim⟩
  · have ho:=hcs.2.2 q.1 q.2 ha; rw [ho.1]; exact ⟨esb _,fun h=>(ho.2 h).elim⟩
 have hpruf_in: ∀ (I: PRp R→LUL) (p : {p: R // Irreducible p}),
  (I (Quotient.mk (prs R) p)).1.2=true →
  jz p.1∈ppc I := by
  intro I p hd q; have hpr:=gb p.2; by_cases ha: Associated p.1 q.1
  · have hcq: Quotient.mk (prs R) q=Quotient.mk (prs R) p:=Quotient.sound ha.symm
    rw [← (hspec_assoc ha _).1,← (hspec_assoc ha _).2,hcq,hpr.2.1.1]; exact ⟨esb _,fun _=>hd⟩
  · have ho:=hpr.2.2.1 q.1 q.2 ha; rw [ho.1]; exact ⟨esb _,fun h=>(ho.2 h).elim⟩
 have hprof_closed: ∀ I: PRp R→LUL,
  leftOrth (rightOrth (ppc I))=ppc I:=fun I => by
  refine ssa (fun N hN p => ?_) (qw _)
  have ⟨hS,hD⟩:=((pid_colimitClosure_holds R (ppc I)).2.1 N).1 hN p.1 p.2
  have hSI: classKaplanskySpectrum p.1 (ppc I)⊆(I (Quotient.mk (prs R) p)).1.1 :=
   Set.iUnion₂_subset fun M hM=>(hM p).1
  refine ⟨hS.trans hSI,fun hDN => ?_⟩
  rcases hD hDN with ⟨M,hM,hDM⟩ | hinf
  · exact (hM p).2 hDM
  · exact (I (Quotient.mk (prs R) p)).2.2 (hinf.mono hSI)
 let toProf: GaloisClosedMod.{u} R→(PRp R→LUL):=fun X c =>
  let p:=Classical.choose c.exists_rep
  ⟨(classKaplanskySpectrum p.1 X.1,@ite _ (classInfHeightSocle p.1 X.1) (Classical.propDecidable _)
    true false),
   fun k hk => by obtain ⟨M,_,hkM⟩:=mi2.1 hk; exact hkM.1,
   fun hinf=>@if_pos (classInfHeightSocle p.1 X.1) (Classical.propDecidable _) (Or.inr hinf) Bool
     true false⟩
 let Φ : (PRp R→LUL) ≃o GaloisClosedMod.{u} R :=
  { toFun := fun I => ⟨ppc I, hprof_closed I⟩
    invFun:=toProf
    left_inv:=fun I=>funext fun c=>sxt (Prod.ext (by
      let p:=Classical.choose c.exists_rep
      have hp: Quotient.mk (prs R) p=c:=Classical.choose_spec c.exists_rep
      refine ssa (Set.iUnion₂_subset fun M hM k hk =>
       by rw [← hp]; exact (hM p).1 hk) fun k hk => ?_
      have hk': k∈(I (Quotient.mk (prs R) p)).1.1:=hp.symm ▸ hk; have hk1:=(I c).2.1 k hk
      exact mbu (hcyc_in I p hk') (by rw [(hcyc_spec p.1 p.2 hk1).1]; rfl))
     (by
      let p:=Classical.choose c.exists_rep
      have hp: Quotient.mk (prs R) p=c:=Classical.choose_spec c.exists_rep; apply Bool.eq_iff_iff.2
      constructor
      · intro h
        have hD: classInfHeightSocle p.1 (ppc I) := by
         by_contra hn; exact false_ne_true ((if_neg hn).symm.trans h)
        rcases hD with ⟨M,hM,hDM⟩ | hinf
        · exact hp ▸ (hM p).2 hDM
        · exact (I c).2.2 (hinf.mono (Set.iUnion₂_subset fun M hM=>hp ▸ (hM p).1))
      · intro hd; exact if_pos (Or.inl ⟨jz p.1,hpruf_in I p (hp.symm ▸ hd),(gb p.2).2.1.2⟩)))
    right_inv:=fun X=>sxt (by classical
     conv_rhs=>rw [← X.2]
     ext N
     rw [(pid_colimitClosure_holds R X.1).2.1 N]; constructor
     · intro h p hp; let c:=Quotient.mk (prs R) ⟨p,hp⟩; let q:=Classical.choose c.exists_rep
       have ha: Associated q.1 p:=Quotient.exact (Classical.choose_spec c.exists_rep); have hq:=h q
       have heqS: classKaplanskySpectrum q.1 X.1=classKaplanskySpectrum p X.1 :=
        iUnion₂_congr fun M _=>(hspec_assoc ha M).1
       have heqD: classInfHeightSocle q.1 X.1↔classInfHeightSocle p X.1 :=
        or_congr (exists_congr fun M=>and_congr_right fun _=>(hspec_assoc ha M).2)
         (by rw [heqS])
       have hqc: Quotient.mk (prs R) q=c:=Classical.choose_spec c.exists_rep
       have hq1: kaplanskySpectrum q.1 N⊆(toProf X c).1.1:=fun k hk => by
        rw [← hqc]; exact hq.1 hk
       have h1: kaplanskySpectrum p N⊆classKaplanskySpectrum p X.1 := by
        rw [← (hspec_assoc ha N).1,← heqS]; exact hq1
       refine ⟨h1,fun hDN=>heqD.1 ?_⟩
       have ht: (toProf X c).1.2=true := by rw [← hqc]; exact hq.2 ((hspec_assoc ha N).2.2 hDN)
       by_contra hn; exact false_ne_true ((@if_neg _ (Classical.propDecidable _) hn).symm.trans ht)
     · intro h p; let c:=Quotient.mk (prs R) p; let q:=Classical.choose c.exists_rep
       have ha: Associated q.1 p.1:=Quotient.exact (Classical.choose_spec c.exists_rep)
       have heqS: classKaplanskySpectrum q.1 X.1=classKaplanskySpectrum p.1 X.1 :=
        iUnion₂_congr fun M _=>(hspec_assoc ha M).1
       have heqD: classInfHeightSocle q.1 X.1↔classInfHeightSocle p.1 X.1 :=
        or_congr (exists_congr fun M=>and_congr_right fun _=>(hspec_assoc ha M).2)
         (by rw [heqS])
       exact ⟨fun k hk => by
        change k∈classKaplanskySpectrum q.1 X.1
        rw [heqS]; exact (h p.1 p.2).1 ((hspec_assoc ha N).1 ▸ hk),
        fun hDN=>@if_pos _ (Classical.propDecidable _) (heqD.2 ((h p.1 p.2).2 hDN)) Bool true
          false⟩)
    map_rel_iff':=fun {I1 I2} => by
     constructor
     · intro hsub c; obtain ⟨p,rfl⟩:=c.exists_rep
       refine ⟨fun k hk => ?_,fun hd=>((hsub (hpruf_in I1 p hd)) p).2 (gb p.2).2.1.2⟩
       have hk1:=(I1 (Quotient.mk (prs R) p)).2.1 k hk
       exact ((hsub (hcyc_in I1 p hk)) p).1 (by rw [(hcyc_spec p.1 p.2 hk1).1]; rfl)
     · intro hle M hM p; have hc:=hle (Quotient.mk (prs R) p)
       exact ⟨(hM p).1.trans hc.1,hc.2 ∘ (hM p).2⟩ }
 obtain ⟨eDual⟩:=(tensorOrth_galoisConnection R).2.1
 let eSES: GaloisClosedSES.{u} R ≃o (PRp R→LocalUlmLatticeᵒᵈ):=eDual.symm.dual.trans
   (Φ.symm.dual.trans
    { toFun := fun f c => otd (ofDual f c)
      invFun:=fun g=>otd fun c=>ofDual (g c)
      left_inv:=fun _=>rfl
      right_inv:=fun _=>rfl
      map_rel_iff':=Iff.rfl })
 have hpruf_tex:=po1 (R:=R)
 refine ⟨⟨Φ,fun _=>rfl⟩, ⟨eSES⟩, fun I E => ?_⟩
 constructor
 · intro hE p; exact ⟨fun k hk=>(kl (p.1 ^ k) E).1 (hE _ (hcyc_in I p hk)),
    fun hd=>(hpruf_tex p.1 p.2 E).1 (hE _ (hpruf_in I p hd))⟩
 · intro hcond; let 𝒜_at: Set (ModuleCat.{u} Rᵐᵒᵖ) := {M | (∃ (p : {p: R // Irreducible p}) (k: ℕ),
     k∈(I (Quotient.mk (prs R) p)).1.1∧M=crm (R ⧸ isp ({p.1 ^ k} : Set R))) ∨
     (∃ p : {p: R // Irreducible p}, (I (Quotient.mk (prs R) p)).1.2=true∧M=jz p.1)}
   have hE_at: E∈rightOrth 𝒜_at := by
    rintro M (⟨p,k,hk,rfl⟩ | ⟨p,hd,rfl⟩)
    · exact (kl (p.1 ^ k) E).2 ((hcond p).1 k hk)
    · exact (hpruf_tex p.1 p.2 E).2 ((hcond p).2 hd)
   intro N hN
   have hN_at: N∈leftOrth (rightOrth 𝒜_at) := by
    refine ((pid_colimitClosure_holds R 𝒜_at).2.1 N).2 fun p hp => ?_
    let pp : {p: R // Irreducible p} := ⟨p,hp⟩; refine ⟨fun k hk => ?_,fun hDN => ?_⟩
    · have hkI:=(hN pp).1 hk; have hk1:=(I (Quotient.mk (prs R) pp)).2.1 k hkI
      exact mbu (Or.inl ⟨pp,k,hkI,rfl⟩) (by rw [(hcyc_spec p hp hk1).1]; rfl)
    · have hdI:=(hN pp).2 hDN; exact Or.inl ⟨jz p, Or.inr ⟨pp,hdI,rfl⟩, (gb hp).2.1.2⟩
   exact hN_at E hE_at

/-- **Theorem E3 (Order-Theoretic Structure of the Kaplansky-Ulm Galois Lattice)**: the local factor
`LocalUlmLattice` is a complete distributive atomic co-atomic coframe (`x ⊔ ⨅_i y_i = ⨅_i (x ⊔
  y_i)`,
so its dual is a complete Heyting algebra / frame), whose atoms are `({k}, false)` (`k ≥ 1`) and
`(∅, true)` and whose co-atoms are `(ℕ_{≥ 1} \ {k}, true)` (`k ≥ 1`), yet it fails the frame
infinite meet-distributivity law `(∅, true) ⊓ ⨆_{k ≥ 1} ({k}, false) ≠ ⊥` and is not complemented
(hence not a Boolean algebra). -/
theorem localUlmLattice_structure :
    (∀ x y z : LocalUlmLattice, x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z)) ∧
    (∀ (x : LocalUlmLattice) (T : Set LocalUlmLattice),
      x ⊔ sInf T = ⨅ y ∈ T, (x ⊔ y)) ∧
    IsAtomic LocalUlmLattice ∧
    IsCoatomic LocalUlmLattice ∧
    (∀ a : LocalUlmLattice, IsAtom a ↔
      (∃ k : ℕ, 1 ≤ k ∧ a.1 = ({k}, false)) ∨ a.1 = (∅, true)) ∧
    (∀ c : LocalUlmLattice, IsCoatom c ↔
      ∃ k : ℕ, 1 ≤ k ∧ c.1 = ({m : ℕ | 1 ≤ m ∧ m ≠ k}, true)) ∧
    (∃ (x : LocalUlmLattice) (f : ℕ → LocalUlmLattice),
      x ⊓ ⨆ n, f n ≠ ⨆ n, (x ⊓ f n)) ∧
    ¬ ComplementedLattice LocalUlmLattice := by
 have hdist: ∀ x y z: LUL, x ⊓ (y ⊔ z)=(x ⊓ y) ⊔ (x ⊓ z):=fun x y z =>
  sxt (Prod.ext (Set.inter_union_distrib_left _ _ _) (Bool.and_or_distrib_left _ _ _))
 have hcoframe: ∀ (x: LUL) (T: Set LUL),
  x ⊔ sInf T = ⨅ y∈T, (x ⊔ y):=fun x T => by
  refine le_antisymm (le_iInf₂ fun y hy=>sup_le_sup_left (sInf_le hy) x) ⟨?_,?_⟩
  · intro k hk; have hk1: 1 ≤ k:=(⨅ z∈T, (x ⊔ z)).2.1 k hk; by_cases hkx: k∈x.1.1
    · exact Or.inl hkx
    · exact Or.inr ⟨hk1, fun y hy =>
       ((iInf₂_le (f:=fun z _=>x ⊔ z) y hy).1 hk).resolve_left hkx⟩
  · intro hd; by_cases hdx: x.1.2=true
    · exact Bool.or_eq_true_iff.2 (Or.inl hdx)
    · refine Bool.or_eq_true_iff.2 (Or.inr (if_pos fun y hy => ?_))
      exact (Bool.or_eq_true_iff.1 ((iInf₂_le (f:=fun z _=>x ⊔ z) y hy).2 hd)).resolve_left hdx
 let atFin: ∀ (k: ℕ), 1 ≤ k→LocalUlmLattice:=fun k hk =>
  ⟨({k},false),fun m hm=>hm ▸ hk,fun h=>(h (Set.finite_singleton k)).elim⟩
 let atDiv: LocalUlmLattice:=⟨(∅,true),fun _ h=>h.elim,fun _=>rfl⟩
 let coat: ∀ (k: ℕ), 1 ≤ k→LocalUlmLattice:=fun k _ =>
  ⟨({m: ℕ | 1 ≤ m∧m ≠ k},true),fun _ hm=>hm.1,fun _=>rfl⟩
 have hatom_iff: ∀ a: LUL, IsAtom a ↔
  (∃ k: ℕ, 1 ≤ k∧a.1=({k},false))∨a.1=(∅,true):=fun a => by
  constructor
  · intro ha; by_cases hS: a.1.1.Nonempty
    · obtain ⟨k,hk⟩:=hS; have hk1:=a.2.1 k hk
      have hle: atFin k hk1 ≤ a:=⟨s1s.2 hk,fun h=>(false_ne_true h).elim⟩
      have hne: atFin k hk1 ≠ ⊥ := fun h=>Set.singleton_ne_empty k (congrArg (fun z: LUL=>z.1.1) h)
      have heq:=(ha.le_iff.1 hle).resolve_left hne; exact Or.inl ⟨k,hk1,congrArg sbv heq.symm⟩
    · have hSe: a.1.1 = ∅ := Set.not_nonempty_iff_eq_empty.1 hS
      cases hd: a.1.2
      · exact (ha.1 (sxt (Prod.ext hSe hd))).elim
      · exact Or.inr (Prod.ext hSe hd)
  · rintro (⟨k,hk1,ha⟩ | ha)
    · have haS: a.1.1 = {k} := congrArg Prod.fst ha; have had: a.1.2=false:=congrArg Prod.snd ha
      refine ⟨fun h=>Set.singleton_ne_empty k
       (haS.symm.trans (congrArg (fun z: LUL=>z.1.1) h)), fun b hba => ?_⟩
      obtain ⟨hle,hne⟩:=lt_iff_le_and_ne.1 hba; have hsub: b.1.1 ⊆ {k} := haS ▸ hle.1
      have hbf: b.1.2=false := by
       cases hbd: b.1.2; · rfl
       · exact Bool.noConfusion (had.symm.trans (hle.2 hbd))
      have hbn: k ∉ b.1.1:=fun hkb=>hne (sxt (Prod.ext
       ((ssa hsub (s1s.2 hkb)).trans haS.symm)
       (hbf.trans had.symm)))
      exact sxt (Prod.ext (Set.eq_empty_iff_forall_notMem.2 fun m hm =>
       hbn ((hsub hm: m=k) ▸ hm)) hbf)
    · have haS: a.1.1 = ∅ := congrArg Prod.fst ha; have had: a.1.2=true:=congrArg Prod.snd ha
      refine ⟨fun h=>false_ne_true
       ((congrArg (fun z: LUL=>z.1.2) h).symm.trans had), fun b hba => ?_⟩
      obtain ⟨hle,hne⟩:=lt_iff_le_and_ne.1 hba; have hbS: b.1.1 = ∅ := ssa (haS ▸ hle.1) (esb _)
      cases hbd: b.1.2
      · exact sxt (Prod.ext hbS hbd)
      · exact (hne (sxt (Prod.ext (hbS.trans haS.symm) (hbd.trans had.symm)))).elim
 have hcoatom_iff: ∀ c: LUL, IsCoatom c ↔
  ∃ k: ℕ, 1 ≤ k∧c.1=({m: ℕ | 1 ≤ m∧m ≠ k},true):=fun c => by
  constructor
  · intro hc
    have hex: ∃ k: ℕ, 1 ≤ k∧k ∉ c.1.1 := by
     by_contra hall; push Not at hall
     have hSe: c.1.1 = {m: ℕ | 1 ≤ m} := ssa c.2.1 hall
     have hinf: c.1.1.Infinite := by rw [hSe]; exact (Ici_infinite (1: ℕ))
     exact hc.1 (sxt (Prod.ext hSe (c.2.2 hinf)))
    obtain ⟨k,hk1,hkn⟩:=hex
    have hle: c ≤ coat k hk1:=⟨fun m hm=>⟨c.2.1 m hm,fun h=>hkn (h ▸ hm)⟩, fun _=>rfl⟩
    have hne: coat k hk1 ≠ ⊤ := fun h => by
     have hmem: k∈(coat k hk1).1.1 := by rw [congrArg (fun z: LUL=>z.1.1) h]; exact hk1
     exact hmem.2 rfl
    have heq: coat k hk1=c:=(hc.le_iff.1 hle).resolve_left hne; exact ⟨k,hk1,congrArg sbv heq.symm⟩
  · rintro ⟨k,hk1,hc⟩; have hcS: c.1.1 = {m: ℕ | 1 ≤ m∧m ≠ k} := congrArg Prod.fst hc
    have hcd: c.1.2=true:=congrArg Prod.snd hc; refine ⟨fun h => ?_,fun b hcb => ?_⟩
    · have hmem: k∈c.1.1 := by
       rw [congrArg (fun z: LUL=>z.1.1) h]; exact hk1
      rw [hcS] at hmem; exact hmem.2 rfl
    · obtain ⟨hle,hne⟩:=lt_iff_le_and_ne.1 hcb; have hbt: b.1.2=true:=hle.2 hcd
      have hkb: k∈b.1.1 := by
       by_contra hkn; exact hne (sxt (Prod.ext (hcS.trans (ssa
        (hcS ▸ hle.1) fun m hm=>⟨b.2.1 m hm,fun h=>hkn (h ▸ hm)⟩))
        (hcd.trans hbt.symm)))
      refine sxt (Prod.ext (ssa b.2.1 fun m hm => ?_) hbt)
      by_cases hmk: m=k
      · exact hmk ▸ hkb
      · exact hle.1 (hcS.symm ▸ ⟨hm,hmk⟩)
 have hatomic: IsAtomic LocalUlmLattice:=⟨fun b => by
   by_cases hb: b = ⊥
   · exact Or.inl hb
   · right
     by_cases hS: b.1.1.Nonempty
     · obtain ⟨k,hk⟩:=hS; exact ⟨atFin k (b.2.1 k hk), (hatom_iff _).2 (Or.inl ⟨k,b.2.1 k hk,rfl⟩),
        s1s.2 hk, fun h=>(false_ne_true h).elim⟩
     · have hSe:=Set.not_nonempty_iff_eq_empty.1 hS
       have hbt: b.1.2=true := by
        cases hd: b.1.2
        · exact (hb (sxt (Prod.ext hSe hd))).elim
        · rfl
       exact ⟨atDiv,(hatom_iff _).2 (Or.inr rfl),esb _,fun _=>hbt⟩⟩
 have hcoatomic: IsCoatomic LocalUlmLattice:=⟨fun b => by
   by_cases hb: b = ⊤
   · exact Or.inl hb
   · right
     have hex: ∃ k: ℕ, 1 ≤ k∧k ∉ b.1.1 := by
      by_contra hall; push Not at hall
      have hSe: b.1.1 = {m: ℕ | 1 ≤ m} := ssa b.2.1 hall
      exact hb (sxt (Prod.ext hSe (b.2.2 (hSe ▸ Ici_infinite 1))))
     obtain ⟨k,hk1,hkn⟩:=hex; exact ⟨coat k hk1, (hcoatom_iff _).2 ⟨k,hk1,rfl⟩,
      fun m hm=>⟨b.2.1 m hm,fun h=>hkn (h ▸ hm)⟩, fun _=>rfl⟩⟩
 let f: ℕ→LocalUlmLattice:=fun n=>atFin (n+1) (Nat.succ_pos n)
 have hnot_frame: atDiv ⊓ (⨆ n,f n) ≠ ⨆ n, (atDiv ⊓ f n) := by
  have hsup_t: (⨆ n,f n).1.2=true := by
   refine (⨆ n,f n).2.2 ((Ici_infinite (1: ℕ)).mono fun m hm => ?_)
   have hle: f (m - 1) ≤ ⨆ n, f n:=le_iSup f (m - 1); have hm1: 1 ≤ m:=hm
   exact hle.1 (show m=m - 1+1 by omega)
  have hlhs: (atDiv ⊓ ⨆ n,f n).1.2=true:=Bool.and_eq_true_iff.2 ⟨rfl,hsup_t⟩
  have hbot: ∀ n: ℕ, atDiv ⊓ f n = ⊥ := fun n=>sxt (Prod.ext (Set.empty_inter _) rfl)
  simp_rw [hbot,iSup_bot]; intro heq; have:=congrArg (fun z: LUL=>z.1.2) heq
  rw [hlhs] at this; exact false_ne_true this.symm
 have hnot_compl: ¬ ComplementedLattice LocalUlmLattice:=fun hc => by
  obtain ⟨y,hy⟩:=hc.exists_isCompl atDiv; have hsup: atDiv ⊔ y = ⊤ := hy.sup_eq_top
  have hinf: atDiv ⊓ y = ⊥ := hy.inf_eq_bot
  have hyS: y.1.1 = {m: ℕ | 1 ≤ m} := by
   have h1: (∅ : Set ℕ) ∪ y.1.1 = {m: ℕ | 1 ≤ m} := congrArg (fun z: LUL=>z.1.1) hsup
   rwa [Set.empty_union] at h1
  have hyt: y.1.2=true:=y.2.2 (hyS ▸ Ici_infinite 1)
  have: (true && y.1.2)=false:=congrArg (fun z: LUL=>z.1.2) hinf
  rw [hyt] at this; exact false_ne_true this.symm
 exact ⟨hdist, hcoframe, hatomic, hcoatomic, hatom_iff, hcoatom_iff,
  ⟨atDiv,f,hnot_frame⟩, hnot_compl⟩

/-! ### Theorem F1 & F2: Finite Boolean Galois lattice over `ℤ/nℤ` and von Neumann regular collapse
  -/

/-- Index type of nontrivial prime-power Kaplansky coordinates over `ZMod n`: pairs `(p, j)` with
`p ∈ n.primeFactors` and `j : Fin (n.factorization p - 1)` (representing `k = j + 1 ∈ [1, e_p -
  1]`). -/
def ZModGaloisCoord (n : ℕ) : Type :=
  Σ p : n.primeFactors, Fin (n.factorization p.1 - 1)
open Mathoverflow424900 renaming ZModGaloisCoord -> ZGC
private def gl (n : ℕ) (A : Type) [AddCommGroup A] : AddSubgroup A where
 carrier := {x | ∃ y: A, n•y=x}
 add_mem':=fun ⟨y1,h₁⟩ ⟨y2,h₂⟩=>⟨y1+y2,by rw [smul_add,h₁,h₂]⟩
 zero_mem':=⟨0,smul_zero n⟩
 neg_mem':=fun ⟨y,h⟩=>⟨-y,by rw [smul_neg,h]⟩
private def gm (n : ℕ) [NeZero n] (A : Type) [AddCommGroup A] :
 Bx.{0} (Module (ZMod n)ᵐᵒᵖ (A ⧸ gl n A)) := ⟨{
 smul:=fun r q =>agl (gl n A) ((agk (gl n A)).comp
   (amk (fun x: A=>(unop r).val•x) (smul_add _)))
  (fun _ ⟨y,hy⟩=>(eq_zero_iff _).2 ⟨(unop r).val•y, by
    change n•((unop r).val•y)=(unop r).val•_; rw [← hy,smul_comm]⟩) q
 one_smul:=fun q => by
  obtain ⟨x,rfl⟩:=ags q; by_cases hn1: n=1
  · subst hn1
    have h10: agm (s:=gl 1 A) ((1: ZMod 1).val•x)=0 := by
     rw [show (1: ZMod 1).val=0 from rfl,zero_smul]; rfl
    exact h10.trans ((eq_zero_iff x).2 (show x∈gl 1 A from ⟨x,one_smul ℕ x⟩)).symm
  · have hn0: n ≠ 0:=NeZero.ne n; have: Fact (1 < n):=⟨by omega⟩
    exact congrArg (agm (s:=gl n A))
     (by change (1: ZMod n).val•x=x; rw [val_one,one_smul])
 mul_smul:=fun r s q => by
  obtain ⟨x,rfl⟩:=ags q; change agm ((unop s*unop r).val•x) =
   agm ((unop r).val•((unop s).val•x))
  rw [← mul_smul,mul_comm (unop r).val,val_mul]; symm; rw [eq_iff_sub_mem]
  let ab:=(unop s).val*(unop r).val
  exact ⟨(ab / n)•x, by
   rw [← mul_smul]; exact eq_sub_of_add_eq ((add_smul (n*(ab / n)) (ab % n) x).symm.trans
    (congrArg (· • x) (div_add_mod ab n)))⟩
 smul_zero:=fun r =>congrArg (agm (s:=gl n A)) (smul_zero (unop r).val)
 smul_add:=fun r q1 q2 => by
  obtain ⟨x1,rfl⟩:=ags q1; obtain ⟨x₂,rfl⟩:=ags q2
  exact congrArg (agm (s:=gl n A)) (smul_add _ x1 x₂)
 add_smul:=fun r s q => by
  obtain ⟨x,rfl⟩:=ags q; change agm ((unop r+unop s).val•x) =
   agm ((unop r).val•x+(unop s).val•x)
  rw [← add_smul,val_add]; symm; rw [eq_iff_sub_mem]; let ab:=(unop r).val+(unop s).val
  exact ⟨(ab / n)•x, by
   rw [← mul_smul]; exact eq_sub_of_add_eq ((add_smul (n*(ab / n)) (ab % n) x).symm.trans
    (congrArg (· • x) (div_add_mod ab n)))⟩
 zero_smul:=fun q => by
  obtain ⟨x,rfl⟩:=ags q; exact congrArg (agm (s:=gl n A))
   (by change (0: ZMod n).val•x=0; rw [val_zero,zero_smul]) }⟩
private def gn (n : ℕ) [NeZero n] (A : Type) [AddCommGroup A] :
 ModuleCat.{0} (ZMod n)ᵐᵒᵖ :=
 letI:=(gm n A).v
 mco (ZMod n)ᵐᵒᵖ (A ⧸ gl n A)
private def go (n : ℕ) [NeZero n] {A B : Type} [AddCommGroup A] [AddCommGroup B]
 (f : A →+ B) : gn n A ⟶ gn n B :=
 letI:=(gm n A).v; letI:=(gm n B).v
 moh (X:=gn n A) (Y:=gn n B)
  { toFun := QuotientAddGroup.map (gl n A) (gl n B) f
     fun _ ⟨y,hy⟩=>show f _∈gl n B from ⟨f y,by rw [← hy,map_nsmul]⟩
    map_add':=map_add _
    map_smul':=fun r q => by
     obtain ⟨x,rfl⟩:=ags q
     exact congrArg (agm (s:=gl n B)) (map_nsmul f (unop r).val x) }
private def gp (n : ℕ) [NeZero n] : ModuleCat.{0} ℤᵐᵒᵖ ⥤ ModuleCat.{0} (ZMod n)ᵐᵒᵖ where
 obj X:=gn n ↥X
 map f:=go n f.hom.toAddMonoidHom
 map_id X:=mhe <| lxt fun q => by obtain ⟨_,rfl⟩:=ags q; rfl
 map_comp _ _:=mhe <| lxt fun q => by obtain ⟨_,rfl⟩:=ags q; rfl
private lemma gq (n : ℕ) [NeZero n] {A : Type} [AddCommGroup A]
 (M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ) (f : A →+ ↥M) :
 ∃ g : gn n A ⟶ M, ∀ x : A, g.hom (agm x) = f x := by
 have hn0: ∀ y: ↥M, n•y=0:=fun y => by
  rw [← Nat.cast_smul_eq_nsmul (R:=(ZMod n)ᵐᵒᵖ)]
  have h0: ((n: ℕ): (ZMod n)ᵐᵒᵖ)=0:=unj (nzs n); rw [h0,zero_smul]
 have hr: ∀ r: (ZMod n)ᵐᵒᵖ, r=((unop r).val: (ZMod n)ᵐᵒᵖ):=fun r=>unj (nzv _).symm
 let _: Module (ZMod n)ᵐᵒᵖ (A ⧸ gl n A):=(gm n A).v; let g0: A ⧸ gl n A →+ ↥M:=agl (gl n A) f
  fun a ⟨y,hy⟩=>show f a=0 by rw [← hy,map_nsmul,hn0]
 refine ⟨moh (X:=gn n A)
  { toFun := g0, map_add' := g0.map_add
    map_smul':=fun r q=>by
     obtain ⟨x,rfl⟩:=ags q
     exact (map_nsmul f (unop r).val x).trans (show (unop r).val•f x=r•f x by
       conv_rhs=>rw [hr r,Nat.cast_smul_eq_nsmul]) },
  fun _=>rfl⟩
private lemma gr (n : ℕ) [NeZero n] (A9 : Set (ModuleCat.{0} (ZMod n)ᵐᵒᵖ)) :
 (∀ M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ, Nonempty ((gp n).obj (crm ↥M) ≅ M)) ∧
  ICS {X : ModuleCat.{0} ℤᵐᵒᵖ | (gp n).obj X ∈ colimitClosure A9} := by
 have hcl:=(hsp (R:=ZMod n)).2.2 A9
 have htoZ: ∀ M: ModuleCat.{0} (ZMod n)ᵐᵒᵖ, Nonempty ((gp n).obj (crm ↥M) ≅ M):=fun M => by
   obtain ⟨g,hg⟩:=gq n M (AddMonoidHom.id ↥M)
   refine ⟨(obij g.hom ⟨fun q1 q2 h => ?_,fun x=>⟨agm x,hg x⟩⟩).toModuleIso⟩
   obtain ⟨x1,rfl⟩:=ags q1; obtain ⟨x₂,rfl⟩:=ags q2
   exact congrArg (agm (s:=gl n ↥M)) ((hg x1).symm.trans (h.trans (hg x₂)))
 refine ⟨htoZ, fun _ _ hX ⟨e⟩=>hcl.2.1.1 hX ⟨(gp n).mapIso e⟩,
  fun ι F hF c ⟨hc⟩ => ?_, fun J _ _ F hF c ⟨hc⟩ => ?_,
  fun _ _ i r hir hX=>hcl.2.1.2.2.2.1 ((gp n).map i) ((gp n).map r)
   (by rw [← (gp n).map_comp,hir,(gp n).map_id]) hX,
  ⟨rrm ℤ,?_,ze ℤ⟩⟩
 · classical
   let e₀:=cpu (zj F) hc; let G : ι → ModuleCat.{0} (ZMod n)ᵐᵒᵖ := fun i=>(gp n).obj (F i)
   let DS: ModuleCat.{0} (ZMod n)ᵐᵒᵖ := mco (ZMod n)ᵐᵒᵖ (⨁ i,↥(G i))
   let DF: ModuleCat.{0} ℤᵐᵒᵖ := mco ℤᵐᵒᵖ (⨁ i,↥(F i))
   let pF: ∀ i: ι, ↥(G i) →ₗ[(ZMod n)ᵐᵒᵖ] ↥((gp n).obj DF):=fun i =>
    (go n (lof ℤᵐᵒᵖ ι (fun j=>↥(F j)) i).toAddMonoidHom).hom
   let ph: DS ⟶ (gp n).obj DF:=moh (Y:=(gp n).obj DF) (toModule (ZMod n)ᵐᵒᵖ ι _ pF)
   let sF: ∀ i: ι, ↥(F i) →+ ↥DS:=fun i =>
    (lof (ZMod n)ᵐᵒᵖ ι (fun j=>↥(G j)) i).toAddMonoidHom.comp (agk (gl n ↥(F i)))
   let s8: (⨁ i, ↥(F i)) →+ ↥DS:=toAddMonoid sF; obtain ⟨ps,hps⟩:=gq n DS s8
   have hli: ∀ z: ↥DS, ps.hom (ph.hom z)=z:=fun z =>
    dio z ((congrArg ps.hom ph.hom.map_zero).trans ps.hom.map_zero) (fun i q=>by
      obtain ⟨x,rfl⟩:=ags q
      exact (congrArg ps.hom (zh pF i (agm x))).trans ((hps _).trans
        (show s8 (DirectSum.of (fun j=>↥(F j)) i x)=_ from tao sF i x)))
     (fun a b ha hb=>((congrArg ps.hom (ph.hom.map_add a b)).trans
      (ps.hom.map_add _ _)).trans (congrArg₂ (· + ·) ha hb))
   have hri: ∀ q: ↥((gp n).obj DF), ph.hom (ps.hom q)=q:=fun q=>by
    obtain ⟨x,rfl⟩:=ags q; refine (congrArg ph.hom (hps x)).trans ?_
    exact dio x ((congrArg ph.hom s8.map_zero).trans ph.hom.map_zero)
     (fun i y=>(congrArg ph.hom (tao sF i y)).trans (zh pF i (agm y)))
     (fun a b ha hb=>((congrArg ph.hom (s8.map_add a b)).trans
      (ph.hom.map_add _ _)).trans (congrArg₂ (· + ·) ha hb))
   let isoDS: DS ≅ (gp n).obj DF :=
    { hom := ph, inv := ps
      hom_inv_id:=mhe (lxt hli)
      inv_hom_id:=mhe (lxt hri) }
   exact hcl.2.1.1 (zs hcl.2.1 G hF) ⟨isoDS ≪≫ (gp n).mapIso e₀⟩
 · let e₀:=cpu
    (fci.{0,0} F) hc
   let G: J ⥤ ModuleCat.{0} (ZMod n)ᵐᵒᵖ := F ⋙ gp n; let CG:=fcl.{0, 0} G; let CF:=fcl.{0, 0} F
   let ph: CG ⟶ (gp n).obj CF:=fcd.{0, 0} G ((gp n).mapCocone (fcc.{0,0} F)); let cocZ: Cocone F :=
    { pt := crm (R := ℤ) ↥CG
      ι := { app := fun j =>
              let ιj:=(fcm.{0,0} G j).hom.toAddMonoidHom.comp
               (agk (gl n ↥(F.obj j)))
              moh (Y:=crm (R:=ℤ) ↥CG)
               { toFun := ιj, map_add' := ιj.map_add
                 map_smul':=fun z x=>by
                  have hzx: z•x=(unop z)•x := by
                   rw [← Int.cast_smul_eq_zsmul (R:=ℤᵐᵒᵖ)]; exact congrArg (· • x) (unj
                     rfl)
                  change ιj (z•x)=(unop z) • ιj x; rw [hzx,map_zsmul] }
             naturality:=fun a _ u=>mhe <| lxt fun x =>
              dcf (congrArg mhh ((fcc.{0,0} G).w u)) (agm x) } }
   let dZ:=fcd.{0, 0} F cocZ; obtain ⟨ps,hps⟩:=gq n CG dZ.hom.toAddMonoidHom
   let isoFC: CG ≅ (gp n).obj CF :=
    { hom := ph, inv := ps
      hom_inv_id:=mhe <| lxt fun z=>by
       obtain ⟨j,q,rfl⟩:=fms G z; obtain ⟨x,rfl⟩:=ags q
       change ps.hom (ph.hom (fmk G ⟨j,agm x⟩))=_
       have h1: ph.hom (fmk G ⟨j,agm x⟩) =
        agm (fmk F ⟨j,x⟩) :=
        dcf (congrArg mhh (fid.{0,0} G _ j)) (agm x)
       exact ((congrArg ps.hom h1).trans (hps (fmk F ⟨j,x⟩))).trans
        (dcf (congrArg mhh (fid.{0,0} F cocZ j)) x)
      inv_hom_id:=mhe <| lxt fun q=>by
       obtain ⟨y,rfl⟩:=ags q; obtain ⟨j,x,rfl⟩:=fms F y
       refine (congrArg ph.hom (hps (fmk F ⟨j,x⟩))).trans ?_
       have h1: dZ.hom (fmk F ⟨j,x⟩) =
        fmk G ⟨j,agm x⟩ :=
        dcf (congrArg mhh (fid.{0,0} F cocZ j)) x
       exact (congrArg ph.hom h1).trans (dcf (congrArg mhh
        (fid.{0,0} G _ j)) (agm x)) }
   exact hcl.2.1.1 (hcl.2.1.2.2.1 J G hF (fcc.{0,0} G) ⟨fci.{0,0} G⟩) ⟨isoFC ≪≫ (gp n).mapIso e₀⟩
 · have hR:=((hsp (R:=ZMod n)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
   obtain ⟨g,hg⟩:=gq n (rrm (ZMod n)) (castAddHom (ZMod n))
   refine hcl.2.1.1 hR ⟨(obij g.hom ⟨(injective_iff_map_eq_zero _).2 fun q hq => ?_,
     fun (r: ZMod n)=>⟨agm (r.val: ℤ), (hg (r.val: ℤ)).trans (by
       change ((r.val: ℤ): ZMod n)=r; rw [cast_natCast,nzv])⟩⟩).symm.toModuleIso⟩
   obtain ⟨z,rfl⟩:=ags q; obtain ⟨t,rfl⟩:=(izz z n).1 ((hg z).symm.trans hq)
   exact (eq_zero_iff _).2 ⟨t,by change (n: ℕ)•t=(n: ℤ)*t; rw [nsmul_eq_mul]⟩

private def zm0 {n : ℕ} (M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ) : ModuleCat.{0} ℤᵐᵒᵖ := crm (R := ℤ) M
private def zm1 (n : ℕ) (M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ) : Set (ZGC n) :=
 {c | (c.2.1+1) ∈ kaplanskySpectrum (c.1.1: ℤ) (zm0 M)}
private def zm2 (n : ℕ) (m : ℕ) (hmn : m ∣ n) : ModuleCat.{0} (ZMod n)ᵐᵒᵖ :=
 letI: Module (ZMod n) (ZMod m):=mco0 (ZMod m) (castHom hmn (ZMod m)); crm (R:=ZMod n) (ZMod m)
private lemma zm3 (n : ℕ) [NeZero n] (c : ZGC n) :
 c.1.1 ^ (c.2.1+1) ∣ n ∧ c.1.1 ^ (c.2.1+2) ∣ n := by
 have hle: c.2.1+2 ≤ n.factorization c.1.1 := by have:=c.2.2; omega
 have hmax: c.1.1 ^ n.factorization c.1.1 ∣ n:=ordProj_dvd n c.1.1
 exact ⟨dvd_trans (pow_dvd_pow c.1.1 (by omega)) hmax,dvd_trans (pow_dvd_pow c.1.1 hle) hmax⟩
private lemma zm4 (n : ℕ) (M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ) (x : M) : (n : ℕ) • x = 0 := by
 rw [← Nat.cast_smul_eq_nsmul (ZMod n)ᵐᵒᵖ,CharP.cast_eq_zero,zero_smul]
private def zm5 (n : ℕ) [NeZero n] (X : ModuleCat.{0} ℤᵐᵒᵖ) (hX : ∀ x : X, (n : ℕ) • x = 0) :
 Bx.{0} (Module (ZMod n)ᵐᵒᵖ ↥X) := ⟨
 { smul := fun r x => (unop r).val • x
   one_smul:=fun x => by
    by_cases hn1: n=1
    · subst hn1; change (1: ZMod 1).val•x=x; rw [show (1: ZMod 1).val=0 from rfl,zero_smul]
      simpa using (hX x).symm
    · have:=NeZero.ne n; have: Fact (1 < n):=⟨by omega⟩
      change (1: ZMod n).val•x=x; rw [val_one,one_smul]
   mul_smul:=fun r s x => by
    change ((unop s*unop r).val)•x=(unop r).val•((unop s).val•x)
    rw [← mul_smul,mul_comm (unop r).val,val_mul]
    have hdm:=div_add_mod ((unop s).val*(unop r).val) n
    conv_rhs=>rw [← hdm,add_smul,mul_comm n,mul_smul,hX,smul_zero,zero_add]
   smul_zero:=fun r=>smul_zero (unop r).val
   smul_add:=fun r a b=>smul_add (unop r).val a b
   add_smul:=fun r s x => by
    change (unop r+unop s).val•x=(unop r).val•x+(unop s).val•x
    rw [← add_smul,val_add]; have hdm:=div_add_mod ((unop r).val+(unop s).val) n
    conv_rhs=>rw [← hdm,add_smul,mul_comm n,mul_smul,hX,smul_zero,zero_add]
   zero_smul:=fun x => by change (0: ZMod n).val•x=0; rw [val_zero,zero_smul] }⟩
private def zm6 (n : ℕ) [NeZero n] (X : ModuleCat.{0} ℤᵐᵒᵖ) (hX : ∀ x : X, (n : ℕ) • x = 0) :
 ModuleCat.{0} (ZMod n)ᵐᵒᵖ := @mco (ZMod n)ᵐᵒᵖ _ ↥X _ (zm5 n X hX).v
private lemma zm7 (n : ℕ) [NeZero n] (M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ) :
 Nonempty (zm6 n (zm0 M) (zm4 n M) ≅ M) :=
 let inst:=(zm5 n (zm0 M) (zm4 n M)).v
 ⟨@LinearEquiv.toModuleIso (ZMod n)ᵐᵒᵖ _ ↥(zm0 M) ↥M _ _ inst M.isModule
  (@LinearEquiv.mk (ZMod n)ᵐᵒᵖ (ZMod n)ᵐᵒᵖ _ _ (RingHom.id (ZMod n)ᵐᵒᵖ) (RingHom.id (ZMod n)ᵐᵒᵖ) _
    _ ↥(zm0 M) ↥M _ _ inst
    M.isModule
   (@LinearMap.mk (ZMod n)ᵐᵒᵖ (ZMod n)ᵐᵒᵖ _ _ (RingHom.id (ZMod n)ᵐᵒᵖ) ↥(zm0 M) ↥M _ _ inst
     M.isModule
    { toFun:=fun x: ↥M=>x, map_add':=fun _ _=>rfl }
    fun r (x: ↥M)=>by
     have hr: r=((unop r).val: (ZMod n)ᵐᵒᵖ):=unj (nzv (unop r)).symm
     change (unop r).val•x=r•x; conv_rhs=>rw [hr,Nat.cast_smul_eq_nsmul])
   (fun x: ↥M=>x) (fun _=>rfl) (fun _=>rfl))⟩
private def zm8 (n : ℕ) [NeZero n] {X Y : ModuleCat.{0} ℤᵐᵒᵖ} (hX : ∀ x : X, (n : ℕ) • x = 0)
 (hY : ∀ y : Y, (n : ℕ) • y = 0) (f : X ⟶ Y) : zm6 n X hX ⟶ zm6 n Y hY :=
 @moh (ZMod n)ᵐᵒᵖ _ ↥X ↥Y _ (zm5 n X hX).v _ (zm5 n Y hY).v
  (@LinearMap.mk (ZMod n)ᵐᵒᵖ (ZMod n)ᵐᵒᵖ _ _ (RingHom.id (ZMod n)ᵐᵒᵖ) ↥X ↥Y _ _
   (zm5 n X hX).v (zm5 n Y hY).v
   { toFun:=fun x: ↥X=>f.hom x, map_add':=f.hom.map_add }
   fun r (x: ↥X)=>map_nsmul f.hom (unop r).val x)
private lemma zm9 (n : ℕ) [NeZero n] : ∀ c : ZGC n, ∃ Ec : LeftShortExact.{0} (ZMod n),
 ∀ M : ModuleCat.{0} (ZMod n)ᵐᵒᵖ, TensorExact M Ec ↔ c ∉ zm1 n M := by
 intro c; let p:=c.1.1; have hp: p.Prime:=(mpf.1 c.1.2).1; let k:=c.2.1+1
 obtain ⟨hd1,hd2⟩:=zm3 n c; let Ik: ℕ→Ideal (ZMod n):=fun t=>isp ({((p: ZMod n) ^ t)} : Set (ZMod
   n))
 let f: mco (ZMod n) (ZMod n ⧸ Ik k) ⟶ mco (ZMod n) ((ZMod n ⧸ Ik (k+1)) × (ZMod n ⧸ Ik (k - 1))) :=
  moh (Submodule.liftQ (Ik k)
   { toFun := fun r => (qmk _ ((p : ZMod n) * r), qmk _ r)
     map_add':=fun a b=>by simp [mul_add]
     map_smul':=fun s r=>Prod.ext
      (by change qmk _ ((p: ZMod n)*(s*r))=qmk _ (s*((p: ZMod n)*r)); congr 1; ring) rfl }
   (fun r hr=>by
    obtain ⟨t,rfl⟩:=mss.1 hr; exact Prod.ext (qez.2 (mss.2
      ⟨t,by simp only [k,pow_succ',mul_assoc]⟩))
     (qez.2 (mss.2
      ⟨(p: ZMod n)*t,by rw [show (p: ZMod n) ^ k=(p: ZMod n) ^ (k - 1)*p by
       simp [k,pow_succ]]; ring⟩))))
 have hfinj: Injective f := by
  rw [injective_iff_map_eq_zero]; intro q hq; obtain ⟨r,rfl⟩:=qms q
  obtain ⟨t,ht⟩:=mss.1 (qez.1 (congrArg Prod.fst hq))
  have hdvdZ: (n: ℤ)∣(p*r.val: ℤ) - (p ^ (k+1)*t.val: ℤ) := by
   apply (izz _ n).1
   push_cast; rw [nzv,nzv,← ht,sub_self]
  have hpk1Z: ((p ^ (k+1): ℕ): ℤ)∣(p*r.val: ℤ) := by
   have h1: ((p ^ (k+1): ℕ): ℤ)∣(p*r.val: ℤ) - (p ^ (k+1)*t.val: ℤ) :=
    dvd_trans (Int.ofNat_dvd.2 hd2) hdvdZ
   have h2: ((p ^ (k+1): ℕ): ℤ)∣(p ^ (k+1)*t.val: ℤ):=⟨t.val,by push_cast; rfl⟩
   simpa using dvd_add h1 h2
  have hpk_r: p ^ k∣r.val:=(Nat.mul_dvd_mul_iff_left hp.pos).1
   (by rw [← pow_succ']; exact Int.ofNat_dvd.1 (by simpa using hpk1Z))
  obtain ⟨s,hs⟩:=hpk_r; exact qez.2 (mss.2 ⟨(s: ZMod n),by rw [← nzv r,hs]; push_cast; rfl⟩)
 let Ec:=qv f hfinj; refine ⟨Ec,fun M => ?_⟩
 rw [txi]; obtain ⟨eA,heA⟩:=jt M ((p: ZMod n) ^ k); obtain ⟨eB₁,heB₁⟩:=jt M ((p: ZMod n) ^ (k+1))
 obtain ⟨eB₂,heB₂⟩:=jt M ((p: ZMod n) ^ (k - 1)); have hsmul_eq: ∀ (m: ℕ) (x: M), op ((p: ZMod n) ^
   m)•x =
   @HSMul.hSMul ℤᵐᵒᵖ _ _ (@instHSMul _ _ (zm0 M).isModule.toSMul)
    (op ((p: ℤ) ^ m)) x:=fun m x=>by
  have hpr: op ((p: ZMod n) ^ m)=((p ^ m: ℕ): (ZMod n)ᵐᵒᵖ):=unj (by simp)
  have hL: op ((p: ZMod n) ^ m)•x=(p ^ m)•x := by rw [hpr,Nat.cast_smul_eq_nsmul]
  have hR: ((p: ℤ) ^ m)•x=(p ^ m)•x := by rw [← Nat.cast_pow,natCast_zsmul]
  exact hL.trans hR.symm
 have hp_smul: ∀ x: M, op (p: ZMod n)•x =
  @HSMul.hSMul ℤᵐᵒᵖ _ _ (@instHSMul _ _ (zm0 M).isModule.toSMul)
   (op (p: ℤ)) x:=fun x=>by simpa using hsmul_eq 1 x
 let p1:=lfs (ZMod n) (ZMod n ⧸ Ik (k+1)) (ZMod n ⧸ Ik (k - 1))
 let p₂:=lsn (ZMod n) (ZMod n ⧸ Ik (k+1)) (ZMod n ⧸ Ik (k - 1)); constructor
 · intro hinj ⟨_, x, hpx, ⟨y,hy⟩, hnk⟩
   have h1: balancedLTensor M p1 (balancedLTensor M f.hom (balancedTmul (ZMod n) x (qmk _ 1)))=0 :=
    eB₁.injective (by
     let xM: ↥M:=x; have hbt: balancedTmul (ZMod n) (M:=↥M) xM (p1 (f (qmk (Ik k) 1))) =
      balancedTmul (ZMod n) (M:=↥M) (op (p: ZMod n)•xM) (qmk (Ik (k+1)) 1) :=
      (qa (M:=↥M) (N:=ZMod n ⧸ Ik (k+1)) (p: ZMod n) xM (qmk (Ik (k+1)) 1)).symm
     exact (((congrArg eB₁ hbt).trans (heB₁ _)).trans
      (by rw [hp_smul,hpx]; exact Submodule.Quotient.mk_zero _)).trans
      (map_zero eB₁).symm)
   have h2: balancedLTensor M p₂ (balancedLTensor M f.hom (balancedTmul (ZMod n) x (qmk _ 1)))=0 :=
    eB₂.injective (by
     rw [map_zero]; exact (heB₂ x).trans ((sez _).2 ⟨y,(hsmul_eq (k - 1) y).trans hy⟩))
   have hsum: ∀ w, balancedLTensor M (lin (ZMod n) _ _) (balancedLTensor M p1 w) +
    balancedLTensor M (lir (ZMod n) _ _) (balancedLTensor M p₂ w)=w :=
    qi (by simp only [map_zero,add_zero])
     (fun m b => by simp only [qg,← qc]; congr 1
                    exact Prod.ext (add_zero b.1) (zero_add b.2))
     (fun a b ha hb=>by simp only [map_add]; rw [add_add_add_comm,ha,hb])
   have hfz: balancedLTensor M f.hom (balancedTmul (ZMod n) x (qmk _ 1))=0 := by
    rw [← hsum (balancedLTensor M f.hom _),h1,h2,map_zero,map_zero,add_zero]
   have hx0: smk
    (p:=range (lsmul (ZMod n)ᵐᵒᵖ ↥M (op ((p: ZMod n) ^ k)))) x=0 := by
    rw [← heA x]; exact (congrArg eA (hinj (hfz.trans (map_zero _).symm))).trans (map_zero eA)
   obtain ⟨z,hz⟩:=(sez _).1 hx0; exact hnk ⟨z,(hsmul_eq k z).symm.trans hz⟩
 · intro hnot z₁ z2 hz; apply sub_eq_zero.1
   obtain ⟨x,hx⟩:=mkQ_surjective _ (eA (z₁ - z2))
   have hsym: z₁ - z2=balancedTmul (ZMod n) x (qmk (Ik k) 1) :=
    eA.injective (hx.symm.trans (heA x).symm)
   have hfz: balancedLTensor M f.hom (balancedTmul (ZMod n) x (qmk (Ik k) 1))=0 :=
    (congrArg (balancedLTensor M f.hom) hsym.symm).trans
     ((map_sub (balancedLTensor M f.hom) z₁ z2).trans (sub_eq_zero.2 hz))
   have h1: (smk (op (p: ZMod n)•x): M ⧸ range (lsmul (ZMod n)ᵐᵒᵖ M
     (op ((p: ZMod n) ^ (k+1)))))=0 := by
    have h0:=congrArg (fun w=>eB₁ (balancedLTensor M p1 w)) hfz; rw [map_zero,map_zero] at h0
    have hft: p1 (f (qmk (Ik k) 1))=(p: ZMod n)•qmk (Ik (k+1)) 1:=rfl
    change eB₁ (balancedTmul (ZMod n) x (p1 (f (qmk (Ik k) 1))))=0 at h0; rwa [hft,← qa,heB₁] at h0
   have h2: (smk x: M ⧸ range (lsmul (ZMod n)ᵐᵒᵖ M
     (op ((p: ZMod n) ^ (k - 1)))))=0 := by
    have h0:=congrArg (fun w=>eB₂ (balancedLTensor M p₂ w)) hfz
    rw [map_zero,map_zero] at h0; have hft: p₂ (f (qmk (Ik k) 1))=qmk (Ik (k - 1)) 1:=rfl
    change eB₂ (balancedTmul (ZMod n) x (p₂ (f (qmk (Ik k) 1))))=0 at h0; rwa [hft,heB₂] at h0
   obtain ⟨w,hw⟩:=(sez _).1 h1; obtain ⟨y,hy⟩:=(sez _).1 h2; let x': M:=x - op ((p: ZMod n) ^ k)•w
   have hpx': op (p: ZMod n)•x'=0 := by
    have hw': op ((p: ZMod n) ^ (k+1))•w=op (p: ZMod n)•x:=hw; change op (p: ZMod n)•(x - op ((p:
      ZMod n) ^ k)•w)=0
    rw [smul_sub,← hw',← zn,← pow_succ',sub_self]
   have hy': ∃ y₀: M, op ((p: ZMod n) ^ (k - 1))•y₀=x':=⟨y - op (p: ZMod n)•w, by
     have hy0: op ((p: ZMod n) ^ (k - 1))•y=x:=hy
     rw [smul_sub,hy0,← zn,show (p: ZMod n) ^ (k - 1)*p=(p: ZMod n) ^ k by
       cases hk: k with | zero=>omega | succ t=>exact (pow_succ (p: ZMod n) t).symm]⟩
   have hx'k: ∃ z: M, op ((p: ZMod n) ^ k)•z=x' := by
    by_contra hnk; exact hnot ⟨by omega, x', (hp_smul x').symm.trans hpx',
     let ⟨y₀,h0⟩:=hy'; ⟨y₀,(hsmul_eq (k - 1) y₀).symm.trans h0⟩,
     fun ⟨z,h0⟩=>hnk ⟨z,(hsmul_eq k z).trans h0⟩⟩
   obtain ⟨z,hz'⟩:=hx'k
   exact eA.injective ((hx.symm.trans ((sez _).2 ⟨z+w, by
     change op ((p: ZMod n) ^ k)•(z+w)=x
     rw [smul_add,hz']; dsimp [x']; abel⟩)).trans (map_zero eA).symm)
private lemma zma (n : ℕ) [NeZero n] : ∀ (A9 : Set (ModuleCat.{0} (ZMod n)ᵐᵒᵖ))
 (p : n.primeFactors), zm0 (zm2 n (p.1 ^ n.factorization p.1) (ordProj_dvd n p.1)) ∈
  {X : ModuleCat.{0} ℤᵐᵒᵖ | ∀ hX, zm6 n X hX ∈ colimitClosure A9} := by
 intro A9 p hX; have hcl:=(hsp (R:=ZMod n)).2.2 A9
 have hR:=((hsp (R:=ZMod n)).2.1 _ hcl.2.1.1 hcl.2.1.2.1 hcl.2.1.2.2.2.1).1 hcl.2.1.2.2.2.2
 let m:=p.1 ^ n.factorization p.1; have hmd: m ∣ n:=ordProj_dvd n p.1; let q:=n / m
 have hmq: m*q=n:=Nat.mul_div_cancel' hmd; have hp:=(mpf.1 p.2).1
 have hcop: NCp m q:=Nat.Coprime.pow_left _ (hp.coprime_iff_not_dvd.2
   (not_dvd_ordCompl hp (NeZero.ne n)))
 let hm_dvd: m ∣ n:=ordProj_dvd n p.1; have hcrt_ex: ∃ crt: ZMod n ≃+* ZMod m × ZMod q,
  ∀ r: ZMod n, (crt r).1=castHom hm_dvd (ZMod m) r :=
  ⟨(ringEquivCongr hmq.symm).trans (chineseRemainder hcop), fun r=>by
   rw [← nzv r,map_natCast,map_natCast]; rfl⟩
 obtain ⟨crt,hcrt_fst⟩:=hcrt_ex; let M0:=zm0 (zm2 n m hm_dvd); let:=(zm5 n M0 hX).v
 let proj: ↥(rrm (ZMod n)) →ₗ[(ZMod n)ᵐᵒᵖ] ↥M0 :=
  { toFun := fun (r : ZMod n) => ((crt r).1 : ZMod m)
    map_add':=fun a b=>congrArg Prod.fst (map_add crt a b)
    map_smul':=fun s (r: ZMod n)=>by
     change (crt (r*unop s)).1=(unop s).val•(crt r).1
     rw [map_mul,fst_mul,mul_comm,nsmul_eq_mul,hcrt_fst (unop s)]
     conv_lhs=>rw [← nzv (unop s),map_natCast] }
 let sec: ↥M0 →ₗ[(ZMod n)ᵐᵒᵖ] ↥(rrm (ZMod n)) :=
  { toFun := fun (a : ZMod m) => crt.symm (a, 0)
    map_add':=fun (a b: ZMod m)=>by
     have hab: ((a+b, (0: ZMod q)): ZMod m × ZMod q)=(a,0)+(b,0) :=
      Prod.ext rfl (add_zero 0).symm
     exact (congrArg crt.symm hab).trans (map_add crt.symm (a,0) (b,0))
    map_smul':=fun s (a: ZMod m)=>crt.injective (by
     change crt (crt.symm ((unop s).val•a, 0))=crt (crt.symm (a,0)*unop s)
     rw [crt.apply_symm_apply,map_mul,crt.apply_symm_apply]
     refine Prod.ext ?_ (by change (0: ZMod q)=0*_; rw [zero_mul])
     change ((unop s).val•a: ZMod m)=a*(crt (unop s)).1
     rw [nsmul_eq_mul,mul_comm,hcrt_fst (unop s)]; conv_rhs=>rw [← nzv (unop s),map_natCast]) }
 refine hcl.2.1.2.2.2.1 (moh (X:=zm6 n M0 hX) sec)
  (moh (Y:=zm6 n M0 hX) proj) ?_ hR
 refine mhe (lxt fun (a: ZMod m) => ?_)
 change (crt (crt.symm (a,0))).1=a; rw [crt.apply_symm_apply]
private lemma zmb (n : ℕ) [NeZero n] : ∀ (A9 : Set (ModuleCat.{0} (ZMod n)ᵐᵒᵖ)) (c : ZGC n),
 (∃ M ∈ A9, c ∈ zm1 n M) → zm2 n (c.1.1 ^ (c.2.1+1)) (zm3 n c).1 ∈ colimitClosure A9 := by
 intro A9 c ⟨M,hM,hcM⟩; have hcl:=(hsp (R:=ZMod n)).2.2 A9
 have hpZ: Irreducible (c.1.1: ℤ):=Nat.prime_iff_prime_int.1 (mpf.1 c.1.2).1 |>.irreducible
 obtain ⟨i,r,hir⟩:=jv hpZ hcM; let m:=c.1.1 ^ (c.2.1+1)
 let QZ:=crm (R := ℤ) (ℤ ⧸ isp ({((c.1.1: ℤ) ^ (c.2.1+1))} : Set ℤ))
 have hQZ: ∀ q: QZ, (n: ℕ)•q=0:=fun q => by
  obtain ⟨z,rfl⟩:=qms q; obtain ⟨t,ht⟩:=(zm3 n c).1
  exact qez.2 (mss.2 ⟨(t: ℤ)*z, by
    have hnt: (n: ℤ)=(c.1.1: ℤ) ^ (c.2.1+1)*(t: ℤ) := by exact_mod_cast ht
    change (n: ℤ)*z=_; rw [hnt,mul_assoc]⟩)
 have hsumR: zm6 n QZ hQZ∈colimitClosure A9 :=
  hcl.2.1.2.2.2.1 (zm8 n hQZ (zm4 n M) i) (zm8 n (zm4 n M) hQZ r)
   (mhe <| lxt fun (q: ↥QZ)=>dcf (congrArg mhh hir) q)
   (hcl.2.1.1 (hcl.1 hM) ⟨(zm7 n M).some.symm⟩)
 have: NeZero m:=⟨(pow_pos (mpf.1 c.1.2).1.pos (c.2.1+1)).ne'⟩
 let Iq: Ideal ℤ := isp ({((c.1.1: ℤ) ^ (c.2.1+1))} : Set ℤ)
 let liftZm: ℤ ⧸ Iq →+ ZMod m:=agl Iq.toAddSubgroup (castAddHom (ZMod m)) fun z hz => by
   obtain ⟨t,rfl⟩:=mss.1 hz; exact (izz _ m).2 ⟨t,rfl⟩
 let:=(zm5 n QZ hQZ).v; let toZm: ↥QZ →ₗ[(ZMod n)ᵐᵒᵖ] ↥(zm2 n m (zm3 n c).1) :=
  { toFun := fun (q : ℤ ⧸ Iq) => liftZm q
    map_add':=liftZm.map_add
    map_smul':=fun s (q: ℤ ⧸ Iq)=>by
     obtain ⟨z,rfl⟩:=qms q; change ((((unop s).val: ℤ)*z: ℤ): ZMod m) =
      (castHom (zm3 n c).1 (ZMod m) (unop s))*(z: ZMod m)
     push_cast; congr 1
     conv_rhs=>rw [← nzv (unop s),map_natCast] }
 have hbij: Bijective toZm:=⟨by
   rw [injective_iff_map_eq_zero]; intro q hq; obtain ⟨z,rfl⟩:=qms q; obtain ⟨t,ht⟩:=(izz z m).1 hq
   exact qez.2 (mss.2 ⟨t,by simpa [m] using ht⟩),
   fun (a: ZMod m)=>⟨qmk Iq (a.val: ℤ), by
    change ((a.val: ℤ): ZMod m)=a; rw [cast_natCast,nzv]⟩⟩
 exact hcl.2.1.1 hsumR ⟨(obij toZm hbij).toModuleIso⟩
private lemma zmc (n : ℕ) [NeZero n] : ∀ (A9 : Set (ModuleCat.{0} (ZMod n)ᵐᵒᵖ))
 (N : ModuleCat.{0} (ZMod n)ᵐᵒᵖ), zm1 n N ⊆ (⋃ M ∈ A9, zm1 n M) → N ∈ colimitClosure A9 := by
 have hcrt_mem:=zma n; have hatom_mem:=zmb n
 intro A9 N hsub; have hcl:=(hsp (R:=ZMod n)).2.2 A9
 let AZ: Set (ModuleCat.{0} ℤᵐᵒᵖ) := {X | (∃ c: ZGC n, (∃ M∈A9,c∈zm1 n M) ∧
   X=zm0 (zm2 n (c.1.1 ^ (c.2.1+1)) (zm3 n c).1)) ∨
   (∃ p: n.primeFactors, X=zm0 (zm2 n (p.1 ^ n.factorization p.1) (ordProj_dvd n p.1)))}
 have hNZ_bound: ∀ (p: ℤ), Irreducible p→(∀ k∈kaplanskySpectrum p (zm0 N),
   ∃ (p0: n.primeFactors) (k0: ℕ), Associated p (p0.1: ℤ)∧k=k0 ∧
    ∃ (_: 1≤k0), k0≤n.factorization p0.1 ∧
    (∀ _: k0<n.factorization p0.1, (⟨p0,⟨k0 - 1,by omega⟩⟩: ZGC n)∈⋃ M∈A9, zm1 n M)) ∧
  ¬ hasInfHeightSocle p (zm0 N) := by
  intro p hp; have hpnat: p.natAbs.Prime:=Nat.prime_iff_prime_int.2
   ((Int.associated_natAbs p).prime_iff.1 hp.prime)
  have hassoc: Associated p (p.natAbs: ℤ):=Int.associated_natAbs p
  have hdiv_eq: ∀ (m: ℕ) (x: zm0 N), (∃ y: zm0 N, op (p ^ m)•y=x) ↔
    (∃ y: zm0 N, op ((p.natAbs: ℤ) ^ m)•y=x):=fun m x=>by
   obtain ⟨u,hu⟩:=hassoc
   exact ⟨fun ⟨y,hy⟩=>⟨op ((↑u⁻¹: ℤ) ^ m)•y, by
    have h1: (p.natAbs: ℤ)*(↑u⁻¹: ℤ)=p := by rw [← hu,mul_assoc,umi,mul_one]
    rw [← zn,← mul_pow,h1,hy]⟩,
    fun ⟨y,hy⟩=>⟨op ((u: ℤ) ^ m)•y,by rw [← zn,← mul_pow,hu,hy]⟩⟩
  have hsoc_eq: ∀ x: zm0 N, op p•x=0↔op (p.natAbs: ℤ)•x=0:=fun x =>
   ⟨fun h=>by
    obtain ⟨u,hu⟩:=hassoc; rw [← hu,op_mul,mul_smul,h,smul_zero],
    fun h=>by obtain ⟨u,hu⟩:=hassoc.symm; rw [← hu,op_mul,mul_smul,h,smul_zero]⟩
  let e:=n.factorization p.natAbs; have hcop_pe: NCp (p.natAbs) (n / p.natAbs ^ e) :=
   hpnat.coprime_iff_not_dvd.2 (not_dvd_ordCompl hpnat (NeZero.ne n))
  have hpe_kill: ∀ (x: zm0 N), op (p.natAbs: ℤ)•x=0 →
   (∃ y: zm0 N, op ((p.natAbs: ℤ) ^ e)•y=x)→x=0 := by
   intro x hpx ⟨y,hy⟩; have hny: (n: ℕ)•(y: N)=0:=zm4 n N y
   have hfact: p.natAbs ^ e*(n / p.natAbs ^ e)=n :=
    Nat.mul_div_cancel' (ordProj_dvd n p.natAbs)
   have hqx: ((n / p.natAbs ^ e: ℕ): ℤ)•(x: N)=0 := by
    have: op ((p.natAbs: ℤ) ^ e)•(y: zm0 N)=(p.natAbs ^ e: ℕ)•(y: N) := by
     change ((p.natAbs: ℤ) ^ e)•(y: N)=_; rw [← Nat.cast_pow,natCast_zsmul]
    rw [natCast_zsmul,← hy,this,← mul_smul,mul_comm,hfact,hny]
   have hgcd:=Nat.gcd_eq_gcd_ab p.natAbs (n / p.natAbs ^ e)
   rw [hcop_pe.gcd_eq_one,Nat.cast_one] at hgcd
   calc (x: N)=(1: ℤ)•(x: N):=(one_smul ℤ _).symm
     _=0 := by
      have hpx': (p.natAbs: ℤ)•(x: N)=0:=hpx
      rw [hgcd,add_smul,mul_comm (p.natAbs: ℤ),mul_smul,hpx',smul_zero,zero_add,
       mul_comm ((n / p.natAbs ^ e: ℕ): ℤ), mul_smul, hqx, smul_zero]
  refine ⟨fun k ⟨hk1,x,hpx,hy,hnk⟩ => ?_, fun ⟨x,hx0,hpx,hall⟩ =>
   hx0 (hpe_kill x ((hsoc_eq x).1 hpx) ((hdiv_eq e x).1 (hall e)))⟩
  have hke: k≤e := by
   by_contra hgt; obtain ⟨y₀,hy₀⟩:=(hdiv_eq (k - 1) x).1 hy
   have hx0:=hpe_kill x ((hsoc_eq x).1 hpx) ⟨op ((p.natAbs: ℤ) ^ (k - 1 - e))•y₀, by
     rw [← zn,← pow_add,show e+(k - 1 - e)=k - 1 by omega,hy₀]⟩
   exact hnk ⟨0,by rw [smul_zero,hx0]⟩
  have he_pos: 0<e := by omega
  have hpf: p.natAbs∈n.primeFactors :=
   support_factorization n ▸ Finsupp.mem_support_iff.2 (by omega)
  refine ⟨⟨p.natAbs,hpf⟩, k, hassoc, rfl, hk1, hke, fun _ => ?_⟩
  apply hsub
  change (k - 1+1)∈kaplanskySpectrum (p.natAbs: ℤ) (zm0 N); rw [show k - 1+1=k by omega]
  exact ⟨hk1,x,(hsoc_eq x).1 hpx,(hdiv_eq (k - 1) x).1 hy,fun h=>hnk ((hdiv_eq k x).2 h)⟩
 have hmodN_pair:=gr n A9; let modN:=gp n
 have hmodN_toZ: ∀ M: ModuleCat.{0} (ZMod n)ᵐᵒᵖ, Nonempty (modN.obj (zm0 M) ≅ M):=hmodN_pair.1
 let KZ: Set (ModuleCat.{0} ℤᵐᵒᵖ) := {X | modN.obj X∈colimitClosure A9}
 have h𝒞Z: ICS KZ:=hmodN_pair.2
 have h𝒜Z_sub: AZ⊆KZ := by
  rintro _ (⟨c,hc,rfl⟩ | ⟨p,rfl⟩)
  · exact hcl.2.1.1 (hatom_mem A9 c hc) ⟨(hmodN_toZ _).some.symm⟩
  · exact hcl.2.1.1 (hcl.2.1.1 (hcrt_mem A9 p (zm4 n _)) (zm7 n _)) ⟨(hmodN_toZ _).some.symm⟩
 have hmem_sp: ∀ (p: n.primeFactors) (k: ℕ) (hk1: 1 ≤ k) (hd: p.1 ^ k ∣ n),
  k∈kaplanskySpectrum (p.1: ℤ) (zm0 (zm2 n (p.1 ^ k) hd)):=fun p k hk1 _=>by
  have hp:=(mpf.1 p.2).1; have: NeZero (p.1 ^ k):=⟨(pow_pos hp.pos k).ne'⟩
  refine ⟨hk1, ((p.1 ^ (k - 1): ℕ): ZMod (p.1 ^ k)), ?_,
   ⟨(1: ZMod (p.1 ^ k)),?_⟩, fun ⟨z,hz⟩ => ?_⟩
  · change (p.1: ℤ)•((p.1 ^ (k - 1): ℕ): ZMod (p.1 ^ k))=0
    rw [natCast_zsmul,nsmul_eq_mul,← Nat.cast_mul,← pow_succ',show k - 1+1=k by omega,nzs]
  · change ((p.1: ℤ) ^ (k - 1))•(1: ZMod (p.1 ^ k))=_
    rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul,mul_one]
  · let z0: ZMod (p.1 ^ k):=z
    have h0: ((p.1: ℤ) ^ k)•z0=(0: ZMod (p.1 ^ k)) := by
     rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul,nzs,zero_mul]
    exact Nat.not_le_of_gt (pow_lt_pow_right hp.one_lt (by omega: k - 1<k))
     (Nat.le_of_dvd (pow_pos hp.pos _) ((nze _ _).1 (hz.symm.trans h0)))
 have hNZ_in: zm0 N∈colimitClosure AZ := by
  rw [← (pid_colimitClosure_holds ℤ AZ).1,(pid_colimitClosure_holds ℤ AZ).2.1 (zm0 N)]
  refine fun p hp=>⟨fun k hk => ?_,fun h=>((hNZ_bound p hp).2 h).elim⟩
  obtain ⟨p0,_,ha,rfl,⟨hk1,hke,hlt_c⟩⟩:=(hNZ_bound p hp).1 k hk; have htr: ∀ M: ModuleCat.{0} ℤᵐᵒᵖ,
   k∈kaplanskySpectrum (p0.1: ℤ) M→k∈kaplanskySpectrum p M := by
   obtain ⟨u,hu⟩:=ha.symm; rintro M ⟨_, x, hpx, ⟨y,hy⟩, hnk⟩
   refine ⟨hk1, x, ?_, ⟨op ((↑u⁻¹: ℤ) ^ (k - 1))•y,?_⟩, fun ⟨z,hz⟩=>hnk ?_⟩
   · rw [← hu,op_mul,mul_smul,hpx,smul_zero]
   · have h1: (↑u⁻¹: ℤ)*p=(p0.1: ℤ) := by
      rw [← hu,mul_comm (p0.1: ℤ),← mul_assoc,inv_mul,one_mul]
     rw [← zn,← mul_pow,mul_comm p,h1,hy]
   · exact ⟨op ((u: ℤ) ^ k)•z,by rw [← zn,← mul_pow,hu,hz]⟩
  have htr': ∀ (M: ModuleCat.{0} ℤᵐᵒᵖ) (m: ℕ), m=k →
   m∈kaplanskySpectrum (p0.1: ℤ) M→k∈kaplanskySpectrum p M :=
   fun M m hm h=>htr M (hm ▸ h)
  by_cases hlt: k<n.factorization p0.1
  · obtain ⟨M,hM,hcM⟩:=mi2.1 (hlt_c hlt); let c: ZGC n:=⟨p0, ⟨k - 1,by omega⟩⟩
    have hkk: c.2.1+1=k := by change k - 1+1=k; omega
    exact mi2.2 ⟨zm0 (zm2 n (c.1.1 ^ (c.2.1+1)) (zm3 n c).1), Or.inl ⟨c, ⟨M,hM,hcM⟩, rfl⟩,
     htr' _ (c.2.1+1) hkk (hmem_sp p0 (c.2.1+1) (by omega) (zm3 n c).1)⟩
  · have heq: n.factorization p0.1=k := by omega
    exact mi2.2 ⟨zm0 (zm2 n (p0.1 ^ n.factorization p0.1) (ordProj_dvd n p0.1)),
      Or.inr ⟨p0,rfl⟩,
      htr' _ (n.factorization p0.1) heq
       (hmem_sp p0 (n.factorization p0.1) (heq.symm ▸ hk1) (ordProj_dvd n p0.1))⟩
 exact hcl.2.1.1 (hNZ_in KZ ⟨h𝒜Z_sub,h𝒞Z⟩) (hmodN_toZ N)
private lemma zmd (n : ℕ) [NeZero n] : ∀ c : ZGC n,
 zm1 n (zm2 n (c.1.1 ^ (c.2.1+1)) (zm3 n c).1) = {c} := fun c => by
 let p:=c.1.1; let k:=c.2.1+1; have hp:=(mpf.1 c.1.2).1
 have hpk_pos: 1 < p ^ k:=one_lt_pow (by omega) hp.one_lt; let M:=zm2 n (p ^ k) (zm3 n c).1
 refine ssa (fun d hd => ?_) (s1s.2 ?_)
 · obtain ⟨_, x, hpx, ⟨y,hy⟩, hnk⟩:=hd; by_cases hpd: d.1=c.1
   · rcases c with ⟨cp,cj⟩; rcases d with ⟨dp,dj⟩
     cases hpd
     have: NeZero (p ^ k):=⟨(pow_pos hp.pos k).ne'⟩
     suffices hj: dj.1=cj.1 by exact congrArg (Sigma.mk cp) (Fin.ext hj)
     by_contra hne; by_cases hgt: cj.1 < dj.1
     · let y0: ZMod (p ^ k):=y
       have hy0: y0*((p: ZMod (p ^ k)) ^ dj.1)=0 := by
        have hp0: ((p ^ dj.1: ℕ): ZMod (p ^ k))=0 :=
         (nze _ _).2 (pow_dvd_pow p (by change cj.1+1 ≤ dj.1; omega))
        rw [← Nat.cast_pow,hp0,mul_zero]
       have hx0: (x: ZMod (p ^ k))=0 := by
        rw [← hy]; change ((cp.1: ℤ) ^ dj.1)•y0=(0: ZMod (p ^ k))
        rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul,mul_comm,Nat.cast_pow]; exact hy0
       exact hnk ⟨0,(smul_zero _).trans hx0.symm⟩
     · have hlt: dj.1 < cj.1 := by omega
       have hpdvd: p ^ k ∣ p*(x: ZMod (p ^ k)).val := by
        apply (nze _ _).1
        let x0: ZMod (p ^ k):=x; have h1: (cp.1: ℤ)•x0=(0: ZMod (p ^ k)):=hpx
        rw [natCast_zsmul,nsmul_eq_mul,← nzv x0] at h1; exact_mod_cast h1
       have hxdvd: p ^ (k - 1) ∣ (x: ZMod (p ^ k)).val :=
        (Nat.mul_dvd_mul_iff_left hp.pos).1 (by rwa [← pow_succ',show k - 1+1=k by omega])
       obtain ⟨t,ht⟩:=hxdvd; let x0: ZMod (p ^ k):=x
       let w0: ZMod (p ^ k):=((p ^ (cj.1 - (dj.1+1))*t: ℕ): ZMod (p ^ k))
       refine hnk ⟨w0,?_⟩; change ((cp.1: ℤ) ^ (dj.1+1))•w0=x0
       rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul]; dsimp only [w0]
       have hadd: dj.1+1+(cj.1 - (dj.1+1))=k - 1 := by
        change dj.1+1+(cj.1 - (dj.1+1))=cj.1+1 - 1; omega
       rw [← Nat.cast_mul,← mul_assoc,← pow_add,hadd,← ht,nzv x0]
   · exfalso; have hqd:=(mpf.1 d.1.2).1
     have hcop: NCp d.1.1 (p ^ k):=Nat.Coprime.pow_right k (hqd.coprime_iff_not_dvd.2 fun h =>
       hpd (sxt ((hp.eq_one_or_self_of_dvd _ h).resolve_left hqd.ne_one)))
     have: NeZero (p ^ k):=⟨(pow_pos hp.pos k).ne'⟩
     have hdvd: p ^ k ∣ d.1.1*(x: ZMod (p ^ k)).val := by
      apply (nze _ _).1
      let x0: ZMod (p ^ k):=x; have h1: (d.1.1: ℤ)•x0=(0: ZMod (p ^ k)):=hpx
      rw [natCast_zsmul,nsmul_eq_mul,← nzv x0] at h1; exact_mod_cast h1
     let x0: ZMod (p ^ k):=x
     have hx0: x0=0:=(nzv x0).symm.trans ((nze _ _).2 (hcop.symm.dvd_of_dvd_mul_left hdvd))
     exact hnk ⟨0,(smul_zero _).trans hx0.symm⟩
 · have: NeZero (p ^ k):=⟨(pow_pos hp.pos k).ne'⟩
   refine ⟨by omega, ((p ^ c.2.1: ℕ): ZMod (p ^ k)), ?_,
    ⟨(1: ZMod (p ^ k)),?_⟩, fun ⟨z,hz⟩ => ?_⟩
   · change (p: ℤ)•((p ^ c.2.1: ℕ): ZMod (p ^ k))=0
     rw [natCast_zsmul,nsmul_eq_mul,← Nat.cast_mul,← pow_succ',nzs]
   · change ((p: ℤ) ^ c.2.1)•(1: ZMod (p ^ k))=_
     rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul,mul_one]
   · let z0: ZMod (p ^ k):=z
     have h0: ((p: ℤ) ^ k)•z0=(0: ZMod (p ^ k)) := by
      rw [← Nat.cast_pow,natCast_zsmul,nsmul_eq_mul,nzs,zero_mul]
     have hlt: p ^ c.2.1 < p ^ k:=pow_lt_pow_right hp.one_lt (by dsimp [k]; omega)
     have hdv: p ^ k ∣ p ^ c.2.1:=(nze _ _).1 (hz.symm.trans h0)
     exact Nat.not_le_of_gt hlt (Nat.le_of_dvd (pow_pos hp.pos _) hdv)

/-- **Theorem F1 (Artinian Principal Ideal Rings `ℤ/nℤ` and Finite Boolean Galois Lattice of Size
`2^{Ω(n) - ω(n)}`)**: for every `n : ℕ` with `1 ≤ n`, `ZMod n` satisfies
`ColimitClosureHolds (ZMod n)` unconditionally, and `GaloisClosedMod (ZMod n)` (respectively
`GaloisClosedSES (ZMod n)`) is order-isomorphic to the finite Boolean algebra
`Set (ZModGaloisCoord n)` (respectively its dual), of exact finite cardinality
`2 ^ (∑ p ∈ n.primeFactors, (n.factorization p - 1))`. -/
theorem zmod_galoisLattice_boolean (n : ℕ) (hn : 1 ≤ n) :
    ColimitClosureHolds (ZMod n) ∧
      Nonempty (GaloisClosedMod.{0} (ZMod n) ≃o Set (ZModGaloisCoord n)) ∧
      Nonempty (GaloisClosedSES.{0} (ZMod n) ≃o (Set (ZModGaloisCoord n))ᵒᵈ) ∧
      Nat.card (GaloisClosedMod.{0} (ZMod n)) =
        2 ^ (∑ p ∈ n.primeFactors, (n.factorization p - 1)) ∧
      Nat.card (GaloisClosedSES.{0} (ZMod n)) =
        2 ^ (∑ p ∈ n.primeFactors, (n.factorization p - 1)) := by
 have: NeZero n:=⟨by omega⟩
 have hsep_c:=zm9 n; have hbwd_n:=zmc n; have hatom_coord:=zmd n
 have hfwd_n: ∀ (A9: Set (ModuleCat.{0} (ZMod n)ᵐᵒᵖ)) (N: ModuleCat.{0} (ZMod n)ᵐᵒᵖ),
  N∈leftOrth (rightOrth A9)→zm1 n N ⊆ ⋃ M∈A9, zm1 n M := by
  intro A9 N hN c hcN; by_contra hnc; obtain ⟨Ec,hEc⟩:=hsep_c c
  exact (hEc N).1 (hN Ec fun M hM=>(hEc M).2 fun hcM=>hnc (mbu hM hcM)) hcN
 have hcol: CCH (ZMod n):=fun A9=>ssa (fun N hN=>hbwd_n A9 N (hfwd_n A9 N hN)) (csg A9).2.1
 let isoMod: GaloisClosedMod.{0} (ZMod n) ≃o Set (ZGC n) :=
  { toFun := fun X => ⋃ M ∈ X.1, zm1 n M
    invFun:=fun S =>
     ⟨{M | zm1 n M⊆S}, ssa
       (fun N hN=>(hfwd_n _ N hN).trans (Set.iUnion₂_subset fun _ hM=>hM))
       (qw _)⟩
    left_inv:=fun X=>sxt (by
     conv_rhs=>rw [← X.2]
     exact ssa (fun N hN=>(csg X.1).2.1 (hbwd_n X.1 N hN)) (fun N hN=>hfwd_n X.1 N hN))
    right_inv:=fun S=>ssa (Set.iUnion₂_subset fun _ hM=>hM) fun c hc=>mbu
      (show zm1 n (zm2 n (c.1.1 ^ (c.2.1+1)) (zm3 n c).1)⊆S by
       rw [hatom_coord c]; exact s1s.2 hc)
      (by rw [hatom_coord c]; rfl)
    map_rel_iff':=fun {X Y} =>
     ⟨fun hsub N hN => by
      rw [← Y.2]; exact (csg Y.1).2.1 (hbwd_n Y.1 N ((subset_biUnion_of_mem hN).trans hsub)),
      fun hsub=>iUnion₂_mono' fun M hM=>⟨M,hsub hM,Set.Subset.rfl⟩⟩ }
 obtain ⟨eDual⟩:=(tensorOrth_galoisConnection (ZMod n)).2.1
 let isoSES: GaloisClosedSES.{0} (ZMod n) ≃o (Set (ZGC n))ᵒᵈ := eDual.symm.dual.trans isoMod.dual
 let T := Σ p: n.primeFactors, Fin (n.factorization p.1 - 1); have hcc: ftc T =
  ∑ p∈n.primeFactors, (n.factorization p - 1) := by
  rw [card_sigma]; simp only [card_fin]
  exact sum_attach n.primeFactors fun p=>n.factorization p - 1
 have hcs: ncd (Set T) =
  2 ^ (∑ p∈n.primeFactors, (n.factorization p - 1)) := by
  classical
  let eqB: Set T ≃ (T→Bool) :=
   { toFun := fun S c => @ite _ (c ∈ S) (Classical.propDecidable _) true false
     invFun:=fun f => {c | f c=true}
     left_inv:=fun S => by ext c; by_cases h: c∈S <;> simp [h]
     right_inv:=fun f => by ext c; cases h: f c <;> simp [h] }
  rw [card_congr eqB,card_eq_fintype_card,card_fun,card_bool]; exact congrArg (2 ^ ·) hcc
 have hcm: ncd (GaloisClosedMod.{0} (ZMod n)) =
  2 ^ (∑ p∈n.primeFactors, (n.factorization p - 1)) := by
  exact (card_congr isoMod.toEquiv).trans hcs
 have hce: ncd (GaloisClosedSES.{0} (ZMod n)) =
  2 ^ (∑ p∈n.primeFactors, (n.factorization p - 1)) := by
  exact (card_congr (isoSES.toEquiv.trans ofDual)).trans hcs
 exact ⟨hcol, ⟨isoMod⟩, ⟨isoSES⟩, hcm, hce⟩

/-- **Theorem F2 (Von Neumann Regular Collapse of the Tensor-Exactness Galois Connection)**: for
every universe `u` and every unital associative ring `R : Type u` (not assumed commutative), the
following five conditions are equivalent:
(1) `GaloisClosedMod R` has a single element (`Subsingleton`);
(2) `GaloisClosedSES R` has a single element (`Subsingleton`);
(3) every right `R`-module is flat;
(4) every short exact sequence of left `R`-modules is pure;
(5) `R` is von Neumann regular (`∀ r, ∃ s, r * s * r = r`). -/
theorem galoisLattice_trivial_iff_vonNeumannRegular (R : Type u) [Ring R] :
    List.TFAE
      [Subsingleton (GaloisClosedMod.{u} R),
       Subsingleton (GaloisClosedSES.{u} R),
       ∀ M : ModuleCat.{u} Rᵐᵒᵖ, IsFlatRight M,
       ∀ E : LeftShortExact.{u} R, IsPureLeft E,
       IsVonNeumannRegularRing R] := by
 have hgc:=tensorOrth_galoisConnection R; obtain ⟨eDual⟩:=hgc.2.1
 tfae_have 1↔2 := by
  exact ⟨fun h => by
   let:=h; exact Equiv.subsingleton (eDual.toEquiv.trans ofDual).symm,
   fun h => by let:=h; exact Equiv.subsingleton (eDual.toEquiv.trans ofDual)⟩
 tfae_have 1→3 := by
  intro h M; have heq: (⊥ : GaloisClosedMod.{u} R) = ⊤ := h.elim ⊥ ⊤
  have hmem: M∈leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
   change M∈(⊥ : GaloisClosedMod.{u} R).1; rw [heq]; trivial
  rwa [hgc.2.2.2.1] at hmem
 tfae_have 3→4 := by intro hall E M; exact (txi M E).2 (hall M E.f E.injective_f)
 tfae_have 4→3 := by intro hall M A B f hf; exact (hall (qv f hf) M).1
 tfae_have 3↔5:=(kn R).symm
 tfae_have 5→1:=fun hv=>(ko hv).2.1
 tfae_finish

end

end Mathoverflow424900

end
