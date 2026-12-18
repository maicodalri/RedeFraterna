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
  RedeFraterna.App,
  twapi.Auth,
  twapi.Controller,
  twapi.Controller.PoolConn,
  RedeFraterna.Controllers,
  RedeFraterna.ClassServer,
  RedeFraterna.Database.Schema,
  RedeFraterna.Database.Seeds,
  RedeFraterna.Middlewares;

begin

  AppRedeFraterna.InitializeServer;

  ShowInfo;

  try
    AppRedeFraterna.ListenServer;
  finally
    AppRedeFraterna.FinalizeServer;
  end;
end.
