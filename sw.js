/**
 * Copyright 2018 Google Inc. All Rights Reserved.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *     http://www.apache.org/licenses/LICENSE-2.0
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// If the loader is already loaded, just stop.
if (!self.define) {
  let registry = {};

  // Used for `eval` and `importScripts` where we can't get script URL by other means.
  // In both cases, it's safe to use a global var because those functions are synchronous.
  let nextDefineUri;

  const singleRequire = (uri, parentUri) => {
    uri = new URL(uri + ".js", parentUri).href;
    return registry[uri] || (
      
        new Promise(resolve => {
          if ("document" in self) {
            const script = document.createElement("script");
            script.src = uri;
            script.onload = resolve;
            document.head.appendChild(script);
          } else {
            nextDefineUri = uri;
            importScripts(uri);
            resolve();
          }
        })
      
      .then(() => {
        let promise = registry[uri];
        if (!promise) {
          throw new Error(`Module ${uri} didn’t register its module`);
        }
        return promise;
      })
    );
  };

  self.define = (depsNames, factory) => {
    const uri = nextDefineUri || ("document" in self ? document.currentScript.src : "") || location.href;
    if (registry[uri]) {
      // Module is already loading or loaded.
      return;
    }
    let exports = {};
    const require = depUri => singleRequire(depUri, uri);
    const specialDeps = {
      module: { uri },
      exports,
      require
    };
    registry[uri] = Promise.all(depsNames.map(
      depName => specialDeps[depName] || require(depName)
    )).then(deps => {
      factory(...deps);
      return exports;
    });
  };
}
define(['./workbox-8d0d8005'], (function (workbox) { 'use strict';

  self.skipWaiting();
  workbox.clientsClaim();
  /**
   * The precacheAndRoute() method efficiently caches and responds to
   * requests for URLs in the manifest.
   * See https://goo.gl/S9QRab
   */
  workbox.precacheAndRoute([{
    "url": "pwa-maskable-512x512.png",
    "revision": "2d775b180efd7470b411f67e87c55b6d"
  }, {
    "url": "pwa-512x512.png",
    "revision": "2d775b180efd7470b411f67e87c55b6d"
  }, {
    "url": "pwa-192x192.png",
    "revision": "bc832424f9b6c5d7be491cff32bd18d5"
  }, {
    "url": "index.html",
    "revision": "1285182b455934cd86ee6815e2d1132c"
  }, {
    "url": "index-cFboRvzy.css",
    "revision": null
  }, {
    "url": "index-8Tg49KzI.js",
    "revision": null
  }, {
    "url": "icon.svg",
    "revision": "1208bd644562e553da0adcda84ab2cff"
  }, {
    "url": "favicon.ico",
    "revision": "66b7bfee0a98d719dfcaf6301134be99"
  }, {
    "url": "apple-touch-icon.png",
    "revision": "04451cd4705be667a7dcdb47bc2bbdd9"
  }, {
    "url": "manifest.webmanifest",
    "revision": "96b2c5a6e87e8bb89e154aecc6799bbc"
  }], {
    "ignoreURLParametersMatching": [/^portal$/, /^invoice$/, /^utm_/, /^fbclid$/]
  });
  workbox.cleanupOutdatedCaches();
  workbox.registerRoute(new workbox.NavigationRoute(workbox.createHandlerBoundToURL("index.html"), {
    denylist: [/^\/api\//, /^\/downloads\//, /^\/download-/, /\.(zip|tar\.gz|gz|json)$/i]
  }));
  workbox.registerRoute(({
    request,
    sameOrigin,
    url
  }) => sameOrigin && request.mode === "navigate" && !url.pathname.startsWith("/api/") && !url.pathname.startsWith("/downloads/") && !url.pathname.startsWith("/download-") && !/\.(zip|tar\.gz|gz|json)$/i.test(url.pathname), new workbox.NetworkFirst({
    "cacheName": "erp-pages-cache-v1",
    "networkTimeoutSeconds": 3,
    plugins: [new workbox.ExpirationPlugin({
      maxEntries: 30,
      maxAgeSeconds: 2592000
    }), new workbox.CacheableResponsePlugin({
      statuses: [0, 200]
    })]
  }), 'GET');
  workbox.registerRoute(({
    request,
    sameOrigin,
    url
  }) => sameOrigin && request.mode !== "navigate" && !url.pathname.startsWith("/api/") && !url.pathname.startsWith("/downloads/") && !url.pathname.startsWith("/download-") && !/\.(zip|tar\.gz|gz)$/i.test(url.pathname), new workbox.NetworkFirst({
    "cacheName": "erp-app-runtime-v1",
    "networkTimeoutSeconds": 3,
    plugins: [new workbox.ExpirationPlugin({
      maxEntries: 600,
      maxAgeSeconds: 2592000
    }), new workbox.CacheableResponsePlugin({
      statuses: [0, 200]
    })]
  }), 'GET');
  workbox.registerRoute(/^https:\/\/fonts\.googleapis\.com\/.*/i, new workbox.CacheFirst({
    "cacheName": "google-fonts-cache",
    plugins: [new workbox.ExpirationPlugin({
      maxEntries: 20,
      maxAgeSeconds: 31536000
    }), new workbox.CacheableResponsePlugin({
      statuses: [0, 200]
    })]
  }), 'GET');
  workbox.registerRoute(/^https:\/\/fonts\.gstatic\.com\/.*/i, new workbox.CacheFirst({
    "cacheName": "gstatic-fonts-cache",
    plugins: [new workbox.ExpirationPlugin({
      maxEntries: 30,
      maxAgeSeconds: 31536000
    }), new workbox.CacheableResponsePlugin({
      statuses: [0, 200]
    })]
  }), 'GET');

}));
