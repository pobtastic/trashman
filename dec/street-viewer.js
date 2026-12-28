// Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
(function () {
  function openViewer(el, number) {
    var img = el.querySelector('img');
    // The plain image is left in place if the viewer can't be used.
    if (!img || typeof OpenSeadragon === 'undefined') {
      return;
    }
    var url = img.src;
    el.removeChild(img);
    el.className += ' street-active';
    // The overview goes to the side, so that it doesn't cover the street.
    var frame = document.createElement('div');
    frame.className = 'street-frame';
    el.parentNode.insertBefore(frame, el);
    frame.appendChild(el);
    var overview = document.createElement('div');
    overview.className = 'street-overview';
    var navigator = document.createElement('div');
    navigator.id = 'street-navigator-' + number;
    navigator.className = 'street-navigator';
    overview.appendChild(navigator);
    frame.appendChild(overview);
    var viewer = OpenSeadragon({
      element: el,
      prefixUrl: '',
      drawer: 'canvas',
      tileSources: { type: 'image', url: url },
      background: '#000000',
      showNavigationControl: false,
      showNavigator: true,
      navigatorId: navigator.id,
      navigatorAutoFade: false,
      navigatorBackground: '#000000',
      navigatorOpacity: 1,
      visibilityRatio: 1,
      constrainDuringPan: true,
      homeFillsViewer: false,
      minZoomImageRatio: 1,
      maxZoomPixelRatio: 3,
      minScrollDeltaTime: -1,
      immediateRender: true,
      animationTime: 0.3,
      imageSmoothingEnabled: false,
      gestureSettingsMouse: {
        clickToZoom: false,
        dblClickToZoom: true,
        flickEnabled: true
      }
    });
    // There are several viewers on the page, so the wheel only zooms while Ctrl
    // or Cmd is held down (or for a pinch). Otherwise it scrolls the page.
    viewer.addHandler('canvas-scroll', function (event) {
      var original = event.originalEvent;
      if (!original.ctrlKey && !original.metaKey) {
        event.preventDefaultAction = true;
        event.preventDefault = false;
      }
    });
    viewer.addHandler('open', function () {
      var viewport = viewer.viewport;
      var image = viewer.world.getItemAt(0).getContentSize();
      var box = viewport.getContainerSize();
      // Begin at the bottom, where the street starts, with its full width in
      // view.
      var height = box.y / box.x;
      viewport.fitBounds(
        new OpenSeadragon.Rect(0, image.y / image.x - height, 1, height), true);
    });
  }

  function init() {
    var viewers = document.querySelectorAll('.street-viewer');
    for (var i = 0; i < viewers.length; i++) {
      openViewer(viewers[i], i);
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
