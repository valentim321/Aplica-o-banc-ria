unit UContaBancaria;

interface

type
  TContaBancaria = class
  private
    FId: Integer;
    FIdUsuario: Integer;
    FNumeroConta: string;
    FTitular: string;
    FSaldo: Double;
  public
    constructor Create(const AIdUsuario: Integer; const ANumeroConta, ATitular: string);

    property Id: Integer read FId;
    property IdUsuario: Integer read FIdUsuario;
    property NumeroConta: string read FNumeroConta;
    property Titular: string read FTitular;
    property Saldo: Double read FSaldo;

    procedure Depositar(Valor: Double);
    function Sacar(Valor: Double): Boolean;
    function ExibirSaldo: Double;
  end;

implementation

constructor TContaBancaria.Create(const AIdUsuario: Integer; const ANumeroConta, ATitular: string);
begin
  FIdUsuario := AIdUsuario;
  FNumeroConta := ANumeroConta;
  FTitular := ATitular;
  FSaldo := 0;
end;

procedure TContaBancaria.Depositar(Valor: Double);
begin
  if Valor > 0 then
    FSaldo := FSaldo + Valor;
end;

function TContaBancaria.Sacar(Valor: Double): Boolean;
begin
  Result := (Valor > 0) and (Valor <= FSaldo);
  if Result then
    FSaldo := FSaldo - Valor;
end;

function TContaBancaria.ExibirSaldo: Double;
begin
  Result := FSaldo;
end;

end.

