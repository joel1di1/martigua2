import { Controller } from "@hotwired/stimulus"

// Selection board: moves a player row as soon as the coach clicks; the
// Turbo Stream answer then morphs the touched columns into the server's state.
export default class extends Controller {
  static targets = [ "list" ]

  // turbo:submit-start->selection#select, data-selection-column-param = team column id
  select({ target, params: { column } }) {
    const row = target.closest("li[data-player-id]")
    const destination = document.getElementById(column)
    if (!row || !destination || destination.contains(row)) return

    this.#shiftCounter(row, -1)
    this.#insertSorted(destination.querySelector("[data-selection-items]"), row)
    this.#shiftCounter(row, +1)
  }

  // turbo:submit-start->selection#remove
  remove({ target }) {
    const row = target.closest("li[data-player-id]")
    if (!row) return

    this.#shiftCounter(row, -1)
    row.hidden = true
  }

  // turbo:before-morph-attribute->selection#keepListOpenState
  // The server renders each list's default open state; the coach's toggles live only in the page.
  keepListOpenState(event) {
    if (event.detail.attributeName === "class" && event.target.hasAttribute("data-selection-keep-class")) {
      event.preventDefault()
    }
  }

  // Plain string comparison: same order as the server's short_name sort (code point order)
  #insertSorted(list, row) {
    const key = row.dataset.selectionSortKey
    const next = [ ...list.children ].find(item => item !== row && item.dataset.selectionSortKey > key)
    list.insertBefore(row, next ?? null)
  }

  #shiftCounter(row, delta) {
    const counter = this.listTargets.find(list => list.contains(row))?.querySelector("[data-selection-counter]")
    if (!counter || !/^\d+$/.test(counter.textContent.trim())) return

    counter.textContent = Math.max(0, parseInt(counter.textContent) + delta)
  }
}
