unit uVisializarFiltro;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TfVizualizaFiltro = class(TForm)
    Panel1: TPanel;
    btnFechar: TButton;
    m: TMemo;
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVizualizaFiltro: TfVizualizaFiltro;

implementation

uses uSelecionaFiltro;


{$R *.dfm}

procedure TfVizualizaFiltro.btnFecharClick(Sender: TObject);
begin
   fVizualizaFiltro.Close;
end;

procedure TfVizualizaFiltro.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

   Action := caFree;
   fVizualizaFiltro := nil;

end;

end.
