import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggleable"]
  static classes = ["hidden"]

  toggle(event) {
    event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.toggle("hidden")
    })
  }

  show(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.remove("hidden")
    })
  }

  hide(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.add("hidden")
    })
  }
}
