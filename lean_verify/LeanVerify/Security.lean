import LeanVerify.Invariants
namespace LeanVerify
theorem riemann_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : riemannMint st amt val = none := by
  simp [riemannMint, hLock]

theorem riemann_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * riemannUnitCostWei) : riemannMint st amt val = none := by
  unfold riemannMint
  simp [Nat.not_le_of_lt hUnder]

theorem riemann_zero_owner_rejected (st : ContractState) :
    riemannAcceptOwner st 0 = none := by
  simp [riemannAcceptOwner]
end LeanVerify
