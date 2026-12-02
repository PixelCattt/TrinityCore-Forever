// Paste this into your Browser Console to extract all Pins from a WoW-Head Map View.
// URL-Shema: https://www.wowhead.com/forever/npc=<id>#map

(() => {
  const number = value => Number.parseFloat(String(value).replace('%', '').trim());
  const coordinate = (element, names) => {
    for (const name of names) {
      const value = element.dataset[name] ?? element.getAttribute(`data-${name}`) ?? element.getAttribute(name);
      if (value !== null && Number.isFinite(number(value))) return number(value);
    }
    return null;
  };
  const pins = [...document.querySelectorAll('.pin')].map((element, index) => {
    const style = getComputedStyle(element);
    let left = coordinate(element, ['x', 'xpos', 'mapX', 'coordinateX', 'coordX']);
    let top = coordinate(element, ['y', 'ypos', 'mapY', 'coordinateY', 'coordY']);
    if (left === null && element.style.left) left = number(element.style.left);
    if (top === null && element.style.top) top = number(element.style.top);

    if (left === null || top === null) {
      const map = element.closest('[class*="map"], [id*="map"]');
      const mapRect = map?.getBoundingClientRect();
      const pinRect = element.getBoundingClientRect();
      if (mapRect?.width && mapRect?.height) {
        left = (pinRect.left - mapRect.left) / mapRect.width * 100;
        top = (pinRect.top - mapRect.top) / mapRect.height * 100;
      } else {
        left = number(style.left);
        top = number(style.top);
      }
    }

    const data = {
      index: index + 1,
      left,
      top,
    };

    for (const key of ['map', 'mapId', 'zone', 'id', 'title', 'href']) {
      const value = element.dataset[key] ?? element.getAttribute(key);
      if (value) data[key] = value;
    }
    return data;
  }).filter(pin => Number.isFinite(pin.left) && Number.isFinite(pin.top));

  const output = JSON.stringify(pins, null, 2);
  console.log(`Extracted ${pins.length} Pin(s)`);
  console.table(pins);
  if (typeof copy === 'function') copy(output);
  return output;
})();
