// Using global Turbo object provided by turbo-rails
Turbo.config.forms.confirm = (message, element) => {
  let dialog = document.getElementById("turbo-confirm-dialog")
  
  if (!dialog) {
    document.body.insertAdjacentHTML('beforeend', `
      <dialog id="turbo-confirm-dialog" class="backdrop:bg-black/50 p-0 rounded-xl shadow-2xl border-0 w-full max-w-sm m-auto bg-white transition-opacity">
        <form method="dialog" class="flex flex-col">
          <div class="p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-2">Confirm action</h3>
            <p id="turbo-confirm-message" class="text-sm text-gray-600"></p>
          </div>
          <div class="flex items-center justify-end space-x-3 px-6 py-4 border-t border-gray-100 bg-gray-50 rounded-b-xl">
            <button value="cancel" class="px-4 py-2 text-sm font-semibold text-gray-600 bg-white border border-gray-200 hover:bg-gray-50 rounded-lg cursor-pointer transition-colors">Cancel</button>
            <button value="confirm" class="px-4 py-2 text-sm font-semibold text-white bg-[#dc4c3e] hover:bg-[#c53727] rounded-lg cursor-pointer transition-colors">Confirm</button>
          </div>
        </form>
      </dialog>
    `)
    dialog = document.getElementById("turbo-confirm-dialog")
  }
  
  const messageElement = document.getElementById("turbo-confirm-message")
  messageElement.textContent = message
  
  dialog.showModal()
  
  return new Promise((resolve) => {
    dialog.addEventListener("close", () => {
      resolve(dialog.returnValue === "confirm")
    }, { once: true })
  })
}
