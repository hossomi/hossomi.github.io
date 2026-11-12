const facts = document.querySelectorAll('div.facts')
var currentFactIndex = -1;

function updateFact(handle) {
  let container = handle.closest('div.facts');
  let content = container.querySelector('p[data-facts]');
  let facts = JSON.parse(content.dataset.facts);
  
  currentFactIndex = currentFactIndex == -1
    ? Math.floor(Math.random() * facts.length)
    : (currentFactIndex + 1) % facts.length;
  let fact = facts[currentFactIndex]
  console.log(fact)
  content.textContent = facts[currentFactIndex];
}

window.updateFact = updateFact;
facts.forEach(container => updateFact(container))