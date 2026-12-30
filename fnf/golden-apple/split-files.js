/* Some files are too big for the CDN, so they are stored as name.part1, name.part2 and so on.
 * This joins them again whenever the game asks for the original name. */
(() => {
  const parts = {
    "assets/extra-dynamics/images/golden/frustsongs/dynamics/characters/muko_fucked.png": 3,
    "assets/extra-dynamics/images/golden/frustsongs/dynamics/fakemuko.png": 2,
    "assets/extra-roupiniphobia/videos/golden/result4.mp4": 2,
    "assets/extra-thunderstorm/images/golden/frustsongs/thunderstorm/thunda/sky.png": 2,
    "assets/extra-y2-thunderstorm/images/golden/frustsongs/y2-thunderstorm/covers/thunda/sky.png": 2,
    "assets/orthogonal/images/golden/orthogonal/spritemap1.png": 2,
    "assets/songs/ferocious/Inst.mp3": 2,
    "assets/songs/nice/Inst.mp3": 2,
    "assets/songs/nice/Voices.mp3": 2
};
  const base = new URL('.', document.currentScript.src).href;
  const types = { png: 'image/png', mp3: 'audio/mpeg', mp4: 'video/mp4' };
  const joined = new Map();
  const nameOf = url => {
    try {
      const full = new URL(url, document.baseURI);
      if (!full.href.startsWith(base)) return null;
      const name = decodeURIComponent((full.origin + full.pathname).slice(base.length));
      return Object.hasOwn(parts, name) ? name : null;
    } catch (_) { return null; }
  };
  const getPart = async (url, tries = 3) => {
    try {
      const response = await fetch(url);
      if (!response.ok) throw new Error(url + ' returned ' + response.status);
      return await response.blob();
    } catch (error) {
      if (tries > 1) return getPart(url, tries - 1);
      throw error;
    }
  };
  const join = name => {
    if (!joined.has(name)) {
      const path = base + name.split('/').map(encodeURIComponent).join('/');
      const work = Promise.all(Array.from({ length: parts[name] }, (_, i) => getPart(`${path}.part${i + 1}`)))
        .then(blobs => URL.createObjectURL(new Blob(blobs, { type: types[name.split('.').pop()] || '' })));
      work.catch(() => joined.delete(name));
      joined.set(name, work);
    }
    return joined.get(name);
  };

  const waiting = new WeakMap();
  for (const proto of [HTMLImageElement.prototype, HTMLMediaElement.prototype]) {
    const src = Object.getOwnPropertyDescriptor(proto, 'src');
    Object.defineProperty(proto, 'src', {
      ...src,
      set(value) {
        const name = nameOf(value);
        if (!name) { waiting.delete(this); src.set.call(this, value); return; }
        const ready = join(name).then(url => {
          if (waiting.get(this) === ready) { waiting.delete(this); src.set.call(this, url); }
        }, error => {
          console.error(error);
          if (waiting.get(this) === ready) { waiting.delete(this); this.dispatchEvent(new Event('error')); }
        });
        waiting.set(this, ready);
      }
    });
  }
  const { play, load } = HTMLMediaElement.prototype;
  HTMLMediaElement.prototype.load = function () { if (!waiting.has(this)) load.call(this); };
  HTMLMediaElement.prototype.play = function () {
    const ready = waiting.get(this);
    return ready ? ready.then(() => play.call(this)) : play.call(this);
  };

  const { open, send, abort } = XMLHttpRequest.prototype;
  const split = new WeakMap();
  XMLHttpRequest.prototype.open = function (method, url, ...rest) {
    const name = nameOf(url);
    if (name) split.set(this, name); else split.delete(this);
    return open.call(this, method, url, ...rest);
  };
  XMLHttpRequest.prototype.send = function (body) {
    const name = split.get(this);
    if (!name) return send.call(this, body);
    join(name).then(url => {
      if (split.get(this) !== name) return;
      open.call(this, 'GET', url, true);
      send.call(this);
    }, error => {
      console.error(error);
      if (split.get(this) === name) this.dispatchEvent(new ProgressEvent('error'));
    });
  };
  XMLHttpRequest.prototype.abort = function () { split.delete(this); return abort.call(this); };
})();
