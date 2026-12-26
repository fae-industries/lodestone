import { Controller } from '@hotwired/stimulus'

// Connects to data-controller="subscribe"
export default class extends Controller {
  static targets = ['destination', 'discordFinalStep']

  connect() {
  }

  selectRegion() {
    this.destinationTarget.classList.remove('d-none')
  }

  selectDestination(event) {
    if (event.target.value === 'discord') {
      this.discordFinalStepTarget.classList.remove('d-none')
    } else if (event.target.value === 'rss') {
      this.discordFinalStepTarget.classList.add('d-none')
      // TODO: handle 'rss' option
    }
  }
}
