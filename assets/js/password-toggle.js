/* Show / hide button on every password field. Plain JS, so it also runs on pages without jQuery. */
(function () {
  'use strict';
  function label(btn, shown) {
    btn.setAttribute('aria-label', shown ? 'Hide password' : 'Show password');
    btn.setAttribute('aria-pressed', shown ? 'true' : 'false');
    btn.title = shown ? 'Hide password' : 'Show password';
    btn.firstChild.className = 'fa-solid ' + (shown ? 'fa-eye-slash' : 'fa-eye');
  }
  function set(input, shown) {
    input.type = shown ? 'text' : 'password';
    label(input.nextElementSibling, shown);
  }
  function add(input) {
    // keeps form error messages below the field, outside the wrapper
    input.parentElement.setAttribute('data-field-wrap', '');
    var wrap = document.createElement('span');
    wrap.className = 'ny-pw';
    input.parentNode.insertBefore(wrap, input);
    wrap.appendChild(input);
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.className = 'ny-pw-btn';
    btn.appendChild(document.createElement('i'));
    wrap.appendChild(btn);
    label(btn, false);
    btn.addEventListener('click', function (e) { e.preventDefault(); set(input, input.type === 'password'); });
    // hide again on submit and reset
    if (input.form) ['submit', 'reset'].forEach(function (ev) { input.form.addEventListener(ev, function () { set(input, false); }); });
  }
  document.querySelectorAll('input[type="password"]').forEach(add);
})();
