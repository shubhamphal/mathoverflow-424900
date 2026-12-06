module

public import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Module.FinitePresentation
public import Mathlib.Algebra.Module.PID
public import Mathlib.CategoryTheory.Generator.Basic
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.RingTheory.Flat.TorsionFree

@[expose] public section
set_option maxSynthPendingDepth 3

namespace Mathoverflow424900

section

open CategoryTheory CategoryTheory.Limits MulOpposite DirectSum Function

universe u

def balancingSubgroup (R : Type u) [Ring R] (M N : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] : AddSubgroup (TensorProduct ℤ M N) :=
  AddSubgroup.closure
    {z | ∃ (r : R) (m : M) (n : N),
      z = TensorProduct.tmul ℤ (MulOpposite.op r • m) n - TensorProduct.tmul ℤ m (r • n)}

abbrev BalancedTensor (R : Type u) [Ring R] (M N : Type u) [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] : Type u :=
  TensorProduct ℤ M N ⧸ balancingSubgroup R M N

def balancedTmul (R : Type u) [Ring R] {M N : Type u} [AddCommGroup M] [Module Rᵐᵒᵖ M]
    [AddCommGroup N] [Module R N] (m : M) (n : N) : BalancedTensor R M N :=
  QuotientAddGroup.mk (TensorProduct.tmul ℤ m n)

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

abbrev RightShortExact (R : Type u) [Ring R] : Type (u + 1) :=
  LeftShortExact.{u} Rᵐᵒᵖ

def TensorExact {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) (E : LeftShortExact.{u} R) :
    Prop :=
  Function.Injective (balancedLTensor M E.f.hom) ∧
    Function.Exact (balancedLTensor M E.f.hom) (balancedLTensor M E.g.hom) ∧
    Function.Surjective (balancedLTensor M E.g.hom)

