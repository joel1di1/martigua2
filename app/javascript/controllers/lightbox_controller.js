import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source", "modal", "image", "prev", "next"]

  connect() {
    this.index = 0
  }

  open(event) {
    this.urls = this.sourceTargets.map((img) => img.src)
    if (this.urls.length === 0) return

    this.index = Number(event.params.index || 0)
    this.render()
    this.modalTarget.classList.remove("hidden")
  }

  close() {
    this.modalTarget.classList.add("hidden")
  }

  backdropClose(event) {
    if (event.target === this.modalTarget) this.close()
  }

  prev() {
    if (!this.urls?.length) return
    this.index = (this.index - 1 + this.urls.length) % this.urls.length
    this.render()
  }

  next() {
    if (!this.urls?.length) return
    this.index = (this.index + 1) % this.urls.length
    this.render()
  }

  keydown(event) {
    if (this.modalTarget.classList.contains("hidden")) return
    if (event.key === "Escape") this.close()
    if (event.key === "ArrowLeft") this.prev()
    if (event.key === "ArrowRight") this.next()
  }

  render() {
    this.imageTarget.src = this.urls[this.index]
    const multiple = this.urls.length > 1
    this.prevTarget.classList.toggle("hidden", !multiple)
    this.nextTarget.classList.toggle("hidden", !multiple)
  }
}
