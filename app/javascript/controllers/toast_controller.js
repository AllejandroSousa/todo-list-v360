import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // Auto-dismiss after 8 seconds
    this.timeout = setTimeout(() => {
      this.close()
    }, 8000)
  }

  close() {
    this.element.classList.add("opacity-0", "translate-y-2")
    setTimeout(() => {
      this.element.remove()
    }, 300)
  }
}
