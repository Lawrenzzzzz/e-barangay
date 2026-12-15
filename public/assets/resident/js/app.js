// Mobile navigation toggle
(function () {
  var toggle = document.getElementById('nav-toggle');
  var nav = document.getElementById('main-nav');
  if (!toggle || !nav) return;

  function setOpen(open) {
    nav.classList.toggle('open', open);
    toggle.setAttribute('aria-expanded', String(open));
  }

  toggle.addEventListener('click', function () {
    setOpen(!nav.classList.contains('open'));
  });

  Array.prototype.forEach.call(nav.querySelectorAll('a'), function (link) {
    link.addEventListener('click', function () { setOpen(false); });
  });

  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') setOpen(false);
  });

  window.addEventListener('resize', function () {
    if (window.innerWidth > 860) setOpen(false);
  });
})();

// Sign out
(function () {
  async function signOut(button) {
    button.disabled = true;
    try {
      var sessionResponse = await fetch((window.EB_BASE || '') + '/api/session', {
        headers: { Accept: 'application/json' },
        credentials: 'same-origin',
      });
      var session = await sessionResponse.json();
      var logoutResponse = await fetch((window.EB_BASE || '') + '/api/logout', {
        method: 'POST',
        headers: {
          Accept: 'application/json',
          'Content-Type': 'application/json',
          'X-CSRF-Token': session.csrf || '',
        },
        credentials: 'same-origin',
      });
      var result = await logoutResponse.json();
      location.href = result.redirect || (window.EB_BASE || '') + '/login';
    } catch (error) {
      location.href = (window.EB_BASE || '') + '/login';
    } finally {
      button.disabled = false;
    }
  }

  document.addEventListener('click', function (event) {
    var target = event.target;
    while (target && target !== document) {
      if (target.id === 'signout' || target.hasAttribute('data-signout')) {
        event.preventDefault();
        var nav = document.getElementById('main-nav');
        var toggle = document.getElementById('nav-toggle');
        if (nav) nav.classList.remove('open');
        if (toggle) toggle.setAttribute('aria-expanded', 'false');
        signOut(target);
        return;
      }
      target = target.parentNode;
    }
  });
})();
