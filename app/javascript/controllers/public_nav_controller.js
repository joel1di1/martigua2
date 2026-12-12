import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["mobileMenu"]

  toggleMenu() {
    if (this.hasMobileMenuTarget) {
      this.mobileMenuTarget.classList.toggle("hidden")
    }
  }

  closeMenu() {
    if (this.hasMobileMenuTarget) {
      this.mobileMenuTarget.classList.add("hidden")
    }
  }

  becomePartner(event) {
    event.preventDefault()
    const subjectSelect = document.getElementById("contact_subject")
    if (subjectSelect) {
      const opt = Array.from(subjectSelect.options).find((o) => /partenariat/i.test(o.text))
      if (opt) subjectSelect.value = opt.value
    }
    const contactEl = document.getElementById("contact")
    if (contactEl) contactEl.scrollIntoView({ behavior: "smooth" })
    const messageEl = document.getElementById("contact_message")
    if (messageEl) setTimeout(() => messageEl.focus(), 500)
  }
}
