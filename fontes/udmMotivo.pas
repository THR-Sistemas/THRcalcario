unit udmMotivo;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmMotivo = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qVisaoCODCOLIGADA: TSmallintField;
    qVisaoIDMOTIVO: TIntegerField;
    qVisaoDESCRICAO: TMemoField;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroIDMOTIVO: TIntegerField;
    qCadastroDESCRICAO: TMemoField;
    qVisaoIDENTIFICADOR: TStringField;
    qCadastroIDENTIFICADOR: TStringField;
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qVisaoAfterOpen(DataSet: TDataSet);
    procedure qVisaoDESCRICAOGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMotivo: TdmMotivo;

implementation

uses uMain;

{$R *.dfm}

procedure TdmMotivo.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDMOTIVO.AsInteger;
  qCadastro.Open;
end;

procedure TdmMotivo.qVisaoAfterOpen(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDMOTIVO.AsInteger;
  qCadastro.Open;
end;

procedure TdmMotivo.qVisaoDESCRICAOGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
   Text := Copy(dmMotivo.qVisaoDESCRICAO.AsString, 1, 50);
end;

end.
