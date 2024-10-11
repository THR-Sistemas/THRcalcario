unit udmClientedePara;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmClientedePara = class(TDataModule)
    qryVisaoClientedePara: TQuery;
    dtsVisaoClientedePara: TDataSource;
    qryVisaoClientedeParaCODCOLIGADA: TSmallintField;
    qryVisaoClientedeParaIDCLIENTE: TIntegerField;
    qryVisaoClientedeParaCODCFODE: TStringField;
    qryVisaoClientedeParaCODCOLCFODE: TSmallintField;
    qryVisaoClientedeParaCODCFOPARA: TStringField;
    qryVisaoClientedeParaCODCOLCFOPARA: TSmallintField;
    qryVisaoClientedeParaNOMEDE: TStringField;
    qryVisaoClientedeParaNOMEFANTASIADE: TStringField;
    qryVisaoClientedeParaNOMEPARA: TStringField;
    qryVisaoClientedeParaNOMEFANTASIAPARA: TStringField;
    qryCadastro: TQuery;
    dtsCadastro: TDataSource;
    qryCadastroCODCOLIGADA: TSmallintField;
    qryCadastroIDCLIENTE: TIntegerField;
    qryCadastroCODCFODE: TStringField;
    qryCadastroCODCOLCFODE: TSmallintField;
    qryCadastroCODCFOPARA: TStringField;
    qryCadastroCODCOLCFOPARA: TSmallintField;
    qCliente: TQuery;
    qClienteCODCOLIGADA: TSmallintField;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    dsCliente: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryVisaoClientedeParaAfterScroll(DataSet: TDataSet);
    procedure qryVisaoClientedeParaAfterOpen(DataSet: TDataSet);
    procedure qryCadastroAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    sqlCliente: String;
    { Public declarations }
  end;

var
  dmClientedePara: TdmClientedePara;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmClientedePara.DataModuleCreate(Sender: TObject);
begin
  sqlCliente := ' SELECT DEPARA.*, DE.NOME NOMEDE, DE.NOMEFANTASIA NOMEFANTASIADE, ' ;
  sqlCliente := sqlCliente + ' PARA.NOME NOMEPARA, PARA.NOMEFANTASIA NOMEFANTASIAPARA ' ;
  sqlCliente := sqlCliente + ' FROM CRMCLIENTEDEPARA DEPARA, FCFO DE, FCFO PARA  ' ;
  sqlCliente := sqlCliente + ' WHERE DEPARA.CODCFODE = DE.CODCFO ' ;
  sqlCliente := sqlCliente + ' AND DEPARA.CODCOLCFODE = DE.CODCOLIGADA ' ;
  sqlCliente := sqlCliente + ' AND DEPARA.CODCFOPARA = PARA.CODCFO ' ;
  sqlCliente := sqlCliente + ' AND DEPARA.CODCOLCFOPARA = PARA.CODCOLIGADA ' ;

end;

procedure TdmClientedePara.qryVisaoClientedeParaAfterScroll(
  DataSet: TDataSet);
begin
  qryCadastro.Close;
  qryCadastro.Params[0].Value := qryVisaoClientedeParaCODCFODE.AsString;
  qryCadastro.Params[1].Value := qryVisaoClientedeParaCODCOLCFODE.AsInteger;
  qryCadastro.Params[2].Value := qryVisaoClientedeParaCODCFOPARA.AsString;
  qryCadastro.Params[3].Value := qryVisaoClientedeParaCODCOLCFOPARA.AsInteger;
  qryCadastro.Params[4].Value := qryVisaoClientedeParaCODCOLIGADA.AsInteger;
  qryCadastro.Open;
end;

procedure TdmClientedePara.qryVisaoClientedeParaAfterOpen(
  DataSet: TDataSet);
begin
  qryCadastro.Close;
  qryCadastro.Params[0].Value := qryVisaoClientedeParaCODCFODE.AsString;
  qryCadastro.Params[1].Value := qryVisaoClientedeParaCODCOLCFODE.AsInteger;
  qryCadastro.Params[2].Value := qryVisaoClientedeParaCODCFOPARA.AsString;
  qryCadastro.Params[3].Value := qryVisaoClientedeParaCODCOLCFOPARA.AsInteger;
  qryCadastro.Params[4].Value := qryVisaoClientedeParaCODCOLIGADA.AsInteger;
  qryCadastro.Open;  
end;

procedure TdmClientedePara.qryCadastroAfterInsert(DataSet: TDataSet);
begin
  qryCadastroCODCOLIGADA.AsInteger := fMain.Empresa;
  qryCadastroIDCLIENTE.AsInteger := valorAutomatico( 'IDCLIENTE' , 'Z' );
end;

end.
