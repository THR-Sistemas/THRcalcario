unit udmEmbracal;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmEmbracal = class(TDataModule)
    dbIB: TDatabase;
    qCultura: TQuery;
    qCulturaCULTCOD: TIntegerField;
    qCulturaCULTNOME: TStringField;
    qCulturaCULTCENTCHAVE: TIntegerField;
    dsCultura: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEmbracal: TdmEmbracal;

implementation

uses uMain, uDM;

{$R *.dfm}

procedure TdmEmbracal.DataModuleCreate(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  if DM.qParTotal.FieldByName( 'INTEGRADELPHI' ).AsString = 'S' then
    fMain.timerConexaoDelphi.Enabled := True
  else
    fMain.timerConexaoDelphi.Enabled := False;

  try
    dbIB.Close;
    dbIB.Open;

    qCultura.Close;
    qCultura.Open;
  except
  end;
end;

procedure TdmEmbracal.DataModuleDestroy(Sender: TObject);
begin
  fMain.timerConexaoDelphi.Enabled := False;

  dbIB.Close;
end;

end.
