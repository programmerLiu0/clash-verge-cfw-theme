$ErrorActionPreference='Stop'
try {
 if(Get-Process clash-verge -ErrorAction SilentlyContinue){throw '请从托盘完全退出 Clash Verge，再运行此脚本。'}
 $dir=Join-Path $env:APPDATA 'io.github.clash-verge-rev.clash-verge-rev'
 $file=Join-Path $dir 'verge.yaml'
 if(!(Test-Path -LiteralPath $file)){throw '请先启动一次 Clash Verge，再完全退出。'}
 $enc=[Text.UTF8Encoding]::new($false,$true)
 $old=[IO.File]::ReadAllText($file,$enc)
 $data=[IO.File]::ReadAllText("$PSScriptRoot\Style.json",$enc)|ConvertFrom-Json
 $css=[IO.File]::ReadAllText("$PSScriptRoot\Verge.css",$enc)
 $data.theme_setting | Add-Member -NotePropertyName css_injection -NotePropertyValue $css
 $new=$old
 foreach($key in 'theme_setting','theme_mode','start_page','traffic_graph','enable_memory_usage','enable_group_icon','menu_icon','menu_order','collapse_navbar','proxy_layout_column','home_cards','enable_hover_jump_navigator','hover_jump_navigator_delay','tun_tray_icon'){
  if($null -eq $data.$key){throw "缺少字段 $key"}
  $value=ConvertTo-Json -InputObject $data.$key -Depth 8 -Compress
  $line=$key+': '+$value+"`n"
  $rx=[regex]("(?m)^"+$key+":[^\n]*(?:\n(?:[ \t]|- )[^\n]*)*(?:\n|\z)")
  $n=$rx.Matches($new).Count
  if($n -gt 1){throw "重复字段 $key"}
  if($n -eq 1){$new=$rx.Replace($new,[System.Text.RegularExpressions.MatchEvaluator]{param($m) $line})}else{$new+="`n"+$line}
 }
 $icons=Join-Path $dir 'icons'
 $backup=Join-Path $dir ('StyleBackup-'+(Get-Date -Format yyyyMMdd-HHmmss-fff))
 [IO.Directory]::CreateDirectory($backup)|Out-Null
 [IO.File]::Copy($file,"$backup\verge.yaml")
 [IO.Directory]::CreateDirectory($icons)|Out-Null
 $previous=@(Get-ChildItem -LiteralPath $icons -File|Where-Object Name -Match '^tun-.*\.(ico|png)$')
 $icon=Join-Path $icons ('tun-'+[DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()+'.ico')
 if((Get-FileHash "$PSScriptRoot\Pink.ico").Hash -ne 'A8038F30A5854C9D809F9C2AC584352D64DE6A239A5A8F239ACF9F4F443D2F69'){throw '图标校验失败'}
 $tmp=$file+'.'+[guid]::NewGuid()+'.tmp'
 [IO.File]::WriteAllText($tmp,$new,$enc)
 if((Get-Process clash-verge -ErrorAction SilentlyContinue) -or [IO.File]::ReadAllText($file,$enc) -cne $old){throw '配置正在使用，请退出后重试。'}
 try{
  foreach($item in $previous){[IO.File]::Move($item.FullName,(Join-Path $backup $item.Name))}
  [IO.File]::WriteAllBytes($icon,[IO.File]::ReadAllBytes("$PSScriptRoot\Pink.ico"))
  [IO.File]::Replace($tmp,$file,"$backup\original.bak")
 }catch{
  if(Test-Path -LiteralPath $icon){[IO.File]::Delete($icon)}
  foreach($item in $previous){$saved=Join-Path $backup $item.Name;if(Test-Path -LiteralPath $saved){[IO.File]::Move($saved,$item.FullName)}}
  throw
 }
 Write-Host "已应用主题，请启动 Clash Verge。原配置保存在 $backup"
}catch{Write-Host $_.Exception.Message;exit 1}
