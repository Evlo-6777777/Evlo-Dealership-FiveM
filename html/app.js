const app = document.getElementById('app');
const shopName = document.getElementById('shop-name');
const balanceEl = document.getElementById('balance');
const catList = document.getElementById('cat-list');
const vehCount = document.getElementById('veh-count');
const vehList = document.getElementById('veh-list');
const search = document.getElementById('search');
const colorsEl = document.getElementById('colors');
const toast = document.getElementById('toast');

const dBrand = document.getElementById('d-brand');
const dName = document.getElementById('d-name');
const dPrice = document.getElementById('d-price');
const dDesc = document.getElementById('d-desc');

const stSpeed = document.getElementById('st-speed');
const stAccel = document.getElementById('st-accel');
const stBrake = document.getElementById('st-brake');
const stHand = document.getElementById('st-hand');

let categories = [];
let vehicles = [];
let colors = [];
let activeCat = 'all';
let activeVeh = null;
let activeColor = null;

function money(n) {
  return '$' + Number(n || 0).toLocaleString('en-US');
}

function post(endpoint, body = {}) {
  return fetch(`https://${GetParentResourceName()}/${endpoint}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(body)
  });
}

function setStats(s) {
  if (!s) return;
  stSpeed.style.width = `${s.speed || 50}%`;
  stAccel.style.width = `${s.accel || 50}%`;
  stBrake.style.width = `${s.braking || 50}%`;
  stHand.style.width = `${s.handling || 50}%`;
}

function showToast(msg) {
  toast.textContent = msg;
  toast.classList.remove('hidden');
  setTimeout(() => toast.classList.add('hidden'), 2600);
}

function selectVehicle(v) {
  activeVeh = v;
  dBrand.textContent = v.brand;
  dName.textContent = v.name;
  dPrice.textContent = money(v.price);
  dDesc.textContent = v.desc || '';

  document.querySelectorAll('.veh-card').forEach((c) => {
    c.classList.toggle('active', c.dataset.model === v.model);
  });

  post('selectVehicle', { model: v.model })
    .then((r) => r.json())
    .then((stats) => setStats(stats))
    .catch(() => {});
}

function renderCategories() {
  catList.innerHTML = '';
  categories.forEach((c) => {
    const b = document.createElement('button');
    b.className = 'cat-btn' + (c.id === activeCat ? ' active' : '');
    b.textContent = c.label;
    b.onclick = () => {
      activeCat = c.id;
      renderCategories();
      renderVehicles();
    };
    catList.appendChild(b);
  });
}

function renderVehicles() {
  const q = search.value.trim().toLowerCase();
  const filtered = vehicles.filter((v) => {
    const okCat = activeCat === 'all' || v.category === activeCat;
    const okSearch = `${v.brand} ${v.name}`.toLowerCase().includes(q);
    return okCat && okSearch;
  });

  vehCount.textContent = `${filtered.length} Vehicles`;
  vehList.innerHTML = '';

  filtered.forEach((v) => {
    const card = document.createElement('div');
    card.className = 'veh-card' + (activeVeh && activeVeh.model === v.model ? ' active' : '');
    card.dataset.model = v.model;
    card.innerHTML = `<div class="v-title">${v.brand} ${v.name}</div><div class="v-price">${money(v.price)}</div>`;
    card.onclick = () => selectVehicle(v);
    vehList.appendChild(card);
  });
}

function renderColors() {
  colorsEl.innerHTML = '';
  colors.forEach((c) => {
    const s = document.createElement('div');
    s.className = 'swatch' + (c.id === activeColor ? ' active' : '');
    s.style.background = c.hex;
    s.onclick = () => {
      activeColor = c.id;
      renderColors();
      post('selectColor', { id: c.id });
    };
    colorsEl.appendChild(s);
  });
}

search.addEventListener('input', renderVehicles);
document.getElementById('btn-close').onclick = () => post('close');
document.getElementById('btn-test').onclick = () => {
  if (activeVeh) post('testDrive', { model: activeVeh.model });
};
document.getElementById('btn-buy').onclick = () => {
  if (activeVeh) post('buy', { model: activeVeh.model });
};

window.addEventListener('message', ({ data: msg }) => {
  if (!msg) return;

  if (msg.action === 'open' && msg.data) {
    const d = msg.data;
    shopName.textContent = d.shopName || 'Dealership';
    balanceEl.textContent = money(d.balance);
    categories = d.categories || [];
    vehicles = d.vehicles || [];
    colors = d.colors || [];
    activeCat = 'all';
    activeColor = colors[0] ? colors[0].id : null;

    renderCategories();
    renderColors();
    renderVehicles();

    if (vehicles[0]) {
      activeVeh = vehicles[0];
      dBrand.textContent = activeVeh.brand;
      dName.textContent = activeVeh.name;
      dPrice.textContent = money(activeVeh.price);
      dDesc.textContent = activeVeh.desc || '';
      setStats(d.initialStats);
      renderVehicles();
    }

    app.classList.remove('hidden');
    return;
  }

  if (msg.action === 'notify') {
    showToast(msg.text || 'Error');
    return;
  }

  if (msg.action === 'close') {
    app.classList.add('hidden');
  }
});

window.addEventListener('keydown', (e) => {
  if (e.key === 'Escape' && !app.classList.contains('hidden')) {
    post('close');
  }
});
