const usuarioActual = JSON.parse(localStorage.getItem("usuarioActual") || "null");
const userNameLabel = document.getElementById("userNameLabel");
const userAvatar = document.getElementById("userAvatar");
const btnLogout = document.getElementById("btnLogout");

if (!usuarioActual) {
  window.location.href = "index.html";
}

if (userNameLabel && usuarioActual) {
  const nombre = usuarioActual.nombreCompleto || usuarioActual.NombreCompleto || usuarioActual.email || usuarioActual.Email || "";
  userNameLabel.textContent = nombre;
  if (userAvatar && nombre) {
    userAvatar.textContent = nombre.trim()[0].toUpperCase();
  }
}

// Navegación entre secciones
const sidebarItems = document.querySelectorAll(".sidebar-nav li");
const sections = {
  inicio: document.getElementById("sec-inicio"),
  mascotas: document.getElementById("sec-mascotas"),
  adopciones: document.getElementById("sec-adopciones"),
  historial: document.getElementById("sec-historial"),
  voluntarios: document.getElementById("sec-voluntarios"),
  donaciones: document.getElementById("sec-donaciones"),
  alertas: document.getElementById("sec-alertas"),
  reportes: document.getElementById("sec-reportes")
};
const sectionTitle = document.getElementById("sectionTitle");

const titles = {
  inicio: "¡Bienvenido de nuevo, Equipo Génesis!",
  mascotas: "Registro de Mascotas",
  adopciones: "Gestión de Adopciones",
  historial: "Historial Médico",
  voluntarios: "Voluntarios",
  donaciones: "Donaciones y Finanzas",
  alertas: "Alertas y Notificaciones",
  reportes: "Reportes y Estadísticas"
};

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
  sectionTitle.textContent = titles[key] || "Panel";
}

// Cerrar sesión
btnLogout.addEventListener("click", () => {
  localStorage.removeItem("usuarioActual");
  window.location.href = "index.html";
});

// ---------- RESUMEN ----------
const statMascotas = document.getElementById("statMascotas");
const statAdopciones = document.getElementById("statAdopciones");
const statDonaciones = document.getElementById("statDonaciones");
const listaReportes = document.getElementById("listaReportes");

async function cargarResumen() {
  try {
    const mascotas = await apiRequest("/mascotas");
    const adopciones = await apiRequest("/adopciones");
    const hoy = new Date();
    const year = hoy.getFullYear();
    const month = hoy.getMonth() + 1;
    const resumenDon = await apiRequest(`/donaciones/resumen-mensual?year=${year}&month=${month}`);

    const cantMascotas = mascotas.length;
    const cantAdopciones = adopciones.length;
    const ingresos = (resumenDon.ingresos ?? resumenDon.Ingresos ?? 0);
    statMascotas.textContent = cantMascotas;
    statAdopciones.textContent = cantAdopciones;
    statDonaciones.textContent = "Bs " + Number(ingresos).toFixed(2);

    if (listaReportes) {
      listaReportes.innerHTML = "";
      const li1 = document.createElement("li");
      li1.textContent = `Mascotas registradas: ${cantMascotas}`;
      const li2 = document.createElement("li");
      li2.textContent = `Solicitudes de adopción totales: ${cantAdopciones}`;
      const li3 = document.createElement("li");
      const egresos = (resumenDon.egresos ?? resumenDon.Egresos ?? 0);
      const balance = (resumenDon.balance ?? resumenDon.Balance ?? 0);
      li3.textContent = `Ingresos Bs ${Number(ingresos).toFixed(2)} / Egresos Bs ${Number(egresos).toFixed(2)} / Balance Bs ${Number(balance).toFixed(2)}`;
      listaReportes.appendChild(li1);
      listaReportes.appendChild(li2);
      listaReportes.appendChild(li3);
    }
  } catch (err) {
    console.error(err);
  }
}

// ---------- ALERTAS ----------
const listaAlertas = document.getElementById("listaAlertas");
const listaAlertas2 = document.getElementById("listaAlertas2");

async function cargarAlertas() {
  try {
    const alertas = await apiRequest("/alertas");
    const render = (ul) => {
      if (!ul) return;
      ul.innerHTML = "";
      alertas.forEach((a) => {
        const titulo = a.titulo ?? a.Titulo;
        const mensaje = a.mensaje ?? a.Mensaje;
        const li = document.createElement("li");
        li.textContent = `${titulo} — ${mensaje}`;
        ul.appendChild(li);
      });
    };
    render(listaAlertas);
    render(listaAlertas2);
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
  msgMascota.className = "message";
});

