unit Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  //Declaração clássica
  CodigoProduto: Array[1..5] of Integer;

  //Declaração dinâmica
  CodigoCliente: Array of Integer;

  //Matriz bi dimensional
  Cliente: Array[1..10, 1..10] of String;
begin
  Cliente[1,1] := '1';
  Cliente[1,2] := 'José da Silva';

  Cliente[2,1] := '2';
  Cliente[2,2] := 'Ivo da Silva';

  CodigoProduto[1] := 10;
  CodigoProduto[2] := 20;
  CodigoProduto[3] := 30;
  CodigoProduto[4] := 40;
  CodigoProduto[5] := 50;

  case CodigoProduto[1] of
    10:ShowMessage('rsrs');
    20:ShowMessage('rsrs');
  else

  end;
end;

end.
