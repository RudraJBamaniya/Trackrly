@echo off
setlocal
cd /d "%~dp0"

set "PORT=4173"
set "URL=http://127.0.0.1:%PORT%/index.html"

where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
  echo Node.js was not found on PATH. Opening index.html directly...
  start "" "%~dp0index.html"
  exit /b 0
)

echo Starting Trackrly at %URL%
echo Keep this window open while using Trackrly. Press Ctrl+C to stop.
echo.

node -e "const http=require('http'),fs=require('fs'),path=require('path'),{exec}=require('child_process');const q=String.fromCharCode(34),dir=process.cwd(),port=Number(process.env.PORT)||4173,url='http://127.0.0.1:'+port+'/index.html';const mime={'.html':'text/html; charset=utf-8','.js':'application/javascript; charset=utf-8','.css':'text/css; charset=utf-8','.json':'application/json; charset=utf-8','.svg':'image/svg+xml','.png':'image/png','.ico':'image/x-icon'};const open=()=>exec('start '+q+q+' '+q+url+q);const srv=http.createServer((req,res)=>{const clean=(req.url||'/').split('?')[0];const rel=clean==='/'?'index.html':clean.replace(/^\/+/,'');const filePath=path.join(dir,rel);if(!filePath.startsWith(dir)){res.writeHead(403);return res.end('Forbidden');}fs.readFile(filePath,(err,data)=>{if(err){res.writeHead(404);return res.end('Not found');}res.writeHead(200,{'Content-Type':mime[path.extname(filePath).toLowerCase()]||'application/octet-stream'});res.end(data);});});srv.on('error',(e)=>{if(e.code==='EADDRINUSE'){console.log('Trackrly is already running at '+url);open();process.exit(0);}console.error(e);process.exit(1);});srv.listen(port,'127.0.0.1',()=>{console.log('Trackrly server running at '+url);open();});"
