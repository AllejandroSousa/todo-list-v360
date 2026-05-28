import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // Find the modal controller on the body and open it
    const modalElement = document.body
    const modalController = this.application.getControllerForElementAndIdentifier(modalElement, "modal")
    
    if (modalController) {
      modalController.open()
    }
  }
}
