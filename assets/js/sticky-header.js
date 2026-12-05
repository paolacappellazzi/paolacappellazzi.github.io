/*
 * Stacked (mobile / vertical) layout: keep only the nav bar
 * (Home — Research — Notes — Personal — CV) pinned to the top of the screen
 * while scrolling. The avatar, name and subtitle scroll away.
 *
 * The header is made `position: sticky` in CSS (max-width: 880px). Here we set
 * its `top` to a negative offset so that only the bottom part (the nav)
 * stays visible once everything above it has scrolled out of view.
 */
(function () {

	var header = document.getElementById('header');
	var nav = header && header.querySelector('h5');

	if (!header || !nav)
		return;

	function update() {

		if (window.innerWidth > 880) {
			header.style.top = '';
			return;
		}

		// Hide everything above the nav, leaving a little padding above it.
		var hidden = nav.offsetTop - 14;

		header.style.top = (-Math.max(hidden, 0)) + 'px';

	}

	window.addEventListener('resize', update);
	window.addEventListener('load', update);
	document.addEventListener('DOMContentLoaded', update);

	if (document.fonts && document.fonts.ready)
		document.fonts.ready.then(update);

})();
