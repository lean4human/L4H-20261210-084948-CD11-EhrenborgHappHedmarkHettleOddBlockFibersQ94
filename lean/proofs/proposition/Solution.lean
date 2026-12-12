import Target

private theorem no_odd_label :
    ¬ ∃ label : Fin 3 → Fin 2,
      ∀ i : Fin 2, Odd (Fintype.card {j : Fin 3 // label j = i}) := by
  decide

private theorem source_empty : IsEmpty (OddBlockQ94.Source 1 1) := by
  refine ⟨?_⟩
  rintro ⟨label, ⟨_, hodd⟩⟩
  exact no_odd_label ⟨label, by simpa only [Nat.card_eq_fintype_card] using hodd⟩

private theorem target_nonempty : Nonempty (OddBlockQ94.Target 1 1) := by
  refine ⟨⟨fun _ => 0, ⟨fun _ => 0, ?_⟩⟩⟩
  constructor
  · constructor
    · intro i j hij
      fin_cases i
      fin_cases j
      omega
    · intro i
      fin_cases i
      constructor
      · rfl
      · intro j _
        fin_cases j <;> decide
  · intro i
    fin_cases i
    decide

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨f, hf⟩ := h 1 1
  obtain ⟨p⟩ := target_nonempty
  have hzero : Nat.card {q : OddBlockQ94.Source 1 1 // f q = p} = 0 := by
    letI : IsEmpty (OddBlockQ94.Source 1 1) := source_empty
    exact Nat.card_of_isEmpty
  have hcontradiction := hf p
  rw [hzero] at hcontradiction
  norm_num at hcontradiction
