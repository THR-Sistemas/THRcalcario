unit untTelasGerais;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls;

type
  TfTelasGerais = class(TForm)
    pItensResumo: TPanel;
  private
    { Private declarations }
  public
    View: integer;
    { Public declarations }
  end;

var
  fTelasGerais: TfTelasGerais;

implementation

{$R *.dfm}

end.
