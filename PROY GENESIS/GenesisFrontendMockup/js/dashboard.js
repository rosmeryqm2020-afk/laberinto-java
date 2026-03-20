const usuarioActual = JSON.parse(localStorage.getItem("usuarioActual") || "null");
const userNameLabel = document.getElementById("userNameLabel");
const btnLogout = document.getElementById("btnLogout");

if (!usuarioActual) {
  window.location.href = "index.html";
}

if (userNameLabel && usuarioActual) {
  userNameLabel.textContent = usuarioActual.nombreCompleto || usuarioActual.NombreCompleto || usuarioActual.email || "";
}

// Navegación entre secciones
const sidebarItems = document.querySelectorAll(".sidebar nav li");
const sections = {
  inicio: document.getElementById("sec-inicio"),
  mascotas: document.getElementById("sec-mascotas"),
  adopciones: document.getElementById("sec-adopciones"),
  donaciones: document.getElementById("sec-donaciones"),
  voluntarios: document.getElementById("sec-voluntarios"),
  alertas: document.getElementById("sec-alertas")
};
const sectionTitle = document.getElementById("sectionTitle");

sidebarItems.forEach((item) => {
  item.addEventListener("click", () => {
    sidebarItems.forEach((i) => i.classList.remove("active"));
    item.classList.add("active");

    const sectionKey = item.getAttribute("data-section");
    mostrarSeccion(sectionKey);
  });
});

function mostrarSeccion(key) {
  Object.keys(sections).forEach((k) => {
    sections[k].classList.remove("visible");
  });
  sections[key].classList.add("visible");

  const titles = {
    inicio: "Panel principal",
    mascotas: "Gestión de mascotas",
    adopciones: "Solicitudes de adopción",
    donaciones: "Donaciones",
    voluntarios: "Voluntarios",
    alertas: "Alertas"
  };
  sectionTitle.textContent = titles[key] || "Panel";
}

// Cerrar sesión
btnLogout.addEventListener("click", () => {
  localStorage.removeItem("usuarioActual");
  window.location.href = "index.html";
});

// ---------- DASHBOARD DATA ----------

const statMascotas = document.getElementById("statMascotas");
const statAdopciones = document.getElementById("statAdopciones");
const statDonaciones = document.getElementById("statDonaciones");

async function cargarResumen() {
  try {
    const mascotas = await apiRequest("/mascotas");
    const adopciones = await apiRequest("/adopciones");
    const hoy = new Date();
    const year = hoy.getFullYear();
    const month = hoy.getMonth() + 1;
    const resumenDon = await apiRequest(`/donaciones/resumen-mensual?year=${year}&month=${month}`);

    statMascotas.textContent = mascotas.length;
    statAdopciones.textContent = adopciones.length;
    statDonaciones.textContent = resumenDon.ingresos?.toFixed(2) ?? "0.00";
  } catch (err) {
    console.error(err);
  }
}

// ---------- MASCOTAS ----------
const tablaMascotas = document.getElementById("tablaMascotas");
const btnNuevaMascota = document.getElementById("btnNuevaMascota");
const modalMascota = document.getElementById("modalMascota");
const closeMascota = document.getElementById("closeMascota");
const formMascota = document.getElementById("formMascota");
const msgMascota = document.getElementById("msgMascota");

btnNuevaMascota.addEventListener("click", () => {
  modalMascota.classList.remove("hidden");
});

closeMascota.addEventListener("click", () => {
  modalMascota.classList.add("hidden");
  msgMascota.textContent = "";
});

