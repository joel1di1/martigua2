import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { url: String }

  async copy() {
    const button = this.element
    const original = button.textContent
    try {
      await navigator.clipboard.writeText(this.urlValue)
      button.textContent = "✓ Lien copié"
      setTimeout(() => { button.textContent = original }, 2000)
    } catch {
      window.prompt("Copiez ce lien :", this.urlValue)
    }
  }
}
