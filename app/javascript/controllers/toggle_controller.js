import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggleable", "icon"]
  static classes = ["hidden"]

  get _hiddenClass() {
    return this.hasHiddenClass ? this.hiddenClass : "hidden"
  }

  toggle(event) {
    if (event && event.type !== "submit") event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.toggle(this._hiddenClass)
    })
    this.iconTargets.forEach((el) => {
      el.classList.toggle("-rotate-90")
    })
  }

  show(event) {
    if (event && event.type !== "focus") event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.remove(this._hiddenClass)
    })
  }

  hide(event) {
    if (event) event.preventDefault()
    this.toggleableTargets.forEach((el) => {
      el.classList.add(this._hiddenClass)
    })
  }

  hideOnSuccess(event) {
    if (event.detail.success) {
      this.toggle()
    }
  }
}
