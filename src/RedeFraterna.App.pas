unit RedeFraterna.App;

{$mode Delphi}{$H+}
{$codepage UTF8}

interface

uses
  Classes, SysUtils,
  twapi.App, twapi.TextFileLog,
  RedeFraterna.Controllers;

type
  { TAppRedeFraterna }
  TAppRedeFraterna = class(TApp)
  private
    class var FInstance: TAppRedeFraterna;
  public
    class function GetInstance: TAppRedeFraterna;
    class destructor ClassDestroy;
    procedure InitializeServer; override;
    procedure FinalizeServer; override;
  end;

function AppRedeFraterna: TAppRedeFraterna;

implementation

function AppRedeFraterna: TAppRedeFraterna;
begin
  Result := TAppRedeFraterna.GetInstance;
end;

{ TAppRedeFraterna }

class function TAppRedeFraterna.GetInstance: TAppRedeFraterna;
begin
  if not Assigned(FInstance) then
    FInstance := TAppRedeFraterna.Create;
  Result := FInstance;
end;

class destructor TAppRedeFraterna.ClassDestroy;
begin
  FreeAndNil(FInstance);
end;

procedure TAppRedeFraterna.InitializeServer;
begin
  inherited InitializeServer;

  WriteLog('Inicializando rotas e controllers do RedeFraterna...');

  // Registra todas as rotas e CRUDs do RedeFraterna
  TRedeFraternaControllers.RegisterAllRoutes;
end;

procedure TAppRedeFraterna.FinalizeServer;
begin
  TRedeFraternaControllers.FinalizeControllers;

  inherited FinalizeServer;
end;

end.
