import { Controller } from '@hotwired/stimulus'

// Connects to data-controller="subscribe"
export default class extends Controller {
  static targets = ['destination', 'discordFinalStep', 'rssFinalStep', 'rssLink']

  connect() {
  }

  selectRegion(event) {
    this.destinationTarget.classList.remove('d-none')
    this.rssLinkTarget.setAttribute('href', `/feed/${event.target.value}`)
  }

  selectDestination(event) {
    if (event.target.value === 'discord') {
      this.discordFinalStepTarget.classList.remove('d-none')
      this.rssFinalStepTarget.classList.add('d-none')
    } else if (event.target.value === 'rss') {
      this.discordFinalStepTarget.classList.add('d-none')
      this.rssFinalStepTarget.classList.remove('d-none')
    } else {
      this.discordFinalStepTarget.classList.add('d-none')
      this.rssFinalStepTarget.classList.add('d-none')
    }
  }
}
