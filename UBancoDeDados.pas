unit UBancoDeDados;

interface

uses
  UContaBancaria,
  UUsuarioService,
  UUsuario,
  System.Generics.Collections;

var
  ListaContas: TObjectList<TContaBancaria>;
  UsuarioService: TUsuarioService;
  UsuarioLogado: TUsuario;
  ContaLogada: TContaBancaria;

implementation

initialization
  ListaContas := TObjectList<TContaBancaria>.Create(True);
  UsuarioService := TUsuarioService.Create;

finalization
  ListaContas.Free;
  UsuarioService.Free;

end.


