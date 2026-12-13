import React, {useEffect, useRef, useState} from 'react'
import Link from '@docusaurus/Link'
import styles from './styles.module.css'

const SUGGESTIONS = [
  '¿Qué incluye el MVP?',
  '¿Cómo está organizado el desarrollo?'
]

export default function Root({children}) {
  const [open, setOpen] = useState(false)
  const [question, setQuestion] = useState('')
  const [messages, setMessages] = useState([])
  const [busy, setBusy] = useState(false)
  const logRef = useRef(null)
  const inputRef = useRef(null)

  useEffect(() => {
    if (open) inputRef.current?.focus()
  }, [open])

  useEffect(() => {
    if (logRef.current) {
      logRef.current.scrollTop = logRef.current.scrollHeight
    }
  }, [messages, busy])

  async function ask(arg) {
    if (arg && typeof arg.preventDefault === 'function') arg.preventDefault()
    const text = (typeof arg === 'string' ? arg : question).trim()
    if (busy || !text) return

    setMessages(prev => [...prev, {role: 'user', text}])
    setQuestion('')
    setBusy(true)

    try {
      const res = await fetch('/api/chat/', {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({question: text}),
        signal: AbortSignal.timeout(26000)
      })
      const data = await res.json()
      setMessages(prev => [...prev, {
        role: 'assistant',
        text: res.ok ? data.answer : (data.error || 'No se pudo obtener una respuesta.'),
        sources: res.ok ? data.sources : []
      }])
    } catch {
      setMessages(prev => [...prev, {
        role: 'assistant',
        text: 'No se pudo conectar con el asistente. Inténtalo más tarde.'
      }])
    } finally {
      setBusy(false)
    }
  }

  return (
    <>
      {children}
      <aside className={styles.chat} aria-label="Asistente del manual">
        {open && (
          <section id="eddi-chat-panel" className={styles.panel} aria-label="Chat con Eddi">
            <header className={styles.header}>
              <img className={styles.headerAvatar} src="/img/eddi-chat.jpeg" alt="" />
              <div className={styles.headerText}>
                <strong>Eddi</strong>
                <span>Guía virtual del manual</span>
              </div>
              <button
                className={styles.iconBtn}
                type="button"
                onClick={() => setOpen(false)}
                aria-label="Cerrar chat"
              >
                <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
                  <path d="M18 6 6 18M6 6l12 12" />
                </svg>
              </button>
            </header>

            <div className={styles.log} ref={logRef} role="log" aria-live="polite">
              {messages.length === 0 && (
                <div className={styles.intro}>
                  <img className={styles.introAvatar} src="/img/eddi-chat.jpeg" alt="" />
                  <p>
                    <strong>Hola, soy Eddi, tu guía virtual.</strong><br />
                    Puedo orientarte sobre el proyecto, su desarrollo y la documentación.
                  </p>
                  <div className={styles.suggestions}>
                    {SUGGESTIONS.map(prompt => (
                      <button key={prompt} type="button" disabled={busy} onClick={() => ask(prompt)}>
                        {prompt}
                      </button>
                    ))}
                  </div>
                </div>
              )}

              {messages.map((message, index) => (
                <div key={index} className={message.role === 'user' ? styles.msgUser : styles.msgBot}>
                  <div className={styles.bubble}>{message.text}</div>
                  {message.sources?.length > 0 && (
                    <div className={styles.sources}>
                      <span className={styles.sourcesTitle}>Fuentes del manual</span>
                      <ul>
                        {message.sources.map(source => (
                          <li key={source.href}>
                            <Link to={source.href} onClick={() => setOpen(false)}>{source.title}</Link>
                          </li>
                        ))}
                      </ul>
                    </div>
                  )}
                </div>
              ))}

              {busy && (
                <div className={styles.msgBot}>
                  <div className={`${styles.bubble} ${styles.typing}`} aria-label="Consultando el manual">
                    <span />
                    <span />
                    <span />
                  </div>
                </div>
              )}
            </div>

            <form className={styles.composer} onSubmit={ask}>
              <textarea
                ref={inputRef}
                required
                maxLength={500}
                rows={1}
                value={question}
                onChange={event => setQuestion(event.target.value)}
                onKeyDown={event => {
                  if (event.key === 'Enter' && !event.shiftKey) {
                    event.preventDefault()
                    ask()
                  }
                }}
                placeholder="Escribe tu pregunta…"
                aria-label="Pregunta sobre EduCentral"
              />
              <button type="submit" disabled={busy || !question.trim()} aria-label="Enviar pregunta">
                <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                  <path d="M12 19V5" />
                  <path d="m5 12 7-7 7 7" />
                </svg>
              </button>
            </form>
          </section>
        )}

        <button
          className={styles.launcher}
          aria-expanded={open}
          aria-controls="eddi-chat-panel"
          onClick={() => setOpen(!open)}
          aria-label={open ? 'Cerrar chat' : 'Hablar con Eddi'}
          title="Hablar con Eddi"
        >
          <img src="/img/eddi-chat.jpeg" alt="" />
        </button>
      </aside>
    </>
  )
}
