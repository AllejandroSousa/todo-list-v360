import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggleable"]
  static classes = ["hidden"]

  toggle(event) {
    event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.toggle(this.hiddenClass)
    })
  }

  show(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.remove(this.hiddenClass)
    })
  }

  hide(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.add(this.hiddenClass)
    })
  }
}
