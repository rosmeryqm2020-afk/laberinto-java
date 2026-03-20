// IMPORTANTE: cambia esta URL por la de tu backend (el puerto que te da Visual Studio)
const API_BASE_URL = "https://localhost:64160/api";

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

  if (response.status === 204) return null;

  const text = await response.text();
  if (!text) return null;
  try {
    return JSON.parse(text);
  } catch {
    return text;
  }
}
