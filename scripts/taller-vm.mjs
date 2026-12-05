import {spawnSync} from 'node:child_process';
import {createReadStream,statSync} from 'node:fs';
import {createHash} from 'node:crypto';
import {resolve} from 'node:path';
import {arch,freemem} from 'node:os';
import {pathToFileURL} from 'node:url';
export function opciones({perfil='linux-x86-64',iso,ram=2048}){
 if(perfil!=='linux-x86-64'||!iso||!iso.toLowerCase().endsWith('.iso'))throw Error('Se requiere una ISO x86-64 de arranque en vivo, no una ROM.');
 if(![1536,2048,3072,4096].includes(ram))throw Error('Elige 1536, 2048, 3072 o 4096 MiB.');
 return {bin:'qemu-system-x86_64',args:['-m',String(ram),'-smp','2','-nic','none','-boot','d','-cdrom',resolve(iso),'-snapshot']};
}
async function main(){
 const [modo,iso,sha,tiene]=process.argv.slice(2);
 if(modo==='--android'){
  return console.log('En Termux, instala proot-distro desde su distribución oficial y revisa sus distros disponibles. PRoot comparte el kernel con Android: no es flasheo, ROM ni aislamiento de seguridad. No se instaló nada.');
 }
 if(!['--plan','--arrancar'].includes(modo)||!iso)throw Error('Uso: node taller-vm.mjs --plan ISO | --arrancar ISO SHA256_VERIFICADO | --android');
 const q=opciones({iso,ram:tiene?Number(tiene):2048});
 if(modo==='--plan'){console.log(JSON.stringify(q,null,2));return;}
 if(arch()!=='x64')throw Error('En este equipo no se arranca esta ISO x86-64: revisa arquitectura y virtualización.');
 if(freemem()<768*1024*1024+Number(q.args[1])*1024*1024)throw Error('RAM disponible insuficiente. No se inició la VM.');
 if(!/^[0-9a-f]{64}$/i.test(sha??'')||!statSync(iso).isFile())throw Error('Indica una ISO local y el SHA-256 publicado por una fuente de confianza.');
 const h=createHash('sha256');for await(const chunk of createReadStream(iso))h.update(chunk);
 if(h.digest('hex')!==sha.toLowerCase())throw Error('El hash no coincide. No se inició la VM.');
 if(spawnSync(q.bin,['--version'],{stdio:'ignore'}).status!==0)throw Error('QEMU x86-64 no está instalado. No se hizo ningún cambio.');
 const r=spawnSync(q.bin,q.args,{stdio:'inherit'});if(r.error||r.status!==0)process.exitCode=1;
}
if(process.argv[1]&&import.meta.url===pathToFileURL(resolve(process.argv[1])).href)await main();
