unit RedeFraterna.Core;

{$mode Delphi}{$H+}
{$codepage UTF8}

interface

uses
  Classes, SysUtils, IniFiles, Horse, ZConnection,
  twapi.Types, twapi.TextFileLog, twapi.Controller, twapi.Controller.PoolConn,
  twapi.Auth, twapi.Middlewares,
  RedeFraterna.Database.Schema,
  RedeFraterna.Controllers, RedeFraterna.ClassServer;

procedure ServerListen;
procedure IndexPage(Req: THorseRequest; Res: THorseResponse);

// Inicializa middlewares, controllers e rotas REST (compartilhado entre App Console e Windows Service)
procedure InitializeServer;
// Finaliza recursos do servidor
procedure FinalizeServer;

procedure StartServer;
procedure StopServer;

implementation

procedure ServerListen;
begin
  WriteLogFmt('Servidor [UP] na porta [%d]. Horse Version [%s]', [THorse.Port, THorse.Version]);
end;

procedure IndexPage(Req: THorseRequest; Res: THorseResponse);
var
  LHtmlContent: TStringList;
  LIndexPath: string;
begin
  LIndexPath := IncludeTrailingPathDelimiter(GConfigEnv.WebFolder) + 'index.html';
  if not FileExists(LIndexPath) then
    LIndexPath := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'web' + PathDelim + 'index.html';

  LHtmlContent := TStringList.Create;
  try
    if FileExists(LIndexPath) then
      LHtmlContent.LoadFromFile(LIndexPath);
    Res.ContentType('text/html; charset=utf-8');
    Res.Send(LHtmlContent.Text);
  finally
    LHtmlContent.Free;
  end;
end;

procedure InitializeServer;
begin
  // Garante que o diretório de trabalho seja a pasta do executável
  SetCurrentDir(ExtractFilePath(ParamStr(0)));

  // Força CP_UTF8 globalmente para que strings, JSONs e HTMLs trafeguem em UTF-8 puro
  SetMultiByteConversionCodePage(CP_UTF8);
  SetMultiByteRTLFileSystemCodePage(CP_UTF8);

  // Registro centralizado dos middlewares (CORS, Servidor Estático Dinâmico, Permissões e Ping)
  RegisterAppMiddlewares;

  WriteLog('Inicializando rotas e controllers do RedeFraterna...');

  // Registra todas as rotas e CRUDs do RedeFraterna
  TRedeFraternaControllers.RegisterAllRoutes;
end;

procedure FinalizeServer;
begin
  TRedeFraternaControllers.FinalizeControllers;
end;

procedure StartServer;
begin
  InitializeServer;
  WriteLog('Iniciando servidor...');
  THorse.Listen(GConfigEnv.ServerPort, ServerListen);
end;

procedure StopServer;
begin
  if THorse.IsRunning then
    THorse.StopListen;
  FinalizeServer;
end;

end.
