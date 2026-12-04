import { ClasificadorObra } from "./clasificador";

export default function Clasificar() {
  return (
    <div className="max-w-3xl space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">Clasificar obra</h1>
        <p className="text-text-muted">NOM-031-STPS-2011, numeral 7. Si superficie y altura caen en categorías distintas, se toma la mayor (7.2).</p>
      </div>
      <ClasificadorObra />
    </div>
  );
}
