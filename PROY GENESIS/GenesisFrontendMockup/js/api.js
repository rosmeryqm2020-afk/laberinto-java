// Cambia esta URL por el puerto real que te muestra tu backend al ejecutar
const API_BASE_URL = "https://localhost:5001/api";

async function apiRequest(path, options = {}) {
  const url = `${API_BASE_URL}${path}`;
  const config = {
    headers: {
      "Content-Type": "application/json"
    },
    ...options
  };

  const response = await fetch(url, config);

  if (!response.ok) {
    const errorText = await response.text().catch(() => "");
    throw new Error(errorText || `Error HTTP ${response.status}`);
  }

  if (response.status === 204) return null; // No content
  return response.json();
}
