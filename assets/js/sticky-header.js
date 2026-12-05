/*
 * Stacked (mobile / vertical) layout: once the header's nav
 * (Home — Research — Notes — Personal — CV) has scrolled out of view, a compact
 * fixed bar containing only that nav, centered, slides in at the top of the screen.
 *
 * The bar is a copy of the header's <h5> nav, built here so the markup isn't
 * duplicated on every page. It's only displayed in the stacked layout
 * (max-width: 880px in main.css); the sidebar layout never shows it.
 */
(function () {

	var header = document.getElementById('header');
	var nav = header && header.querySelector('h5');

	if (!header || !nav)
		return;

	var bar = document.createElement('div');
	bar.id = 'nav-bar';
	bar.setAttribute('aria-hidden', 'true');
	bar.appendChild(nav.cloneNode(true));

	[].forEach.call(bar.querySelectorAll('a'), function (a) {
		a.setAttribute('tabindex', '-1');
	});

	document.body.appendChild(bar);

	function update() {

		var show = window.innerWidth <= 880 && nav.getBoundingClientRect().bottom < 0;

		bar.classList.toggle('visible', show);

	}

	window.addEventListener('scroll', update, { passive: true });
	window.addEventListener('resize', update);
	window.addEventListener('load', update);

	update();

})();
