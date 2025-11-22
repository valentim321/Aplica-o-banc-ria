unit TelaLogin;

interface

uses
  UBancoDeDados, UContaBancaria, UUsuarioService, UUsuario,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg;


type
  TTelaDeLogin = class(TForm)
    pnlPincipal: TPanel;
    pnlrodape: TPanel;
    pnllog: TPanel;
    pnlRodapeName: TPanel;
    pnlLogin: TPanel;
    lblLogin: TLabel;
    pnlUser: TPanel;
    pnlPassword: TPanel;
    shpUser: TShape;
    shpPassword: TShape;
    edtUser: TEdit;
    edtPassword: TEdit;
    imgLogo: TImage;
    pbSingIn: TPaintBox;
    pbCadastrar: TPaintBox;
    lblNomeBanco: TLabel;
    lblNomeBanco2: TLabel;


    procedure ManipularStyleLogin;
    procedure MakeRounded(Control: TWinControl; Radius: Integer = 20);
    procedure Limpar(sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure pbSingInPaint(Sender: TObject);
    procedure pbCadastrarPaint(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure pbCadastrarClick(Sender: TObject);
    procedure pbSingInClick(Sender: TObject);
    procedure edtPasswordKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtUserKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    procedure ExibirTelaCadastro;
    procedure ExibirTelaPrincipal;
    procedure EditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  public
  end;

var
  TelaDeLogin: TTelaDeLogin;
  FFirstActivate: Boolean;

implementation

{$R *.dfm}

uses
  TelaPrincipal, TelaCadastroDeConta;

procedure TTelaDeLogin.FormShow(Sender: TObject);
begin
  ManipularStyleLogin;
  MakeRounded(pnlPassword, 15);
  MakeRounded(pnlUser, 15);
  pnlUser.TabStop := False;
  pnlPassword.TabStop := False;
  FFirstActivate := True;
end;

procedure TTelaDeLogin.EditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0; // impede beep

    if Sender = edtUser then
      edtPassword.SetFocus
    else if Sender = edtPassword then
      pbSingInClick(pbSingIn);
  end;
end;

procedure TTelaDeLogin.edtPasswordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
  end;
end;

procedure TTelaDeLogin.edtUserKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
  end;
end;
end;

procedure TTelaDeLogin.ExibirTelaCadastro;
var
  frmTelaCadastroDeConta: TfrmTelaCadastrarConta;
begin
  frmTelaCadastroDeConta:= TfrmTelaCadastrarConta.Create(nil);
  try
    frmTelaCadastroDeConta.ShowModal
  finally
    frmTelaCadastroDeConta.Free;
  end;
end;

procedure TTelaDeLogin.ExibirTelaPrincipal;
begin
  frmTelaPrincipal:= TfrmTelaPrincipal.Create(nil);
  frmTelaPrincipal.Show;
end;

procedure TTelaDeLogin.FormActivate(Sender: TObject);
begin
  if FFirstActivate then
  begin
    FFirstActivate := False;
    pnlPincipal.SetFocus;
  end;
end;

procedure TTelaDeLogin.Limpar(Sender: TObject);
begin
  if (Sender = edtUser) and (edtUser.Text = 'User') then
  begin
    edtUser.Text := '';
    edtUser.Font.Color := clBlack;
  end;

  if (Sender = edtPassword) and (edtPassword.Text = 'Password') then
  begin
    edtPassword.Text := '';
    edtPassword.PasswordChar := '*';
    edtPassword.Font.Color := clBlack;
  end;
end;

procedure TTelaDeLogin.MakeRounded(Control: TWinControl; Radius: Integer = 20);
var
  R: TRect;
  Rgn: HRGN;
begin
  if not Assigned(Control) then Exit;
  R := Control.ClientRect;
  Rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, Radius, Radius);
  SetWindowRgn(Control.Handle, Rgn, True);
  Control.Invalidate;
end;

procedure TTelaDeLogin.ManipularStyleLogin;
begin
  LblLogin.Caption := 'Login';
  LblLogin.Font.Name := 'Segoe UI Semibold';
  LblLogin.Font.Size := 32;
  LblLogin.Font.Color := clWhite;
  LblLogin.Alignment := taCenter;
  LblLogin.AutoSize := False;
  LblLogin.Transparent := True;
end;


procedure TTelaDeLogin.pbCadastrarClick(Sender: TObject);
begin
  ExibirTelaCadastro;
end;

procedure TTelaDeLogin.pbCadastrarPaint(Sender: TObject);
var
  Rect: TRect;
  Texto: string;
  Flags: Integer;
begin
  Rect := pbCadastrar.ClientRect;

  // Define a cor do fundo do botão
  pbCadastrar.Canvas.Brush.Color := TColor(RGB(85, 140, 255));
  pbCadastrar.Canvas.Pen.Color := pbSingIn.Canvas.Brush.Color;

  // Desenha o retângulo arredondado
  pbCadastrar.Canvas.RoundRect(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom, 20, 20);

  // Configura a fonte e desenha o texto centralizado
  pbCadastrar.Canvas.Font.Color := clWhite;
  pbCadastrar.Canvas.Font.Size := 14;
  Texto := 'Register';
  Flags := DT_CENTER or DT_VCENTER or DT_SINGLELINE;
  DrawText(pbCadastrar.Canvas.Handle, PChar(Texto), Length(Texto), Rect, Flags);
end;

procedure TTelaDeLogin.pbSingInClick(Sender: TObject);
var
  Conta: TContaBancaria;
begin
  try
    // Tenta autenticar
    UsuarioLogado := UsuarioService.Autenticar(edtUser.Text, edtPassword.Text);
  except
    on E: Exception do
    begin
      ShowMessage('Usuário ou senha inválidos.');
      Exit;
    end;
  end;
  ContaLogada := nil;

  for Conta in ListaContas do
begin
  if Conta.IdUsuario = UsuarioLogado.Id then
  begin
    ContaLogada := Conta;
    Break;
  end;
end;

  if not Assigned(ContaLogada) then
  begin
    ShowMessage('Login não efetuado, nenhuma conta vinculada foi encontrada. Verifique!');
    Exit;
  end;

  ShowMessage('Login efetuado com sucesso!');
  ExibirTelaPrincipal;
  Self.Hide;
end;

procedure TTelaDeLogin.pbSingInPaint(Sender: TObject);
var
  Rect: TRect;
  Texto: string;
  Flags: Integer;
begin
  Rect := pbSingIn.ClientRect;

  // Define a cor do fundo do botão
  pbSingIn.Canvas.Brush.Color := TColor(RGB(85, 140, 255));
  pbSingIn.Canvas.Pen.Color := pbSingIn.Canvas.Brush.Color;

  // Desenha o retângulo arredondado, que já preenche o componente
  pbSingIn.Canvas.RoundRect(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom, 20, 20);

  // Configura a fonte e desenha o texto centralizado
  pbSingIn.Canvas.Font.Color := clWhite;
  pbSingIn.Canvas.Font.Size := 14;
  Texto := 'Sing In';
  Flags := DT_CENTER or DT_VCENTER or DT_SINGLELINE;
  DrawText(pbSingIn.Canvas.Handle, PChar(Texto), Length(Texto), Rect, Flags);
end;



end.
