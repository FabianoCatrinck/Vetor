unit Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  TProduto = Record
    Nome: String;
    Quantidade: Integer;
  End;
type
  TFormPrincipal = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    EditNome: TEdit;
    EditQuantidade: TEdit;
    MemoItens: TMemo;
    Label3: TLabel;
    BotaoCadastrar: TBitBtn;
    BotaoExcluir: TBitBtn;
    procedure BotaoCadastrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BotaoExcluirClick(Sender: TObject);
  private
    { Private declarations }
    ProdutosCadastrados: Integer;
    //Produto: Array[1..5, 1..2] of String;
    Produto: Array[1..5] of TProduto;
  public
    { Public declarations }
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

//Solução tipo composto
procedure TFormPrincipal.BotaoCadastrarClick(Sender: TObject);
begin
  ProdutosCadastrados := ProdutosCadastrados + 1;

  if ProdutosCadastrados <= 5 then
    begin
      Produto[ProdutosCadastrados].Nome := EditNome.Text;
      Produto[ProdutosCadastrados].Quantidade := StrToInt(EditQuantidade.Text);
      MemoItens.Lines.Add(EditNome.Text + ' - ' + EditQuantidade.Text);
    end
  else
    ShowMessage('Limite de cadastro atingido!');

end;

{Solução original
procedure TFormPrincipal.BotaoCadastrarClick(Sender: TObject);
begin
  ProdutosCadastrados := ProdutosCadastrados + 1;

  if ProdutosCadastrados <= 5 then
    begin
      Produto[ProdutosCadastrados, 1] := EditNome.Text;
      Produto[ProdutosCadastrados, 2] := EditQuantidade.Text;
      MemoItens.Lines.Add(EditNome.Text + ' - ' + EditQuantidade.Text);
    end
  else
    ShowMessage('Limite de cadastro atingido!');

end;  }

//Solução com tipo composto
procedure TFormPrincipal.BotaoExcluirClick(Sender: TObject);
var
  ProdutoEncontrado: Boolean;
  Linha: Integer;
begin
  ProdutoEncontrado := False;
  Linha := 1;

  repeat
    if Produto[Linha].Nome = EditNome.Text then
    begin
      ProdutoEncontrado := True;

      Produto[Linha].Nome := '';
      Produto[Linha].Quantidade := 0;
    end;

    Linha := Linha + 1;
  until (Linha > 5) or (ProdutoEncontrado);

  if ProdutoEncontrado = False then
    Showmessage('Não foi localizado nenhum produto com o nome ' + EditNome.Text)
  else
    begin
      MemoItens.Clear;

      Linha := 1;

      repeat
        if Produto[Linha].Nome <> '' then
          MemoItens.Lines.Add(Produto[Linha].Nome + ' - ' + IntToStr(Produto[Linha].Quantidade));

        Linha := Linha + 1;
      until (Linha > 5);
    end;
end;

{Solução com loop repeat until
procedure TFormPrincipal.BotaoExcluirClick(Sender: TObject);
var
  ProdutoEncontrado: Boolean;
  Linha,
  Coluna: Integer;
begin
  ProdutoEncontrado := False;
  Linha := 1;

  repeat
    if Produto[Linha, 1] = EditNome.Text then
    begin
      ProdutoEncontrado := True;

      Coluna := 1;

      repeat
        Produto[Linha, Coluna] := '';
        Coluna := Coluna + 1;
      until (Coluna > 2);
    end;

    Linha := Linha + 1;
  until (Linha > 5) or (ProdutoEncontrado);

  if ProdutoEncontrado = False then
    Showmessage('Não foi localizado nenhum produto com o nome ' + EditNome.Text)
  else
    begin
      MemoItens.Clear;

      Linha := 1;

      repeat
        if Produto[Linha, 1] <> '' then
          MemoItens.Lines.Add(Produto[Linha, 1] + ' - ' + Produto[Linha, 2]);

        Linha := Linha + 1;
      until (Linha > 5);
    end;
end;  }

