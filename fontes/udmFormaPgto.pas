unit udmFormaPgto;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants;

type
  TdmFormaPgto = class(TDataModule)
    dsFormaPgto: TDataSource;
    qFormaPgto: TQuery;
    qFormaPgtoCODCOLIGADA: TSmallintField;
    qFormaPgtoCODCPG: TStringField;
    qCPG: TQuery;
    dsCPG: TDataSource;
    qCPGCODCOLIGADA: TSmallintField;
    qCPGCODCPG: TStringField;
    qCPGNOME: TStringField;
    qCPGARREDPRIMOUULT: TStringField;
    qCPGARREDDEZOUCENT: TStringField;
    qCPGNUMVETCONDICOES: TSmallintField;
    qCPGVALORPAGAMENTO1: TFloatField;
    qCPGQUANTASVEZES1: TSmallintField;
    qCPGPERIODOEMDIAS1: TSmallintField;
    qCPGPRAZO1: TSmallintField;
    qCPGCONTAGEMDIAS1: TStringField;
    qCPGTIPO1: TStringField;
    qCPGVALORPAGAMENTO2: TFloatField;
    qCPGQUANTASVEZES2: TSmallintField;
    qCPGPERIODOEMDIAS2: TSmallintField;
    qCPGPRAZO2: TSmallintField;
    qCPGCONTAGEMDIAS2: TStringField;
    qCPGTIPO2: TStringField;
    qCPGVALORPAGAMENTO3: TFloatField;
    qCPGQUANTASVEZES3: TSmallintField;
    qCPGPERIODOEMDIAS3: TSmallintField;
    qCPGPRAZO3: TSmallintField;
    qCPGCONTAGEMDIAS3: TStringField;
    qCPGTIPO3: TStringField;
    qCPGVALORPAGAMENTO4: TFloatField;
    qCPGQUANTASVEZES4: TSmallintField;
    qCPGPERIODOEMDIAS4: TSmallintField;
    qCPGPRAZO4: TSmallintField;
    qCPGCONTAGEMDIAS4: TStringField;
    qCPGTIPO4: TStringField;
    qCPGVALORPAGAMENTO5: TFloatField;
    qCPGQUANTASVEZES5: TSmallintField;
    qCPGPERIODOEMDIAS5: TSmallintField;
    qCPGPRAZO5: TSmallintField;
    qCPGCONTAGEMDIAS5: TStringField;
    qCPGTIPO5: TStringField;
    qCPGDEFLATOR: TFloatField;
    qCPGAPLICACAOFRM: TStringField;
    qCPGCODFRMPRECO1: TStringField;
    qCPGCODFRMPRECO2: TStringField;
    qCPGDIACARENCIA: TSmallintField;
    qCPGTAXAJUROS: TFloatField;
    qCPGJUROSCOMPOSTO: TSmallintField;
    qCPGPLANOPAGTO: TSmallintField;
    qCPGCAPITALIZMENSAL: TFloatField;
    qCPGPLANOCOMPRA: TSmallintField;
    qCPGPLANOVENDA: TSmallintField;
    qCPGDIASVENCSEMANA: TIntegerField;
    qCPGCODFRMPRIMPARCELA: TStringField;
    qCPGINATIVO: TSmallintField;
    qCPGRECCREATEDBY: TStringField;
    qCPGRECCREATEDON: TDateTimeField;
    qCPGRECMODIFIEDBY: TStringField;
    qCPGRECMODIFIEDON: TDateTimeField;
    qFormaPgtoPEDPGTOTIPO: TStringField;
    qFormaPgtoPEDPGTONPARC: TStringField;
    qFormaPgtoPEDPGTOVENC: TDateTimeField;
    qFormaPgtoPEDCOBTIPO: TStringField;
    qFormaPgtoPEDCOBBANCO: TStringField;
    qFormaPgtoPEDPGTOPRAZOST: TStringField;
    dsVisaoFormaPgto: TDataSource;
    qVisaoFormaPgto: TQuery;
    qVisaoFormaPgtoCODCOLIGADA: TSmallintField;
    qVisaoFormaPgtoCODCPG: TStringField;
    qVisaoFormaPgtoPEDPGTOTIPO: TStringField;
    qVisaoFormaPgtoPEDPGTONPARC: TStringField;
    qVisaoFormaPgtoPEDPGTOVENC: TDateTimeField;
    qVisaoFormaPgtoPEDCOBTIPO: TStringField;
    qVisaoFormaPgtoPEDCOBBANCO: TStringField;
    qVisaoFormaPgtoPEDPGTOPRAZOST: TStringField;
    qVisaoFormaPgtoNOME: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoFormaPgtoAfterScroll(DataSet: TDataSet);
    procedure qFormaPgtoAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLPadrao : String;
  end;

var
  dmFormaPgto: TdmFormaPgto;

implementation

uses uMain;

{$R *.dfm}

procedure TdmFormaPgto.DataModuleCreate(Sender: TObject);
begin
  qFormaPgto.Close;
  qFormaPgto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFormaPgto.Open;

  SQLPadrao := ' SELECT A.*, B.NOME FROM CRMPLANODELPHIRM A, TCPG B ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.CODCPG = B.CODCPG ';
end;

procedure TdmFormaPgto.qVisaoFormaPgtoAfterScroll(DataSet: TDataSet);
begin
  qFormaPgto.Close;
  qFormaPgto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFormaPgto.Open;

  if not qVisaoFormaPgto.IsEmpty then
    qFormaPgto.Locate('CODCOLIGADA;CODCPG', varArrayOf([qVisaoFormaPgtoCODCOLIGADA.Value, qVisaoFormaPgtoCODCPG.Value]), [loCaseInsensitive, loPartialKey]);

end;

procedure TdmFormaPgto.qFormaPgtoAfterInsert(DataSet: TDataSet);
begin
  qFormaPgtoPEDCOBTIPO.AsString := '1';
end;

end.
