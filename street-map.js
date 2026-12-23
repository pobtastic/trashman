// Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
(function () {
  function init() {
    var el = document.getElementById('street-map-viewer');
    var img = el && el.querySelector('img');
    // The plain image is left in place if the viewer can't be used.
    if (!img || typeof OpenSeadragon === 'undefined') {
      return;
    }
    var url = img.src;
    el.removeChild(img);
    el.className += ' street-map-active';
    var viewer = OpenSeadragon({
      element: el,
      prefixUrl: '',
      tileSources: { type: 'image', url: url },
      background: '#445566',
      showNavigationControl: false,
      showNavigator: true,
      navigatorPosition: 'TOP_LEFT',
      navigatorAutoFade: false,
      navigatorBackground: '#445566',
      navigatorWidth: '180px',
      navigatorHeight: '60px',
      visibilityRatio: 0.8,
      constrainDuringPan: true,
      homeFillsViewer: false,
      minZoomImageRatio: 0.9,
      maxZoomPixelRatio: 6,
      immediateRender: true,
      animationTime: 0.3,
      imageSmoothingEnabled: false,
      gestureSettingsMouse: {
        clickToZoom: false,
        dblClickToZoom: true,
        flickEnabled: true
      }
    });
    viewer.addHandler('open', function () {
      var viewport = viewer.viewport;
      var image = viewer.world.getItemAt(0).getContentSize();
      var box = viewport.getContainerSize();
      // Begin at the start of the first street, at twice the game's own size.
      var width = box.x / 2 / image.x;
      var height = box.y / 2 / image.x;
      viewport.fitBounds(
        new OpenSeadragon.Rect(0, image.y / image.x - height, width, height),
        true);
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
