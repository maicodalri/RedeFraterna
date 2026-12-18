program RedeFraternaServer;

{$mode Delphi}{$H+}
{$codepage UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Classes, SysUtils,
  Horse,
  twapi.Types,
  twapi.OutPut,
  RedeFraterna_Console.Write,
  twapi.TextFileLog,
  RedeFraterna.Core,
  twapi.Auth,
  twapi.Controller,
  twapi.Controller.PoolConn,
  RedeFraterna.Controllers,
  RedeFraterna.ClassServer,
  RedeFraterna.Database.Schema,
  RedeFraterna.Database.Seeds,
  RedeFraterna.Middlewares;

begin

  InitializeServer;

  ShowInfo;

  try
    THorse.Listen(GConfigEnv.ServerPort, ServerListen);
  finally
    FinalizeServer;
  end;
end.
