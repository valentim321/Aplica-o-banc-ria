unit UUsuarioService;

interface

uses
  UUsuario, System.Generics.Collections;

type
  TUsuarioService = class
  private
    FUsuarios: TObjectList<TUsuario>;
    FNextId: Integer;
  public
    constructor Create;
    destructor Destroy; override;

    function CadastrarUsuario(Nome, Login, Senha: string): TUsuario;
    function Autenticar(Login, Senha: string): TUsuario;
    function UsuarioExiste(Login: string): Boolean;
  end;

implementation

constructor TUsuarioService.Create;
begin
  FUsuarios := TObjectList<TUsuario>.Create(True);
  FNextId := 1;
end;

destructor TUsuarioService.Destroy;
begin
  FUsuarios.Free;
  inherited;
end;

function TUsuarioService.UsuarioExiste(Login: string): Boolean;
var
  U: TUsuario;
begin
  Result := False;

  for U in FUsuarios do
    if U.Login = Login then
      Exit(True);
end;

function TUsuarioService.CadastrarUsuario(Nome, Login, Senha: string): TUsuario;
begin
  if UsuarioExiste(Login) then
    Exit(nil);

  Result := TUsuario.Create(FNextId, Nome, Login, Senha);
  Inc(FNextId);

  FUsuarios.Add(Result);
end;

function TUsuarioService.Autenticar(Login, Senha: string): TUsuario;
var
  U: TUsuario;
begin
  Result := nil;

  for U in FUsuarios do
    if (U.Login = Login) and (U.Senha = Senha) then
      Exit(U);
end;

end.

