unit TelaCadastroDeConta;

interface

uses
  UContaBancaria, TelaPrincipal, UBancoDeDados, UUsuario,
  System.SysUtils, System.DateUtils,
  Winapi.Windows, Winapi.Messages, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Mask;

type
  TfrmTelaCadastrarConta = class(TForm)
    pnlPrincipal: TPanel;
    grpCadastro: TGroupBox;
    btnCadastrar: TButton;
    btnCancelar: TButton;
    lbledtNome: TLabeledEdit;
    lbledtCPF: TLabeledEdit;
    lbledtTelefone: TLabeledEdit;
    lbledtSenha: TLabeledEdit;
    lbledtDataNascimento: TLabeledEdit;
    grpDados: TGroupBox;
    procedure btnCadastrarClick(Sender: TObject);
  private
    procedure ValidarCampos;
  public
    function GetNumeroConta: string;
    function GetTitular: string;
    function GetTelefone: string;
    function GetSenha: string;
    function GetDataNascimento: TDate;
  end;

var
  frmTelaCadastrarConta: TfrmTelaCadastrarConta;

implementation

{$R *.dfm}


function TfrmTelaCadastrarConta.GetNumeroConta: string;
begin
  Result := Trim(lbledtCPF.Text);
end;

function TfrmTelaCadastrarConta.GetTitular: string;
begin
  Result := Trim(lbledtNome.Text);
end;

function TfrmTelaCadastrarConta.GetTelefone: string;
begin
  Result := Trim(lbledtTelefone.Text);
end;

function TfrmTelaCadastrarConta.GetSenha: string;
begin
  Result := Trim(lbledtSenha.Text);
end;

function TfrmTelaCadastrarConta.GetDataNascimento: TDate;
begin
  Result := StrToDate(lbledtDataNascimento.Text);
end;

procedure TfrmTelaCadastrarConta.ValidarCampos;
var
  dt: TDate;
  idade: Integer;
begin
  if Trim(lbledtNome.Text) = '' then
    raise Exception.Create('O nome não foi preenchido.');

  if Trim(lbledtCPF.Text) = '' then
    raise Exception.Create('O CPF não foi preenchido.');

  if Trim(lbledtTelefone.Text) = '' then
    raise Exception.Create('O telefone não foi preenchido.');

  if Trim(lbledtSenha.Text) = '' then
    raise Exception.Create('A senha não foi preenchida.');

  if Trim(lbledtDataNascimento.Text) = '' then
    raise Exception.Create('A data de nascimento não foi preenchida.');

  try
    dt := StrToDate(lbledtDataNascimento.Text);
  except
    raise Exception.Create('A data de nascimento é inválida. Use o formato DD/MM/AAAA.');
  end;

  idade := YearsBetween(Now, dt);

  if idade < 18 then
    raise Exception.Create('O titular deve ter pelo menos 18 anos.');
end;


procedure TfrmTelaCadastrarConta.btnCadastrarClick(Sender: TObject);
var
  numero, titular, telefone, senha: string;
  dataNascimento: TDate;
  NovaConta: TContaBancaria;
  UsuarioCriado: TUsuario;
begin
  try
    ValidarCampos;
  except
    on E: Exception do
    begin
      ShowMessage('Conta não cadastrada: ' + E.Message);
      Exit;
    end;
  end;

  numero := GetNumeroConta;
  titular := GetTitular;
  telefone := GetTelefone;
  senha := GetSenha;
  dataNascimento := GetDataNascimento;
  UsuarioCriado := UsuarioService.CadastrarUsuario(titular, numero, senha);

  if UsuarioCriado = nil then
  begin
    ShowMessage('Usuário já cadastrado.');
    Exit;
  end;

  NovaConta := TContaBancaria.Create(UsuarioCriado.Id, numero, titular);
  ListaContas.Add(NovaConta);

  ShowMessage('Conta criada com sucesso para: ' + titular);
  ModalResult := mrOk;
end;

end.
