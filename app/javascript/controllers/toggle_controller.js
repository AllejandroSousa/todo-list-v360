import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggleable"]
  static classes = ["hidden"]

  toggle(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.toggle("hidden")
    })
  }

  hideOnSuccess(event) {
    if (event.detail.success) {
      this.toggle()
    }
  }
}
