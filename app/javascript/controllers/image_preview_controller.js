import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    console.log("✅ image-preview controller connected") // You should see this in browser console

    const input = this.element
    const previewContainer = document.querySelector("#preview_images")

    input.addEventListener("change", (event) => {
      previewContainer.innerHTML = ""

      Array.from(event.target.files).forEach((file) => {
        if (!file.type.match("image.*")) return

        const reader = new FileReader()
        reader.onload = (e) => {
          const img = document.createElement("img")
          img.src = e.target.result
          img.style.width = "120px"
          img.style.border = "1px solid #ccc"
          img.style.margin = "5px"
          previewContainer.appendChild(img)
        }
        reader.readAsDataURL(file)
      })
    })
  }
}
