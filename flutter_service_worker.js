'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "7af2de77a56de6728c6ad7e64a8bb8bf",
"assets/AssetManifest.bin.json": "79625a91e5ba50b785a1c77a7e9074be",
"assets/AssetManifest.json": "f90c1ba51f6adf7d9596557cbe959a17",
"assets/assets/certificates/captcha.png": "1f92117274a1f56becf20b3273f43e3e",
"assets/assets/certificates/cook.png": "01ca80e302baa4e0fe5061325a6dd8bb",
"assets/assets/certificates/dance.png": "9c45480b946ce115118b7c2265ee28cf",
"assets/assets/certificates/rangoli.png": "90221248607121941598b073704ccf36",
"assets/assets/certificates/singing.png": "5db244ff00ba90353824b7e00fcdc557",
"assets/assets/certificates/speech.png": "1e2fa39371a2d6bf093750e9c1e8b9ed",
"assets/assets/clubs/captcha.png": "d8f4622ada1cf86697d014212ece073c",
"assets/assets/clubs/chords.png": "4753cb0d80908901605121de615288d5",
"assets/assets/clubs/literacy.png": "9c558bdbb9dbf9b6451a2ef78ac91b7d",
"assets/assets/clubs/mask.png": "250daf93af2626e31a4ef93f7560e5a9",
"assets/assets/clubs/peltte.png": "100d7b10b908874fd3cb926adc84650e",
"assets/assets/clubs/razzle.png": "b78f968bc34ef2876da51b5d49c31483",
"assets/assets/clubs/speaker.png": "281e981b16dba1eed4e5aac6b68383c5",
"assets/assets/competitions/ascend.png": "d2c0707e16f27052ba6853ffdb1745ef",
"assets/assets/competitions/coding.png": "fd253dedd43a7942977760f6f1eddff7",
"assets/assets/competitions/cook.png": "5ec120a1725f3033857610625c65730f",
"assets/assets/competitions/dance.png": "bb573d77b2b903fa4fc26d379d8e8b86",
"assets/assets/competitions/debate.png": "e38a29d6ce54f93d0d9c17b86f34b782",
"assets/assets/competitions/epic.png": "515a24a7ccc9403e3314157fe15810d3",
"assets/assets/competitions/fasion.png": "f0feeae760190bb7a9491a1a023130a6",
"assets/assets/competitions/hackathon.png": "029e5dd6b6a1f6e9d5892b430d511d68",
"assets/assets/competitions/marathon.png": "71197ea65ba48f6c1bccc869dfbd6d8c",
"assets/assets/competitions/photo.png": "465de6e33523653f1535567bc0e0cea5",
"assets/assets/competitions/poetry.png": "02e885d3d5aa1eac81406519d4da4ac5",
"assets/assets/competitions/robo.png": "d746eaedb0972a294904de29dd392620",
"assets/assets/competitions/scie.png": "bf0f74ef06e40685a97189740fe86801",
"assets/assets/competitions/short.png": "352ec08024bcb9eb1e96bba3fe918074",
"assets/assets/icons/icon.png": "f013f31fcf5b65dbcbc8b9559f5feae5",
"assets/assets/images/logo.png": "d0c9c29134a81b6ff2890ff46f3239cc",
"assets/assets/images1/sing.png": "71b8c60ede117ef7a0efbdbd70cda982",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "37a05e0e208f5e2c40f00dde1f259b3f",
"assets/NOTICES": "4095e8be31ebd4fbcc381ce809d59161",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "728b2d477d9b8c14593d4f9b82b484f3",
"canvaskit/canvaskit.js.symbols": "bdcd3835edf8586b6d6edfce8749fb77",
"canvaskit/canvaskit.wasm": "7a3f4ae7d65fc1de6a6e7ddd3224bc93",
"canvaskit/chromium/canvaskit.js": "8191e843020c832c9cf8852a4b909d4c",
"canvaskit/chromium/canvaskit.js.symbols": "b61b5f4673c9698029fa0a746a9ad581",
"canvaskit/chromium/canvaskit.wasm": "f504de372e31c8031018a9ec0a9ef5f0",
"canvaskit/skwasm.js": "ea559890a088fe28b4ddf70e17e60052",
"canvaskit/skwasm.js.symbols": "e72c79950c8a8483d826a7f0560573a1",
"canvaskit/skwasm.wasm": "39dd80367a4e71582d234948adc521c0",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "83d881c1dbb6d6bcd6b42e274605b69c",
"flutter_bootstrap.js": "817e0eddc5f02ba1cbaff21377e3f231",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "0124f59f5bfe410203336ad134729e7b",
"/": "0124f59f5bfe410203336ad134729e7b",
"main.dart.js": "cea9f5ce58b9d350309e007029f9393f",
"manifest.json": "4406973b7df799632f0428dce9dda59c",
"version.json": "b736e9fdc80b7515412a91d4e301eb8a"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
