/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Strict Axiom Audit: EVERY exported theorem across Core, Links 1-5, NonVacuity,
AdversarialTests, Solution, and PalomarSolution must depend ONLY on a subset of
`[propext, Quot.sound]` (ZERO `Classical.choice`, ZERO `sorryAx`, ZERO `Lean.ofReduceBool`).
-/
import Right2SolveChain
import Solution
import PalomarSolution

-- Core verified ring normalizer
#print axioms Right2SolveChain.Core.poly_eq_of_norm
#print axioms Right2SolveChain.Core.int_sq_nonneg
#print axioms Right2SolveChain.Core.int_sq_pos_of_ne_zero

-- Link 1: mo-326021 Murakami-Yano Duality & Codimension-2 Degeneracy
#print axioms Right2SolveChain.Link1.murakami_yano_universal_syzygy
#print axioms Right2SolveChain.Link1.lts_duality_transposition_witness
#print axioms Right2SolveChain.Link1.s6_orbit_classification
#print axioms Right2SolveChain.Link1.codim2_infinity_collapse
#print axioms Right2SolveChain.Link1.codim2_zero_collapse
#print axioms Right2SolveChain.Link1.nondegenerate_double_root_witness
#print axioms Right2SolveChain.Link1.repaired_nonzero_double_root_iff

-- Link 2: arxiv-2202.11520 Complete q-Bottcher-Wenzel Dichotomy
#print axioms Right2SolveChain.Link2.matAContinuum_traceless
#print axioms Right2SolveChain.Link2.qbw_parametric_excess_identity
#print axioms Right2SolveChain.Link2.denomQBW_pos
#print axioms Right2SolveChain.Link2.qbw_continuum_exact_excess
#print axioms Right2SolveChain.Link2.qbw_continuum_refutation_all_q
#print axioms Right2SolveChain.Link2.qbw_q2_concrete_witness
#print axioms Right2SolveChain.Link2.qbw_dim2_exact_sos_identity
#print axioms Right2SolveChain.Link2.qbw_dim2_universal_bound
#print axioms Right2SolveChain.Link2.qbw_rank1_symmetric_universal_bound
#print axioms Right2SolveChain.Link2.qbw_rank1_nilpotent_universal_bound

-- Link 3: mo-45330 U(3) Monomial Rigidity & d = 3 -> d = 4 Phase Transition
#print axioms Right2SolveChain.Link3.u3_zero_diag_monomial_rigidity
#print axioms Right2SolveChain.Link3.u3_strict_rep_forbids_p4
#print axioms Right2SolveChain.Link3.u3_complete_kpartite_classification
#print axioms Right2SolveChain.Link3.s4_p4_and_p8_realizable
#print axioms Right2SolveChain.Link3.s4DerMask_sound
#print axioms Right2SolveChain.Link3.s4_derangement_classes
#print axioms Right2SolveChain.Link3.s4_exact_path_census_and_p9_impossibility
#print axioms Right2SolveChain.Link3.one_way_u2_p4_witness

-- Link 4: mo-288872 Minor Poset Separation & LTS /api/physics Quantum Bridge
#print axioms Right2SolveChain.Link4.mo288872_minor_poset_separation
#print axioms Right2SolveChain.Link4.mo288872_isolated_entry_13_antichain
#print axioms Right2SolveChain.Link4.alltop_two_ququint_hessian_nondegenerate
#print axioms Right2SolveChain.Link4.degenerate_variant_has_8_null_displacements
#print axioms Right2SolveChain.Link4.two_ququint_purity_exact_arithmetic
#print axioms Right2SolveChain.Link4.three_qubit_stabilizer_invariants

-- Link 5: proposal_vote.py:159 Governance Soundness Metatheory
#print axioms Right2SolveChain.Link5.buggy_blocks_young_objection
#print axioms Right2SolveChain.Link5.buggy_blocks_young_maintainer
#print axioms Right2SolveChain.Link5.fixed_matches_spec
#print axioms Right2SolveChain.Link5.fixed_agrees_on_mature_accounts
#print axioms Right2SolveChain.Link5.lts_snapshot_2026_12_07_conservation

-- Non-Vacuity & Adversarial Sharpness
#print axioms Right2SolveChain.NonVacuity.link3_star_domain_nonvacuous
#print axioms Right2SolveChain.NonVacuity.link1_repaired_double_root_inhabited
#print axioms Right2SolveChain.NonVacuity.link2_continuum_witness_inhabited_at_q_half_and_neg2
#print axioms Right2SolveChain.NonVacuity.link5_right2solve_day1_witness
#print axioms Right2SolveChain.AdversarialTests.adv_link1_degenerate_infty_has_no_double_root
#print axioms Right2SolveChain.AdversarialTests.adv_link1_degenerate_zero_has_no_double_root
#print axioms Right2SolveChain.AdversarialTests.adv_link2_q0_and_q1_vanish_exactly
#print axioms Right2SolveChain.AdversarialTests.adv_link2_rank1_negative_q_sharp
#print axioms Right2SolveChain.AdversarialTests.adv_link3_p3_strict_u3_exists
#print axioms Right2SolveChain.AdversarialTests.adv_link5_day59_vs_day60_cliff

-- Link 6: Formalization-Collapse Metatheory & review_vote.py Split-Brain
#print axioms Right2SolveChain.Link6.record_prop_vacuum_universal
#print axioms Right2SolveChain.Link6.unconstrained_model_universal_refutation
#print axioms Right2SolveChain.Link6.valid_physical_model_inhabited
#print axioms Right2SolveChain.Link6.holyhedron_precedence_bug_all_n
#print axioms Right2SolveChain.Link6.choice_hypothesis_non_enforcement
#print axioms Right2SolveChain.Link6.circulant_every_row_sum_eq
#print axioms Right2SolveChain.Link6.circulant_every_col_sum_eq
#print axioms Right2SolveChain.Link6.review_vote_buggy_creates_split_brain
#print axioms Right2SolveChain.Link6.review_vote_fixed_preserves_disjointness

-- Solution & PalomarSolution Top-Level Exports
#print axioms Solution.link1_syzygy_and_codim2
#print axioms Solution.link2_qbw_complete_dichotomy
#print axioms Solution.link3_u3_rigidity_and_s4_ceiling
#print axioms Solution.link4_minor_poset_and_quantum_bridge
#print axioms Solution.link5_governance_soundness
#print axioms Solution.link6_formalization_collapse_metatheory
#print axioms Palomar.main_link1_murakami_yano_duality_and_degeneracy
#print axioms Palomar.main_link2_qbw_continuum_and_sharp_bounds
#print axioms Palomar.main_link3_u3_monomial_rigidity_and_d4_transition
#print axioms Palomar.main_link4_minor_poset_and_stabilizer_geometry
#print axioms Palomar.main_link5_proposal_vote_soundness
#print axioms Palomar.main_link6_formalization_collapse_and_review_metatheory
