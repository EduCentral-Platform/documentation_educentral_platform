import React, {useState} from 'react'
import Link from '@docusaurus/Link'
import styles from './styles.module.css'

export default function Root({children}) {
  const [open,setOpen] = useState(false)
  const [question,setQuestion] = useState('')
  const [result,setResult] = useState(null)
  const [busy,setBusy] = useState(false)
  const [greetingSeen,setGreetingSeen] = useState(false)
  async function ask(event) {
    event.preventDefault()
    if (busy || !question.trim()) return
    setBusy(true)
    setResult(null)
    try {
      const res = await fetch('/api/chat/',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({question}),signal:AbortSignal.timeout(26000)})
      const data = await res.json()
      setResult(res.ok ? data : {answer:data.error})
    } catch {
      setResult({answer:'No se pudo conectar con el asistente. Inténtalo más tarde.'})
    } finally {setBusy(false)}
  }
  return <>{children}<aside className={styles.chat} aria-label="Asistente del manual">
    <button className={styles.launcher} aria-expanded={open} aria-controls="eddi-chat-panel" onClick={()=>setOpen(!open)}>
      {open ? 'Cerrar chat' : <><img src="/img/eddi-chat.jpeg" alt="" />Hablar con Eddi</>}
    </button>
    {open && <form onSubmit={ask}>
      {!greetingSeen && <div className={styles.greeting}>
        <img src="/img/eddi-chat.jpeg" alt="" />
        <p><strong>Hola, soy Eddi, tu guía virtual.</strong><br />Puedo orientarte sobre el proyecto, su desarrollo y la documentación.</p>
        <div className={styles.suggestions}>
          {['¿Qué incluye el MVP?','¿Cómo está organizado el desarrollo?'].map(prompt=><button key={prompt} type="button" onClick={()=>{setQuestion(prompt);setGreetingSeen(true)}}>{prompt}</button>)}
        </div>
      </div>}
      <label htmlFor="edu-question">Pregunta sobre EduCentral</label>
      <textarea id="edu-question" required maxLength={500} value={question} onFocus={()=>setGreetingSeen(true)} onChange={e=>setQuestion(e.target.value)} placeholder="¿Cómo se calcula la nota final?" />
      <button disabled={busy || !question.trim()}>Consultar</button>
      <div role="status">{busy && 'Consultando el manual…'}{result && <><p>{result.answer}</p>{result.sources?.length > 0 && <><strong>Fuentes del manual</strong><ul>{result.sources.map(s=><li key={s.href}><Link to={s.href} onClick={()=>setOpen(false)}>{s.title}</Link></li>)}</ul></>}</>}</div>
    </form>}
  </aside></>
}
