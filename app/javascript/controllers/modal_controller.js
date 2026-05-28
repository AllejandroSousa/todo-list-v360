import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "projectContainer", "detailContainer"]

  closeAll() {
    [this.containerTarget, this.projectContainerTarget, this.detailContainerTarget].forEach(container => {
      if (container && !container.classList.contains("hidden")) {
        container.classList.add("hidden")
      }
    })
  }

  open(event) {
    if (event && event.currentTarget && event.currentTarget.tagName === 'A' && !event.currentTarget.dataset.turboStream) {
       event.preventDefault()
    } else if (event && !event.currentTarget) {
       event.preventDefault()
    }
    this.closeAll()
    this.animateIn(this.containerTarget)
  }

  close(event) {
    if (event) event.preventDefault()
    this.animateOut(this.containerTarget)
  }
  
  closeOnSuccess(event) {
    if (event.detail.success) {
      this.close()
    }
  }

  openProject(event) {
    if (event) event.preventDefault()
    this.closeAll()
    this.animateIn(this.projectContainerTarget)
  }

  closeProject(event) {
    if (event) event.preventDefault()
    this.animateOut(this.projectContainerTarget)
  }

  openDetail(event) {
    this.closeAll()
    this.animateIn(this.detailContainerTarget)
  }

  closeDetail(event) {
    if (event) event.preventDefault()
    this.animateOut(this.detailContainerTarget)
  }

  closeProjectOnSuccess(event) {
    if (event.detail.success) {
      this.closeProject()
    }
  }

  animateIn(container) {
    container.classList.remove("hidden")
    const panel = container.querySelector('.bg-white')
    if (panel) {
      // Start state: slightly below and transparent
      panel.classList.remove("translate-y-0", "opacity-100", "translate-y-8")
      panel.classList.add("translate-y-8", "opacity-0")
      
      // Force a reflow
      void panel.offsetWidth
      
      // End state: center and visible
      panel.classList.remove("translate-y-8", "opacity-0")
      panel.classList.add("translate-y-0", "opacity-100")
    }
  }

  animateOut(container) {
    const panel = container.querySelector('.bg-white')
    if (panel) {
      panel.classList.remove("translate-y-0", "opacity-100")
      panel.classList.add("translate-y-8", "opacity-0")
      
      setTimeout(() => {
        container.classList.add("hidden")
        // Reset to default
        panel.classList.remove("translate-y-8", "opacity-0")
        panel.classList.add("translate-y-0", "opacity-100")
      }, 300)
    } else {
      container.classList.add("hidden")
    }
  }
}
