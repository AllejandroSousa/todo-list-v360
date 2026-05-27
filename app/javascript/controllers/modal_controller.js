import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container"]

  open(event) {
    if (event) event.preventDefault()
    this.containerTarget.classList.remove("hidden")
  }

  close(event) {
    if (event) event.preventDefault()
    this.containerTarget.classList.add("hidden")
  }
  
  closeOnSuccess(event) {
    if (event.detail.success) {
      this.close()
    }
  }
}
