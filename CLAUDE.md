# Delphi rules

## Visual components go in the DFM, never created in code
- Every visual component on a form (TFlexiButton, TPageControl, TTabSheet,
  TPanel, TStringGrid, TLabel, TEdit, check boxes, combo boxes, image lists …)
  must be placed in the .dfm, so it can be seen and moved in the form designer.
- Do not create them at run time (TXxx.Create, setting Parent/Left/Top/Align
  in code), and do not move or resize them from code unless I ask for it.
- Code may only set run-time values: Caption, Visible, Enabled, items, data.
- If code needs a new control, add it to the .dfm (and its field to the
  form class) instead, then wire its events in the DFM too.
- When writing .dfm by hand, keep the IDE's own format: colours as clXxx or
  decimal numbers (never $hex), the file's existing encoding and CRLF.
- If a rule here would make something impossible, ask me first.

## Progress bars
- Every progress bar looks like the one in Flexi Audio Player: slim (8 pixels),
  round ends, blue (13924352) on a light blue track, and it glides. Never the
  standard Windows or theme bar.
- In the .dfm it stays a normal TProgressBar. The look comes from a unit with
  its own TProgressBar class (UnitProgress in Flexi Audio Player, uProgress in
  BuildManager, uZPProgress in Zero Point Sales), listed after Vcl.ComCtrls in
  the uses of the form.
- Call FinishGlide after a big step, so that the bar reaches its position.

## Grids: sorting
- Every grid that shows a list of records can be sorted: a click on a column
  header sorts, a second click turns the order around. On a TFlexiGrid set
  SortOnHeaderClick = True in the .dfm; other grids use their own sorting.
- Row selection (goRowSelect) stays on, sorting works with it. The selected
  record must stay selected after a sort. With several rows selected
  (goRangeSelect) never let the selection end up on other records.
- After a sort, row N is no longer item N of the list behind the grid. Never
  use Row - 1 as an index: keep the index or object in Objects[0,Row], or
  find the record by its key. If the list order matters (play order), sort
  that list too.
- OnDblClick also fires on the header: leave it when MouseCoord(...).Y < 1.
- When the grid is filled again, keep the sort order or call ClearSort.
- No sorting only where the row order has a meaning (grouped rows, totals,
  steps in a fixed order). Say so in a comment or in the answer.
