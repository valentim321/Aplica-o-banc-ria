program Banco;

uses
  Vcl.Forms,
  TelaCadastroDeConta in 'TelaCadastroDeConta.pas' {frmTelaCadastrarConta},
  Vcl.Themes,
  Vcl.Styles,
  TelaPrincipal in 'TelaPrincipal.pas' {frmTelaPrincipal},
  TelaLogin in 'TelaLogin.pas' {TelaDeLogin},
  UContaBancaria in 'UContaBancaria.pas',
  UBancoDeDados in 'UBancoDeDados.pas',
  UUsuario in 'UUsuario.pas',
  UUsuarioService in 'UUsuarioService.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TTelaDeLogin, TelaDeLogin);
  Application.Run;
end.
