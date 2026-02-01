import Link from 'next/link';

export default function Home() {
  const reports = [
    { id: '1', name: 'Ingresos por Plan', desc: 'Análisis de rentabilidad y montos.' },
    { id: '2', name: 'Alerta de Asistencia', desc: 'Socios con baja frecuencia (Potencial abandono).' },
    { id: '3', name: 'Ranking de Gastos', desc: 'Top clientes por inversión histórica.' },
    { id: '4', name: 'Promedio de Pagos', desc: 'Métricas de consumo por socio.' },
    { id: '5', name: 'Análisis de Pagos (CTE)', desc: 'Frecuencia de transacciones.' },
  ];

  return (
    <main className="p-8">
      <h1 className="text-3xl font-bold mb-6">Dashboard FitTrack</h1>
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        {reports.map((report) => (
          <Link key={report.id} href={`/reports/${report.id}`} 
                className="p-6 border rounded-lg hover:shadow-lg transition-shadow bg-white">
            <h2 className="text-xl font-semibold mb-2">{report.name}</h2>
            <p className="text-gray-600">{report.desc}</p>
          </Link>
        ))}
      </div>
    </main>
  );
}