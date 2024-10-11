unit udmFilialDePara;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmFilialDePara = class(TDataModule)
    qFilialDePara: TQuery;
    dsFilialDePara: TDataSource;
    qFilialDeParaCODCOLIGADA: TIntegerField;
    qFilialDeParaCODFILIALDE: TIntegerField;
    qFilialDeParaCODFILIALPARA: TIntegerField;
    qFilial: TQuery;
    dsFilial: TDataSource;
    qFilialCODCOLIGADA: TSmallintField;
    qFilialNOMEFANTASIA: TStringField;
    qFilial2: TQuery;
    dsFilial2: TDataSource;
    qFilial2CODCOLIGADA: TSmallintField;
    qFilial2NOMEFANTASIA: TStringField;
    qFilialCODFILIAL: TSmallintField;
    qFilial2CODFILIAL: TSmallintField;
    qAux: TQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure qFilialDeParaNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFilialDePara: TdmFilialDePara;

implementation

uses uMain, uDM;

{$R *.dfm}

procedure TdmFilialDePara.DataModuleCreate(Sender: TObject);
begin
  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

  if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
    qFilial2.Open;
end;

procedure TdmFilialDePara.qFilialDeParaNewRecord(DataSet: TDataSet);
begin
  qFilialDeParaCODCOLIGADA.Value := fMain.Empresa;
end;

end.
