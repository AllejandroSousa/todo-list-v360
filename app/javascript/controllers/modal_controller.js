import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "projectContainer", "detailContainer"]

  open(event) {
    // Note: Don't preventDefault if it's a turbo link
    if (event && event.currentTarget && event.currentTarget.tagName === 'A' && !event.currentTarget.dataset.turboStream) {
       event.preventDefault()
    } else if (event && !event.currentTarget) {
       event.preventDefault()
    }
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

  openDetail(event) {
    // Note: Don't preventDefault if it's a link because Turbo Stream needs it!
    this.detailContainerTarget.classList.remove("hidden")
  }

  closeDetail(event) {
    if (event) event.preventDefault()
    this.detailContainerTarget.classList.add("hidden")
  }

  closeProjectOnSuccess(event) {
    if (event.detail.success) {
      this.closeProject()
    }
  }
}
