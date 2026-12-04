/** SHA-256 de un archivo en el navegador, en hexadecimal (64 caracteres). */
export async function sha256Archivo(archivo: Blob): Promise<string> {
  const hash = await crypto.subtle.digest("SHA-256", await archivo.arrayBuffer());
  return [...new Uint8Array(hash)].map((b) => b.toString(16).padStart(2, "0")).join("");
}
