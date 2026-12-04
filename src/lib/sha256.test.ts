import { describe, expect, it } from "vitest";
import { sha256Archivo } from "./sha256";

describe("sha256Archivo", () => {
  it("coincide con el valor conocido de 'abc'", async () => {
    expect(await sha256Archivo(new Blob(["abc"]))).toBe("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
  });
});
