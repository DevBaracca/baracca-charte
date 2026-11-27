/**
 * Baracca - charte.js (commun à tous les sites baracca.fr)
 * Uniquement les comportements graphiques communs :
 *  - menu mobile (bouton #mobile-menu-btn / #mobile-menu)
 *  - pied de page fixe « révélé » en bas de page (variable --footer-h)
 * Chaque site garde son propre script.js (chargé après) pour le reste.
 */
(function () {
  // Pied de page fixe : on reporte sa hauteur réelle dans --footer-h
  var f = document.getElementById('footer');
  function majFooter() {
    if (f) document.body.style.setProperty('--footer-h', f.offsetHeight + 'px');
  }
  majFooter();
  window.addEventListener('load', majFooter);
  window.addEventListener('resize', majFooter);
  if (window.ResizeObserver && f) { new ResizeObserver(majFooter).observe(f); }
  if (document.fonts && document.fonts.ready) { document.fonts.ready.then(majFooter); }

  // Menu mobile
  var btn = document.getElementById('mobile-menu-btn');
  var menu = document.getElementById('mobile-menu');
  if (btn && menu) {
    btn.addEventListener('click', function () { menu.classList.toggle('hidden'); });
  }
})();
