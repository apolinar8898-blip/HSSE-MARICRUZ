import { describe, expect, it } from "vitest";
import { clasificarObra, requisitoAplica } from "./clasificacion";

describe("clasificarObra (NOM-031, numeral 7)", () => {
  it("clasifica por superficie", () => {
    expect(clasificarObra(349, 3)).toBe("pequena");
    expect(clasificarObra(350, 3)).toBe("mediana");
    expect(clasificarObra(10_000, 3)).toBe("mediana");
    expect(clasificarObra(10_001, 3)).toBe("grande");
  });
  it("clasifica por altura", () => {
    expect(clasificarObra(100, 10.4)).toBe("pequena");
    expect(clasificarObra(100, 10.5)).toBe("mediana");
    expect(clasificarObra(100, 16.5)).toBe("mediana");
    expect(clasificarObra(100, 16.6)).toBe("grande");
  });
  it("toma la mayor si difieren (7.2): 4 200 m² y 18 m es grande", () => {
    expect(clasificarObra(4_200, 18)).toBe("grande");
  });
  it("rechaza valores negativos", () => {
    expect(() => clasificarObra(-1, 3)).toThrow();
  });
});

describe("requisitoAplica", () => {
  it("por tamaño", () => {
    expect(requisitoAplica({ tamanos: ["M", "G"], actividades: [] }, "pequena", [])).toBe(false);
    expect(requisitoAplica({ tamanos: ["M", "G"], actividades: [] }, "grande", [])).toBe(true);
  });
  it("por actividad declarada", () => {
    expect(requisitoAplica({ tamanos: [], actividades: ["excavaciones"] }, "grande", [])).toBe(false);
    expect(requisitoAplica({ tamanos: [], actividades: ["excavaciones"] }, "pequena", ["excavaciones"])).toBe(true);
  });
  it("tamaño y actividad a la vez (MG · SA)", () => {
    const ap = { tamanos: ["M", "G"] as ("M" | "G")[], actividades: ["gruas"] };
    expect(requisitoAplica(ap, "pequena", ["gruas"])).toBe(false);
    expect(requisitoAplica(ap, "mediana", [])).toBe(false);
    expect(requisitoAplica(ap, "mediana", ["gruas"])).toBe(true);
  });
  it("reglas de la plataforma no aplican a obras", () => {
    expect(requisitoAplica({ tamanos: [], actividades: [] }, "grande", [])).toBe(false);
  });
});
