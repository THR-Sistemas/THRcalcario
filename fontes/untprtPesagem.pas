unit untprtPesagem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvToolBar, StdCtrls, Mask, JvExMask, JvSpin,
  ExtCtrls;

type
  TfrmImpressao = class(TForm)
    pPrint: TPanel;
    Panel2: TAdvDockPanel;
    cbPrimeira: TCheckBox;
    cbSegunda: TCheckBox;
    seNum: TJvSpinEdit;
    Label1: TLabel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btSair: TAdvGlowButton;
    procedure btokClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmImpressao: TfrmImpressao;

implementation

uses uCadastroControleBalanca, uDM, uMain, DB;

{$R *.dfm}

procedure TfrmImpressao.btokClick(Sender: TObject);
begin
  if (not cbPrimeira.Checked ) and ( not cbSegunda.Checked ) then
  begin
    ShowMessage( 'Aviso: Selecione pelo menos uma pesagem a ser impressa!' );
    Exit;
  end;

  if ( cbPrimeira.Checked ) and ( cbSegunda.Checked ) then
     fCadastroControleBalanca.tipoimpresso := 12
  else
  if ( cbPrimeira.Checked ) then
     fCadastroControleBalanca.tipoimpresso := 1
  else
  if ( cbSegunda.Checked ) then
     fCadastroControleBalanca.tipoimpresso := 2;

  fCadastroControleBalanca.numerocopia := seNum.AsInteger;

  Self.Close;

end;

procedure TfrmImpressao.btSairClick(Sender: TObject);
begin
  fCadastroControleBalanca.flag_cancelar := true;
  Close;
end;

procedure TfrmImpressao.FormShow(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;

    seNum.Value := qParTotal.FieldByName('NUMEROCOPIASPESAGEM').AsInteger
  end;

  btok.SetFocus;
end;

end.