async function cargarMascotas() {
  try {
    const mascotas = await apiRequest("/mascotas");
    tablaMascotas.innerHTML = "";
    const selectMascotaHist = document.getElementById("selectMascotaHist");
    if (selectMascotaHist) {
      selectMascotaHist.innerHTML = "";
    }

    mascotas.forEach((m) => {
      const codigo = m.codigo ?? m.Codigo;
      const nombre = m.nombre ?? m.Nombre;
      const especie = m.especie ?? m.Especie;
      const raza = m.raza ?? m.Raza ?? "";
      const estado = m.estado ?? m.Estado ?? "";

      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${codigo}</td>
        <td>${nombre}</td>
        <td>${especie}</td>
        <td>${raza}</td>
        <td>${estado}</td>
      `;
      tablaMascotas.appendChild(tr);

      if (selectMascotaHist) {
        const opt = document.createElement("option");
        opt.value = m.id ?? m.Id;
        opt.textContent = `${codigo} - ${nombre}`;
        selectMascotaHist.appendChild(opt);
      }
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
    msgMascota.textContent = (res && res.mensaje) ? res.mensaje : "Mascota registrada.";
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
      const mascota = a.mascota ?? a.Mascota ?? {};
      const nombreMascota = mascota.nombre ?? mascota.Nombre ?? "";
      const postulante = a.nombrePostulante ?? a.NombrePostulante ?? "";
      const email = a.emailPostulante ?? a.EmailPostulante ?? "";
      const estado = a.estado ?? a.Estado ?? "";

      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${nombreMascota}</td>
        <td>${postulante}</td>
        <td>${email}</td>
        <td>${estado}</td>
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
  msgDonacion.className = "message";
});

async function cargarDonaciones() {
  try {
    const donaciones = await apiRequest("/donaciones");
    tablaDonaciones.innerHTML = "";
    donaciones.forEach((d) => {
      const donante = d.donanteNombre ?? d.DonanteNombre ?? "";
      const tipo = d.tipo ?? d.Tipo ?? "";
      const monto = d.monto ?? d.Monto ?? 0;
      const fechaRaw = d.fecha ?? d.Fecha;
      const fecha = fechaRaw ? new Date(fechaRaw).toLocaleDateString() : "";

      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${donante}</td>
        <td>${tipo}</td>
        <td>Bs ${Number(monto).toFixed(2)}</td>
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
    msgDonacion.textContent = typeof res === "string" ? res : "Donación registrada.";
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
      const nombre = v.nombre ?? v.Nombre ?? "";
      const tel = v.telefono ?? v.Telefono ?? "";
      const rol = v.rol ?? v.Rol ?? "";
      const turno = v.turno ?? v.Turno ?? "";
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${nombre}</td>
        <td>${tel}</td>
        <td>${rol}</td>
        <td>${turno}</td>
      `;
      tablaVoluntarios.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
}

// ---------- HISTORIAL MÉDICO ----------
const formHistorialFiltro = document.getElementById("formHistorialFiltro");
const tablaHistorial = document.getElementById("tablaHistorial");

formHistorialFiltro.addEventListener("submit", async (e) => {
  e.preventDefault();
  const selectMascotaHist = document.getElementById("selectMascotaHist");
  const id = selectMascotaHist.value;
  if (!id) return;
  try {
    const registros = await apiRequest(`/historialmedico/${id}`);
    tablaHistorial.innerHTML = "";
    registros.forEach((r) => {
      const fechaRaw = r.fecha ?? r.Fecha;
      const fecha = fechaRaw ? new Date(fechaRaw).toLocaleDateString() : "";
      const diag = r.diagnostico ?? r.Diagnostico ?? "";
      const trat = r.tratamiento ?? r.Tratamiento ?? "";
      const proxRaw = r.proximaRevision ?? r.ProximaRevision;
      const prox = proxRaw ? new Date(proxRaw).toLocaleDateString() : "-";

      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td>${fecha}</td>
        <td>${diag}</td>
        <td>${trat}</td>
        <td>${prox}</td>
      `;
      tablaHistorial.appendChild(tr);
    });
  } catch (err) {
    console.error(err);
  }
});

// CARGA INICIAL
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
