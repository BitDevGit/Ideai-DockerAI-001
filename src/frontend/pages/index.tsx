import { useEffect, useState } from 'react'

export default function Home() {
  const [health, setHealth] = useState<string>('checking...')

  useEffect(() => {
    const apiUrl = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8000'
    fetch(`${apiUrl}/api/health`)
      .then(res => res.json())
      .then(data => setHealth(JSON.stringify(data, null, 2)))
      .catch(err => setHealth(`Error: ${err.message}`))
  }, [])

  return (
    <div style={{ padding: '2rem', fontFamily: 'system-ui, sans-serif' }}>
      <h1>OSINT Platform</h1>
      <p>Welcome to the OSINT Platform frontend.</p>
      
      <div style={{ marginTop: '2rem', padding: '1rem', background: '#f5f5f5', borderRadius: '8px' }}>
        <h2>Backend Health Check</h2>
        <pre style={{ background: '#fff', padding: '1rem', borderRadius: '4px', overflow: 'auto' }}>
          {health}
        </pre>
      </div>

      <div style={{ marginTop: '2rem' }}>
        <h2>Services</h2>
        <ul>
          <li>Frontend: <a href="http://localhost:3001">http://localhost:3001</a></li>
          <li>Backend API: <a href="http://localhost:8000/api/health">http://localhost:8000/api/health</a></li>
          <li>ChromaDB: <a href="http://localhost:8001">http://localhost:8001</a></li>
          <li>vLLM: <a href="http://localhost:8002">http://localhost:8002</a></li>
          <li>TGI: <a href="http://localhost:8003">http://localhost:8003</a></li>
        </ul>
      </div>
    </div>
  )
}

