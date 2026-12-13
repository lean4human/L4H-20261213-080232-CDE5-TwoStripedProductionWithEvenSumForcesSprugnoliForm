-- trureturing-ref: d0c8915c554a5623badd67533bcf3850785be683
import Target
import D5.S1.Recurrence.Algebraic.BarryConjecture38

theorem wishpool_solution : wishpool_target_prop := by
  intro K fieldK M A B Z htri hinv hrec heven
  exact D5.S1.Recurrence.Algebraic.BarryConjecture38.result
    (K := K) (M := M) (A := A) (B := B) (Z := Z) htri hinv hrec heven
