/**
 * Baracca - charte.js (commun à tous les sites baracca.fr)
 * Uniquement les comportements graphiques communs :
 *  - pied de page fixe « révélé » en bas de page (variable --footer-h)
 * Le menu mobile (#mobile-menu-btn / #mobile-menu) est géré par le
 * script.js propre à chaque site (chargé après) : ne PAS en remettre
 * un ici, sinon le double toggle('hidden') annule le clic sur le bouton.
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
})();