{Solução com loop while
procedure TFormPrincipal.BotaoExcluirClick(Sender: TObject);
var
  ProdutoEncontrado: Boolean;
  Linha,
  Coluna: Integer;
begin
  ProdutoEncontrado := False;
  Linha := 1;

  while Linha <= 5 do
  begin
    if Produto[Linha, 1] = EditNome.Text then
    begin
      ProdutoEncontrado := True;

      Coluna := 1;

      while Coluna <= 2 do
      begin
        Produto[Linha, Coluna] := '';
        Coluna := Coluna + 1;
      end;
    end;

    Linha := Linha + 1;
  end;

  if ProdutoEncontrado = False then
    Showmessage('Não foi localizado nenhum produto com o nome ' + EditNome.Text)
  else
    begin
      MemoItens.Clear;

      Linha := 1;

      while Linha <= 5 do
      begin
        if Produto[Linha, 1] <> ''  then
          MemoItens.Lines.Add(Produto[Linha, 1] + ' - ' + Produto[Linha, 2]);

        Linha := Linha + 1;
      end;
    end;
end;   }

{Solução usando o loop for
procedure TFormPrincipal.BotaoExcluirClick(Sender: TObject);
var
  ProdutoEncontrado: Boolean;
  Linha,
  Coluna: Integer;
begin
  ProdutoEncontrado := False;

  for Linha := 1 to 5 do
    if Produto[Linha, 1] = EditNome.Text then
    begin
      ProdutoEncontrado := True;

      for Coluna := 1 to 2 do
        Produto[Linha, Coluna] := '';
    end;

  if ProdutoEncontrado = False then
    Showmessage('Não foi localizado nenhum produto com o nome ' + EditNome.Text)
  else
    begin
      MemoItens.Clear;

      for Linha := 1 to 5 do
        if Produto[Linha, 1] <> ''  then
          MemoItens.Lines.Add(Produto[Linha, 1] + ' - ' + Produto[Linha, 2]);
    end;
end;  }

{Fonte original
procedure TFormPrincipal.BotaoExcluirClick(Sender: TObject);
var
  ProdutoEncontrado: Boolean;
begin
  ProdutoEncontrado := True;

  if Produto[1, 1] = EditNome.Text then
    begin
      Produto[1, 1] := '';
      Produto[1, 2] := '';
    end
  else
    if Produto[2, 1] = EditNome.Text then
      begin
        Produto[2, 1] := '';
        Produto[2, 2] := '';
      end
    else
      if Produto[3, 1] = EditNome.Text then
        begin
          Produto[3, 1] := '';
          Produto[3, 2] := '';
        end
     else
        if Produto[4, 1] = EditNome.Text then
          begin
            Produto[4, 1] := '';
            Produto[4, 2] := '';
          end
        else
          if Produto[5, 1] = EditNome.Text then
            begin
              Produto[5, 1] := '';
              Produto[5, 2] := '';
            end
          else
            begin
              ProdutoEncontrado := False;
              Showmessage('Não foi localizado nenhum produto com o nome ' + EditNome.Text);
            end;

  if ProdutoEncontrado then
  begin
    MemoItens.Clear;

    if Produto[1, 1] <> ''  then
      MemoItens.Lines.Add(Produto[1, 1] + ' - ' + Produto[1, 2]);

    if Produto[2, 1] <> '' then
      MemoItens.Lines.Add(Produto[2, 1] + ' - ' + Produto[2, 2]);

    if Produto[3, 1] <> '' then
      MemoItens.Lines.Add(Produto[3, 1] + ' - ' + Produto[3, 2]);

    if Produto[4, 1] <> '' then
      MemoItens.Lines.Add(Produto[4, 1] + ' - ' + Produto[4, 2]);

    if Produto[5, 1] <> '' then
      MemoItens.Lines.Add(Produto[5, 1] + ' - ' + Produto[5, 2]);
  end;
end;   }

procedure TFormPrincipal.FormShow(Sender: TObject);
begin
  ProdutosCadastrados := 0;
end;

end.
