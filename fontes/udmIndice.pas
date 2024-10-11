unit udmIndice;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmIndice = class(TDataModule)
    qIndice: TQuery;
    dsIndice: TDataSource;
    qIndiceCODCOLIGADA: TSmallintField;
    qIndiceCODINDICE: TStringField;
    qIndiceDESCRICAO: TStringField;
    qIndiceINDICE: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmIndice: TdmIndice;

implementation

{$R *.dfm}

end.