async function cargarMascotas() {
  try {
    const mascotas = await apiRequest("/mascotas");
    tablaMascotas.innerHTML = "";
    mascotas.forEach((m) => {
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${m.codigo}</td>
        <td>${m.nombre}</td>
        <td>${m.especie}</td>
        <td>${m.raza ?? ""}</td>
        <td>${m.estado}</td>
      `;
      tablaMascotas.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
}

formMascota.addEventListener("submit", async (e) => {
  e.preventDefault();
  msgMascota.textContent = "";
  msgMascota.className = "message";

  const body = {
    nombre: document.getElementById("mNombre").value,
    especie: document.getElementById("mEspecie").value,
    raza: document.getElementById("mRaza").value,
    edad: parseInt(document.getElementById("mEdad").value || "0"),
    estadoSalud: document.getElementById("mSalud").value,
    usuarioRegistroId: usuarioActual.id || usuarioActual.Id || 1
  };

  try {
    const res = await apiRequest("/mascotas", {
      method: "POST",
      body: JSON.stringify(body)
    });
    msgMascota.textContent = res.mensaje || "Mascota registrada.";
    msgMascota.classList.add("success");
    await cargarMascotas();
    await cargarResumen();
  } catch (err) {
    msgMascota.textContent = "Error: " + err.message;
    msgMascota.classList.add("error");
  }
});

// ---------- ADOPCIONES ----------
const tablaAdopciones = document.getElementById("tablaAdopciones");

async function cargarAdopciones() {
  try {
    const adopciones = await apiRequest("/adopciones");
    tablaAdopciones.innerHTML = "";
    adopciones.forEach((a) => {
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${a.mascota?.nombre ?? ""}</td>
        <td>${a.nombrePostulante}</td>
        <td>${a.emailPostulante}</td>
        <td>${a.estado}</td>
      `;
      tablaAdopciones.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
}

// ---------- DONACIONES ----------
const tablaDonaciones = document.getElementById("tablaDonaciones");
const btnNuevaDonacion = document.getElementById("btnNuevaDonacion");
const modalDonacion = document.getElementById("modalDonacion");
const closeDonacion = document.getElementById("closeDonacion");
const formDonacion = document.getElementById("formDonacion");
const msgDonacion = document.getElementById("msgDonacion");

btnNuevaDonacion.addEventListener("click", () => {
  modalDonacion.classList.remove("hidden");
});

closeDonacion.addEventListener("click", () => {
  modalDonacion.classList.add("hidden");
  msgDonacion.textContent = "";
});

async function cargarDonaciones() {
  try {
    const donaciones = await apiRequest("/donaciones");
    tablaDonaciones.innerHTML = "";
    donaciones.forEach((d) => {
      const fecha = d.fecha ? new Date(d.fecha).toLocaleDateString() : "";
      const monto = d.monto != null ? d.monto.toFixed(2) : "";
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${d.donanteNombre}</td>
        <td>${d.tipo}</td>
        <td>${monto}</td>
        <td>${fecha}</td>
      `;
      tablaDonaciones.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
}

formDonacion.addEventListener("submit", async (e) => {
  e.preventDefault();
  msgDonacion.textContent = "";
  msgDonacion.className = "message";

  const body = {
    donanteNombre: document.getElementById("dNombre").value,
    donanteEmail: document.getElementById("dEmail").value || null,
    tipo: document.getElementById("dTipo").value,
    monto: parseFloat(document.getElementById("dMonto").value || "0"),
    detalle: document.getElementById("dDetalle").value,
    usuarioRegistroId: usuarioActual.id || usuarioActual.Id || 1
  };

  try {
    const res = await apiRequest("/donaciones", {
      method: "POST",
      body: JSON.stringify(body)
    });
    msgDonacion.textContent = res || "Donación registrada.";
    msgDonacion.classList.add("success");
    await cargarDonaciones();
    await cargarResumen();
  } catch (err) {
    msgDonacion.textContent = "Error: " + err.message;
    msgDonacion.classList.add("error");
  }
});

// ---------- VOLUNTARIOS ----------
const tablaVoluntarios = document.getElementById("tablaVoluntarios");

async function cargarVoluntarios() {
  try {
    const voluntarios = await apiRequest("/voluntarios");
    tablaVoluntarios.innerHTML = "";
    voluntarios.forEach((v) => {
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${v.nombre}</td>
        <td>${v.telefono}</td>
        <td>${v.rol}</td>
        <td>${v.turno}</td>
      `;
      tablaVoluntarios.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
}

// ---------- ALERTAS ----------
const listaAlertas = document.getElementById("listaAlertas");

async function cargarAlertas() {
  try {
    const alertas = await apiRequest("/alertas");
    listaAlertas.innerHTML = "";
    alertas.forEach((a) => {
      const li = document.createElement("li");
      li.textContent = `${a.titulo} — ${a.mensaje}`;
      listaAlertas.appendChild(li);
    });
  } catch (err) {
    console.error(err);
  }
}

// Carga inicial
(async function init() {
  mostrarSeccion("inicio");
  await Promise.all([
    cargarResumen(),
    cargarMascotas(),
    cargarAdopciones(),
    cargarDonaciones(),
    cargarVoluntarios(),
    cargarAlertas()
  ]);
})();
