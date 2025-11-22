unit UUsuario;

interface

type
  TUsuario = class
  private
    FId: Integer;
    FNome: string;
    FLogin: string;
    FSenha: string;
  public
    constructor Create(AId: Integer; const ANome, ALogin, ASenha: string);

    property Id: Integer read FId;
    property Nome: string read FNome;
    property Login: string read FLogin;
    property Senha: string read FSenha;
  end;

implementation

constructor TUsuario.Create(AId: Integer; const ANome, ALogin, ASenha: string);
begin
  FId := AId;
  FNome := ANome;
  FLogin := ALogin;
  FSenha := ASenha;
end;

end.

