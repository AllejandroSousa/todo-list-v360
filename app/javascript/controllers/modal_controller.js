import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "projectContainer"]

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

  openProject(event) {
    if (event) event.preventDefault()
    this.projectContainerTarget.classList.remove("hidden")
  }

  closeProject(event) {
    if (event) event.preventDefault()
    this.projectContainerTarget.classList.add("hidden")
  }

  closeProjectOnSuccess(event) {
    if (event.detail.success) {
      this.closeProject()
    }
  }
}
