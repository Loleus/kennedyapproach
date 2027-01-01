import { translate, type Language } from '../i18n';

// Locomotion-style settings row: label + On/Off toggle group (.toggle)
export function ToggleRow({ label, value, onChange, language }: {
  label: string; value: boolean; onChange: (v: boolean) => void; language: Language;
}) {
  return (
    <div className="wrow" style={{ padding: '3px 0' }}>
      <span className="ka-rowlabel">{label}</span>
      <div className="toggle">
        <button type="button" className={`wbtn ${value ? 'on' : ''}`} onClick={() => onChange(true)}>{translate(language, 'WŁ.')}</button>
        <button type="button" className={`wbtn ${!value ? 'on' : ''}`} onClick={() => onChange(false)}>{translate(language, 'WYŁ.')}</button>
      </div>
    </div>
  );
}

