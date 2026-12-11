import React from 'react'
import Layout from '@theme/Layout'
import Link from '@docusaurus/Link'
import {
  ArrowRight, ArrowUpRight, BookOpen, Braces, CalendarDays, ClipboardCheck,
  Download, FileCode2, FileText, FolderOpen, GitBranch, Layers3, Network,
  NotebookPen, School, Workflow,
} from 'lucide-react'
import styles from './index.module.css'

const chapters = [
  { title: 'Producto', path: 'producto', icon: Layers3, summary: 'Alcance del MVP, roles institucionales y reglas de negocio.' },
  { title: 'Ingeniería', path: 'ingenieria', icon: Braces, summary: 'Arquitectura por capas, modelo de datos, API y pruebas.' },
  { title: 'Plan de trabajo', path: 'plan', icon: CalendarDays, summary: 'Capacidad del equipo, hitos y actividades por sprint.' },
  { title: 'Glosario', path: 'glosario', icon: BookOpen, summary: 'Términos de negocio y desarrollo, con ejemplos del proyecto.' },
]

function WorkflowDiagram() {
  return (
    <section className={styles.diagram} aria-labelledby="flow-title">
      <div className={styles.diagramHeader}>
        <span id="flow-title"><Workflow size={16} /> Flujo académico</span>
        <span className={styles.mono}>MVP</span>
      </div>
      <div className={styles.canvas}>
        <span className={styles.node}><School /> Configurar institución</span>
        <div className={styles.branches} aria-hidden="true" />
        <div className={styles.pair}>
          <span className={styles.node}><ClipboardCheck /> Asistencia</span>
          <span className={styles.node}><NotebookPen /> Calificaciones</span>
        </div>
        <div className={styles.merge} aria-hidden="true" />
        <span className={styles.output}><FileText /> Boletín de periodo cerrado</span>
      </div>
    </section>
  )
}

export default function Home() {
  return (
    <Layout title="Manual de desarrollo" description="Documentación de EduCentral OS para el equipo de desarrollo. Consulta el MVP, la arquitectura, el glosario y los sprints.">
      <main className={styles.main}>
        <header className={styles.hero}>
          <div>
            <div className={styles.edition}><span /> PROYECTO RIWI <b> / </b> V1.0</div>
            <h1>Manual de<br />desarrollo<span>.</span></h1>
            <p>La guía del equipo para construir EduCentral OS, la plataforma de gestión académica para instituciones educativas.</p>
            <div className={styles.actions}>
              <Link className={styles.primary} to="/docs/producto/mvp/">Explorar el MVP <ArrowRight size={17} /></Link>
              <a className={styles.secondary} href="/contexto-ia.md" download><Download size={16} /> Contexto para IA</a>
            </div>
          </div>
          <WorkflowDiagram />
        </header>
        <section className={styles.section} aria-labelledby="manual-secciones">
          <h2 id="manual-secciones">Secciones del manual</h2>
          <div className={styles.cards}>{chapters.map(({title, path, icon: Icon, summary}) => (
            <Link key={path} className={styles.card} to={'/docs/' + path + '/'}>
              <div className={styles.cardTop}><Icon size={24} strokeWidth={1.6} /><ArrowUpRight size={15} /></div>
              <h3>{title}</h3><p>{summary}</p>
            </Link>
          ))}</div>
        </section>
        <section className={styles.quick} aria-labelledby="consulta">
          <h2 id="consulta">Consulta directa</h2>
          <div>{[
            [BookOpen, 'Documentación oficial', '/docs/oficial/'],
            [CalendarDays, 'Seguimiento público', '/docs/plan/seguimiento/'],
            [Network, 'Modelo de datos', '/docs/ingenieria/datos/'],
            [FileCode2, 'Contratos API', '/docs/ingenieria/api/'],
            [GitBranch, 'Decisiones pendientes', '/docs/entrega/decisiones/'],
            [FolderOpen, 'Entregables y defensa', '/docs/entrega/sustentacion/'],
          ].map(([Icon, name, path]) => <Link key={path} to={path}><Icon size={17} />{name}<ArrowRight size={14} /></Link>)}</div>
        </section>
      </main>
    </Layout>
  )
}
