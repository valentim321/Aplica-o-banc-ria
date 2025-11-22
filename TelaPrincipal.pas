unit TelaPrincipal;

interface

uses
  UUsuario, UBancoDeDados, UUsuarioService,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.StdCtrls, Vcl.Mask;

type
  TfrmTelaPrincipal = class(TForm)
    pnlPrincipal: TPanel;
    grpConta: TGroupBox;
    lblConta: TLabel;
    lblTitular: TLabel;
    lblSaldo: TLabel;
    grpOperacao: TGroupBox;
    rdbDepositar: TRadioButton;
    rdbSacar: TRadioButton;
    lbledtValor: TLabeledEdit;
    btnConcluir: TButton;
    grpExtrato: TGroupBox;
    mmoExtrato: TMemo;
    procedure FormShow(Sender: TObject);
    procedure btnConcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AtualizarTela;
    function ValorDigitado: Double;
    procedure RegistrarExtrato(const Operacao: string; Valor: Double);
  public
    { Public declarations }
  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

function TfrmTelaPrincipal.ValorDigitado: Double;
var
  Texto: string;
  V: Double;
begin
  Texto := Trim(lbledtValor.Text);

  if Texto = '' then
    raise Exception.Create('Informe um valor.');

  Texto := Texto.Replace('.', ',');

  if not TryStrToFloat(Texto, V) then
    raise Exception.Create('Digite um valor numérico válido.');

  if V <= 0 then
    raise Exception.Create('O valor deve ser maior que zero.');

  Result := V;
end;

procedure TfrmTelaPrincipal.AtualizarTela;
begin
  if Assigned(ContaLogada) and Assigned(UsuarioLogado) then
  begin
    lblConta.Caption := 'Conta: ' + ContaLogada.NumeroConta;
    lblTitular.Caption := 'Titular: ' + UsuarioLogado.Nome;
    lblSaldo.Caption := 'Saldo: ' + FormatFloat('0.00', ContaLogada.Saldo);
  end
  else
  begin
    lblConta.Caption := 'Conta: --';
    lblTitular.Caption := 'Titular: --';
    lblSaldo.Caption := 'Saldo: 0.00';
  end;
end;

procedure TfrmTelaPrincipal.RegistrarExtrato(const Operacao: string; Valor: Double);
begin
  mmoExtrato.Lines.Add(FormatDateTime('dd/mm/yyyy hh:nn:ss', Now) + ' - ' +
    Operacao + ' de R$ ' + FormatFloat('0.00', Valor));
  mmoExtrato.Lines.Add('Saldo atual: R$ ' + FormatFloat('0.00', ContaLogada.Saldo));
  mmoExtrato.Lines.Add('--------------------------------------------');
  mmoExtrato.SelStart := Length(mmoExtrato.Text);
  mmoExtrato.SelLength := 0;
end;

procedure TfrmTelaPrincipal.btnConcluirClick(Sender: TObject);
var
  Valor: Double;
begin
  try
    Valor := ValorDigitado;

    if rdbDepositar.Checked then
    begin
      ContaLogada.Depositar(Valor);
      RegistrarExtrato('Depósito', Valor);
    end
    else if rdbSacar.Checked then
    begin
      if not ContaLogada.Sacar(Valor) then
        raise Exception.Create('Saldo insuficiente para saque.');

      RegistrarExtrato('Saque', Valor);
    end
    else
      raise Exception.Create('Selecione uma operação (Depositar ou Sacar).');

    AtualizarTela;
    lbledtValor.Clear;

  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

procedure TfrmTelaPrincipal.FormShow(Sender: TObject);
begin
  AtualizarTela;
end;

end.

