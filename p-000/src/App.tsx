import { useState } from 'react';

/**
 * Halaman self-test LAB-01 v3.2 dengan counter sederhana.
 */
export default function App() {
  const [count, setCount] = useState(0);

  return (
    <main className="page">
      <section className="card" aria-labelledby="halo-heading">
        <p className="eyebrow">LAB-01 · Self-Test v3.2</p>
        <h1 id="halo-heading" className="heading">
          Halo, LAB-01!
        </h1>

        <div className="counter-box">
          <span className="counter-label">Jumlah klik</span>
          <p
            className="counter-value"
            role="status"
            aria-live="polite"
            aria-label="Nilai counter"
          >
            {count}
          </p>
        </div>

        <div className="actions">
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => setCount((prev) => prev + 1)}
          >
            +1
          </button>
          <button
            type="button"
            className="btn btn-secondary"
            onClick={() => setCount(0)}
          >
            Reset
          </button>
        </div>
      </section>
    </main>
  );
}
