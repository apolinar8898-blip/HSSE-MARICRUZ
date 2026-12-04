import { describe, expect, it } from "vitest";
import { fecha, porcentaje, tonoCumplimiento } from "./formato";

describe("formato", () => {
  it("fecha de calendario DD/MM/AAAA sin cambio de zona", () => {
    expect(fecha("2026-12-04")).toBe("04/12/2026");
  });
  it("fecha con hora en zona de Ciudad de México", () => {
    // 05:00 UTC del 5 de diciembre = 23:00 del 4 de diciembre en CDMX
    expect(fecha("2026-12-05T05:00:00Z")).toBe("04/12/2026");
  });
  it("porcentaje y semáforo", () => {
    expect(porcentaje(87.5)).toBe("87.5 %");
    expect(tonoCumplimiento(90)).toBe("ok");
    expect(tonoCumplimiento(70)).toBe("alerta");
    expect(tonoCumplimiento(69.9)).toBe("peligro");
  });
});
