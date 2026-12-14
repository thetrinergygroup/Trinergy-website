// Mobile menu, dropdowns, footer year, and state refund lookup
(function () {
  var toggle = document.querySelector('.menu-toggle');
  var nav = document.getElementById('site-nav');
  if (toggle && nav) {
    toggle.addEventListener('click', function () {
      var open = nav.classList.toggle('open');
      toggle.setAttribute('aria-expanded', open);
    });
  }
  document.querySelectorAll('.sub-toggle').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var li = btn.parentElement;
      var open = li.classList.toggle('open');
      btn.setAttribute('aria-expanded', open);
    });
  });
  document.querySelectorAll('[data-year]').forEach(function (el) {
    el.textContent = new Date().getFullYear();
  });

  // STATE REFUND LINKS
  // Add each state's official "Where's my refund" page here as you confirm it,
  // e.g. "Alabama": "https://...". States not listed show a fallback message.
  var STATE_REFUND_LINKS = {
    "Georgia": "https://dor.georgia.gov/wheres-my-refund"
  };

  var form = document.getElementById('state-refund');
  if (form) {
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      var state = document.getElementById('state-select').value;
      var msg = document.getElementById('state-msg');
      if (!state) { msg.textContent = 'Please select a state.'; return; }
      var url = STATE_REFUND_LINKS[state];
      if (url) {
        msg.textContent = '';
        window.open(url, '_blank', 'noopener');
      } else {
        msg.innerHTML = 'Please visit the ' + state + ' Department of Revenue website to check your refund, or <a href="/contact/">contact us</a> and we’ll help.';
      }
    });
  }
})();