def rightOrth {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (LeftShortExact.{u} R) :=
  {E | ∀ M ∈ 𝒜, TensorExact M E}

def leftOrth {R : Type u} [Ring R] (ℬ : Set (LeftShortExact.{u} R)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {M | ∀ E ∈ ℬ, TensorExact M E}

def IsFlatRight {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : Prop :=
  ∀ ⦃A B : ModuleCat.{u} R⦄ (f : A ⟶ B),
    Function.Injective f → Function.Injective (balancedLTensor M f.hom)

def IsPureLeft {R : Type u} [Ring R] (E : LeftShortExact.{u} R) : Prop :=
  ∀ M : ModuleCat.{u} Rᵐᵒᵖ, TensorExact M E

def IsPureRight {R : Type u} [Ring R] (E : RightShortExact.{u} R) : Prop :=
  ∀ N : ModuleCat.{u} R, Function.Injective (balancedRTensor E.f.hom N)

abbrev regularRightMod (R : Type u) [Ring R] : ModuleCat.{u} Rᵐᵒᵖ :=
  ModuleCat.of Rᵐᵒᵖ R

def IsDirectSummandMod {S : Type u} [Ring S] (N M : ModuleCat.{u} S) : Prop :=
  ∃ (i : N ⟶ M) (r : M ⟶ N), i ≫ r = 𝟙 N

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

def colimitClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsColimitSubcat 𝒞}

def AddGen {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {P | ∃ (b a : ℕ) (F : Fin a → ModuleCat.{u} Rᵐᵒᵖ),
    (∀ k, F k ∈ 𝒜) ∧
      Nonempty (P ≅ ModuleCat.of Rᵐᵒᵖ ((Fin b → R) × ∀ k : Fin a, F k))}

def GaloisClosedMod (R : Type u) [Ring R] : Type (u + 1) :=
  {𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ) // leftOrth (rightOrth 𝒜) = 𝒜}

def GaloisClosedSES (R : Type u) [Ring R] : Type (u + 1) :=
  {ℬ : Set (LeftShortExact.{u} R) // rightOrth (leftOrth ℬ) = ℬ}

def commRightMod {R : Type u} [CommRing R] (M : Type u) [AddCommGroup M] [Module R M] :
    ModuleCat.{u} Rᵐᵒᵖ :=
  letI : Module Rᵐᵒᵖ M := Module.compHom M
    { toFun := MulOpposite.unop, map_one' := rfl
      map_mul' := fun a b => mul_comm (MulOpposite.unop b) (MulOpposite.unop a)
      map_zero' := rfl, map_add' := fun _ _ => rfl }
  ModuleCat.of Rᵐᵒᵖ M

theorem balancedTensor_commRing_compat {R : Type u} [CommRing R]
    (M : Type u) [AddCommGroup M] [Module R M] :
    (∀ (A B : Type u) [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
      (f : A →ₗ[R] B),
      ∃ (eA : BalancedTensor R (commRightMod (R := R) M) A ≃+ TensorProduct R M A)
        (eB : BalancedTensor R (commRightMod (R := R) M) B ≃+ TensorProduct R M B),
        ∀ z, eB (balancedLTensor (commRightMod (R := R) M) f z) = LinearMap.lTensor M f (eA z)) ∧
      (IsFlatRight (commRightMod (R := R) M) ↔ Module.Flat R M) := by
  sorry

theorem tensorExact_iff_injective {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ)
    (E : LeftShortExact.{u} R) :
    TensorExact M E ↔ Function.Injective (balancedLTensor M E.f.hom) := by
  sorry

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

theorem tensorOrth_galoisConnection (R : Type u) [Ring R] :
    GaloisConnection
        (fun 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ) => OrderDual.toDual (rightOrth 𝒜))
        (fun ℬ : (Set (LeftShortExact.{u} R))ᵒᵈ => leftOrth (OrderDual.ofDual ℬ)) ∧
      Nonempty (GaloisClosedMod.{u} R ≃o (GaloisClosedSES.{u} R)ᵒᵈ) ∧
      leftOrth (Set.univ : Set (LeftShortExact.{u} R)) = {M | IsFlatRight M} ∧
      leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) = {M | IsFlatRight M} ∧
      rightOrth (Set.univ : Set (ModuleCat.{u} Rᵐᵒᵖ)) = {E | IsPureLeft E} ∧
      rightOrth (leftOrth (∅ : Set (LeftShortExact.{u} R))) = {E | IsPureLeft E} := by
  sorry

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
  sorry

theorem colimitClosure_subset_galoisClosure {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    {M : ModuleCat.{u} Rᵐᵒᵖ | IsFlatRight M} ⊆ colimitClosure 𝒜 ∧
      colimitClosure 𝒜 ⊆ leftOrth (rightOrth 𝒜) ∧
      colimitClosure (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ)) =
        leftOrth (rightOrth (∅ : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
  sorry

theorem lenzing_factorization_colimitClosure {R : Type u} [Ring R]
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    (∀ X ∈ colimitClosure 𝒜, ∀ (V : ModuleCat.{u} Rᵐᵒᵖ) [Module.FinitePresentation Rᵐᵒᵖ V]
      (u : V ⟶ X), ∃ P ∈ AddGen 𝒜, ∃ (v : V ⟶ P) (w : P ⟶ X), v ≫ w = u) ∧
    (∀ (V : ModuleCat.{u} Rᵐᵒᵖ) [Module.FinitePresentation Rᵐᵒᵖ V],
      V ∈ colimitClosure 𝒜 ↔ ∃ P ∈ AddGen 𝒜, IsDirectSummandMod V P) := by
  sorry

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

abbrev rightCharMod {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) : ModuleCat.{u} R :=
  ModuleCat.of R (RightCharCarrier R M)

abbrev leftCharMod {R : Type u} [Ring R] (N : ModuleCat.{u} R) : ModuleCat.{u} Rᵐᵒᵖ :=
  ModuleCat.of Rᵐᵒᵖ (LeftCharCarrier R N)

def rightCharMap {R : Type u} [Ring R] {M₁ M₂ : ModuleCat.{u} Rᵐᵒᵖ} (φ : M₁ ⟶ M₂) :
    rightCharMod M₂ ⟶ rightCharMod M₁ :=
  ModuleCat.ofHom
    { toFun := fun χ =>
        { toFun := fun m => χ (φ m), map_zero' := (congrArg χ (map_zero φ.hom)).trans (map_zero χ)
          map_add' := fun a b => (congrArg χ (map_add φ.hom a b)).trans (map_add χ _ _) }
      map_add' := fun _ _ => DFunLike.ext _ _ fun _ => rfl
      map_smul' := fun r χ => DFunLike.ext _ _ fun m =>
        congrArg χ (φ.hom.map_smul (MulOpposite.op r) m).symm }

def leftCharMap {R : Type u} [Ring R] {A B : ModuleCat.{u} R} (f : A ⟶ B) :
    leftCharMod B ⟶ leftCharMod A :=
  ModuleCat.ofHom
    { toFun := fun ψ =>
        { toFun := fun a => ψ (f a), map_zero' := (congrArg ψ (map_zero f.hom)).trans (map_zero ψ)
          map_add' := fun a b => (congrArg ψ (map_add f.hom a b)).trans (map_add ψ _ _) }
      map_add' := fun _ _ => DFunLike.ext _ _ fun _ => rfl
      map_smul' := fun r ψ => DFunLike.ext _ _ fun a =>
        congrArg ψ (f.hom.map_smul (MulOpposite.unop r) a).symm }

def rightDoubleCharEval {R : Type u} [Ring R] (M : ModuleCat.{u} Rᵐᵒᵖ) :
    M ⟶ leftCharMod (rightCharMod M) :=
  ModuleCat.ofHom
    { toFun := fun m =>
        { toFun := fun χ => χ m, map_zero' := rfl, map_add' := fun _ _ => rfl }
      map_add' := fun m₁ m₂ => DFunLike.ext _ _ fun χ => map_add χ m₁ m₂
      map_smul' := fun _ _ => DFunLike.ext _ _ fun _ => rfl }

def leftDoubleCharEval {R : Type u} [Ring R] (N : ModuleCat.{u} R) :
    N ⟶ rightCharMod (leftCharMod N) :=
  ModuleCat.ofHom
    { toFun := fun n =>
        { toFun := fun ψ => ψ n, map_zero' := rfl, map_add' := fun _ _ => rfl }
      map_add' := fun n₁ n₂ => DFunLike.ext _ _ fun ψ => map_add ψ n₁ n₂
      map_smul' := fun _ _ => DFunLike.ext _ _ fun _ => rfl }

def HasExtensionAlong {S : Type u} [Ring S] {A B : ModuleCat.{u} S}
    (f : A ⟶ B) (X : ModuleCat.{u} S) : Prop :=
  ∀ α : A ⟶ X, ∃ β : B ⟶ X, f ≫ β = α

def IsPureSubcat {R : Type u} [Ring R] (𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  (∀ ⦃M N : ModuleCat.{u} Rᵐᵒᵖ⦄, M ∈ 𝒞 → Nonempty (M ≅ N) → N ∈ 𝒞) ∧
    (∀ (ι : Type u) (F : ι → ModuleCat.{u} Rᵐᵒᵖ), (∀ i, F i ∈ 𝒞) →
      ∀ c : Cofan F, Nonempty (IsColimit c) → c.pt ∈ 𝒞) ∧
    (∀ E : RightShortExact.{u} R, IsPureRight E → E.B ∈ 𝒞 → E.A ∈ 𝒞) ∧
    (∀ E : RightShortExact.{u} R, IsPureRight E → E.B ∈ 𝒞 → E.C ∈ 𝒞) ∧
    (∃ G ∈ 𝒞, IsSeparator G)

def pureClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsPureSubcat 𝒞}

def IsPureExtSubcat {R : Type u} [Ring R] (𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  IsPureSubcat 𝒞 ∧
    ∀ E : RightShortExact.{u} R, IsPureRight E → E.A ∈ 𝒞 → E.C ∈ 𝒞 → E.B ∈ 𝒞

def pureExtClosure {R : Type u} [Ring R] (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  ⋂₀ {𝒞 : Set (ModuleCat.{u} Rᵐᵒᵖ) | 𝒜 ⊆ 𝒞 ∧ IsPureExtSubcat 𝒞}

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

def omegaSOAClosure {R : Type u} [Ring R] (ℬ : Set (LeftShortExact.{u} R)) :
    Set (LeftShortExact.{u} R) :=
  ⋂₀ {ℳ : Set (LeftShortExact.{u} R) | ℬ ⊆ ℳ ∧ IsOmegaSOAClosed ℳ}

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
  sorry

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
  sorry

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
  sorry

theorem galoisClosure_ses_omega_soa {R : Type u} [Ring R]
    (ℬ : Set (LeftShortExact.{u} R)) :
    (ℬ ⊆ omegaSOAClosure ℬ ∧
      IsOmegaSOAClosed (omegaSOAClosure ℬ) ∧
      omegaSOAClosure ℬ ⊆ rightOrth (leftOrth ℬ)) ∧
    (Small.{u} ℬ → (∀ E ∈ ℬ, Module.FinitePresentation R E.A) →
      rightOrth (leftOrth ℬ) = omegaSOAClosure ℬ) := by
  sorry

def dualIntAugMod (A : Type) [AddCommGroup A] : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  letI : Module (DualNumber ℤ)ᵐᵒᵖ A := Module.compHom A
    { toFun := fun r => (MulOpposite.unop r).fst, map_one' := rfl
      map_mul' := fun a b => mul_comm (MulOpposite.unop b).fst (MulOpposite.unop a).fst
      map_zero' := rfl, map_add' := fun _ _ => rfl }
  ModuleCat.of (DualNumber ℤ)ᵐᵒᵖ A

noncomputable def padicProdDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod (∀ p : {p : ℕ // Nat.Prime p},
    @PadicInt p.1 ⟨p.2⟩)

def padicFamilyDualClass : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) :=
  Set.range fun p : {p : ℕ // Nat.Prime p} =>
    dualIntAugMod (@PadicInt p.1 ⟨p.2⟩)

def cyclicAugDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod ℤ

def primeFieldDualClass : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) :=
  Set.range fun p : {p : ℕ // Nat.Prime p} => dualIntAugMod (ZMod p.1)

def primeFieldProdDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod (∀ p : {p : ℕ // Nat.Prime p}, ZMod p.1)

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

def pruferTwoDualMod : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ :=
  dualIntAugMod pruferTwoSubgroup

theorem dualInt_singleton_disproof :
    let 𝒜₁ : Set (ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ) := {padicProdDualMod}
    Module.FinitePresentation (DualNumber ℤ)ᵐᵒᵖ cyclicAugDualMod ∧
      cyclicAugDualMod ∈ pureClosure 𝒜₁ ∧
      cyclicAugDualMod ∈ leftOrth (rightOrth 𝒜₁) ∧
      cyclicAugDualMod ∉ colimitClosure 𝒜₁ ∧
      colimitClosure 𝒜₁ ⊂ pureClosure 𝒜₁ ∧
      leftOrth (rightOrth 𝒜₁) ≠ colimitClosure 𝒜₁ := by
  sorry

theorem mathoverflow_424900 :
    ¬ ∀ (R : Type) [Ring R] (𝒜 : Set (ModuleCat.{0} Rᵐᵒᵖ)),
      leftOrth (rightOrth 𝒜) = colimitClosure 𝒜 := by
  sorry

theorem dualInt_pureClosure_strict_ssubset :
    let 𝒜₀ := padicFamilyDualClass
    cyclicAugDualMod ∈ pureExtClosure 𝒜₀ ∧
      cyclicAugDualMod ∈ leftOrth (rightOrth 𝒜₀) ∧
      cyclicAugDualMod ∉ pureClosure 𝒜₀ ∧
      {M : ModuleCat.{0} (DualNumber ℤ)ᵐᵒᵖ | IsFlatRight M} ⊂ colimitClosure 𝒜₀ ∧
      pureClosure 𝒜₀ ⊂ pureExtClosure 𝒜₀ ∧
      leftOrth (rightOrth 𝒜₀) ≠ pureClosure 𝒜₀ := by
  sorry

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
  sorry

def ColimitClosureHolds (R : Type u) [Ring R] : Prop :=
  ∀ 𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ), leftOrth (rightOrth 𝒜) = colimitClosure 𝒜

def IsVonNeumannRegularRing (R : Type u) [Ring R] : Prop :=
  ∀ r : R, ∃ s : R, r * s * r = r

abbrev TruncPoly (k : Type u) [Field k] (d : ℕ) : Type u :=
  TrivSqZeroExt k (Fin d → k)

theorem truncPoly_algEquiv_mvPolynomialQuot (k : Type u) [Field k] (d : ℕ) :
    Nonempty (TruncPoly k d ≃ₐ[k]
      (MvPolynomial (Fin d) k ⧸
        (Ideal.span (Set.range (MvPolynomial.X : Fin d → MvPolynomial (Fin d) k))) ^ 2)) := by
  sorry

theorem truncPoly_colimitClosure_iff (k : Type u) [Field k] (d : ℕ) :
    (ColimitClosureHolds (TruncPoly k d) ↔ d ≤ 1) ∧
      Nat.card (GaloisClosedMod.{u} (TruncPoly k 0)) = 1 ∧
      Nat.card (GaloisClosedMod.{u} (TruncPoly k 1)) = 2 ∧
      (2 ≤ d → ∃ M : ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ,
        leftOrth (rightOrth ({M} : Set (ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ))) ≠
          colimitClosure ({M} : Set (ModuleCat.{u} (TruncPoly k d)ᵐᵒᵖ))) := by
  sorry

theorem finite_ring_sharp_threshold_eight :
    (∀ (R : Type u) [Ring R] [Finite R], Nat.card R ≤ 7 →
      ColimitClosureHolds R ∧
        (Nat.card (GaloisClosedMod.{u} R) = 1 ∨ Nat.card (GaloisClosedMod.{u} R) = 2)) ∧
    (∃ (R : Type u) (_ : CommRing R) (_ : Finite R) (M : ModuleCat.{u} Rᵐᵒᵖ),
      IsLocalRing R ∧ Nat.card R = 8 ∧
        leftOrth (rightOrth ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ))) ≠
          colimitClosure ({M} : Set (ModuleCat.{u} Rᵐᵒᵖ))) := by
  sorry

def kaplanskySpectrum {R : Type u} [CommRing R] (p : R) (M : ModuleCat.{u} Rᵐᵒᵖ) : Set ℕ :=
  {k : ℕ | 1 ≤ k ∧ ∃ x : M, MulOpposite.op p • x = 0 ∧
    (∃ y : M, MulOpposite.op (p ^ (k - 1)) • y = x) ∧
    ¬ (∃ z : M, MulOpposite.op (p ^ k) • z = x)}

def hasInfHeightSocle {R : Type u} [CommRing R] (p : R) (M : ModuleCat.{u} Rᵐᵒᵖ) : Prop :=
  ∃ x : M, x ≠ 0 ∧ MulOpposite.op p • x = 0 ∧
    ∀ n : ℕ, ∃ y : M, MulOpposite.op (p ^ n) • y = x

def classKaplanskySpectrum {R : Type u} [CommRing R] (p : R)
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Set ℕ :=
  ⋃ M ∈ 𝒜, kaplanskySpectrum p M

def classInfHeightSocle {R : Type u} [CommRing R] (p : R)
    (𝒜 : Set (ModuleCat.{u} Rᵐᵒᵖ)) : Prop :=
  (∃ M ∈ 𝒜, hasInfHeightSocle p M) ∨ (classKaplanskySpectrum p 𝒜).Infinite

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

def primeRepSetoid (R : Type u) [CommRing R] : Setoid {p : R // Irreducible p} where
  r a b := Associated a.1 b.1
  iseqv := ⟨fun a => Associated.refl a.1, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩

def PrimeRep (R : Type u) [CommRing R] : Type u :=
  Quotient (primeRepSetoid R)

def pidProfileClass {R : Type u} [CommRing R] (I : PrimeRep R → LocalUlmLattice) :
    Set (ModuleCat.{u} Rᵐᵒᵖ) :=
  {M | ∀ p : {p : R // Irreducible p},
    kaplanskySpectrum p.1 M ⊆ (I (Quotient.mk (primeRepSetoid R) p)).1.1 ∧
      (hasInfHeightSocle p.1 M → (I (Quotient.mk (primeRepSetoid R) p)).1.2 = true)}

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
  sorry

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
  sorry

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
  sorry

def ZModGaloisCoord (n : ℕ) : Type :=
  Σ p : n.primeFactors, Fin (n.factorization p.1 - 1)

theorem zmod_galoisLattice_boolean (n : ℕ) (hn : 1 ≤ n) :
    ColimitClosureHolds (ZMod n) ∧
      Nonempty (GaloisClosedMod.{0} (ZMod n) ≃o Set (ZModGaloisCoord n)) ∧
      Nonempty (GaloisClosedSES.{0} (ZMod n) ≃o (Set (ZModGaloisCoord n))ᵒᵈ) ∧
      Nat.card (GaloisClosedMod.{0} (ZMod n)) =
        2 ^ (∑ p ∈ n.primeFactors, (n.factorization p - 1)) ∧
      Nat.card (GaloisClosedSES.{0} (ZMod n)) =
        2 ^ (∑ p ∈ n.primeFactors, (n.factorization p - 1)) := by
  sorry

theorem galoisLattice_trivial_iff_vonNeumannRegular (R : Type u) [Ring R] :
    List.TFAE
      [Subsingleton (GaloisClosedMod.{u} R),
       Subsingleton (GaloisClosedSES.{u} R),
       ∀ M : ModuleCat.{u} Rᵐᵒᵖ, IsFlatRight M,
       ∀ E : LeftShortExact.{u} R, IsPureLeft E,
       IsVonNeumannRegularRing R] := by
  sorry
end
end Mathoverflow424900

end
