unit udmIntegracaoCRM;

interface

uses
  SysUtils, Classes, DBTables, Provider, DB, DBClient, Messages, Forms,
  FMTBcd, SqlExpr, DBXpress, LbClass, Variants, Dialogs;

type
  TdmIntegracaoCRM = class(TDataModule)
    cdsCRMVEICULO: TClientDataSet;
    dspCRMVEICULO: TDataSetProvider;
    qCRMVEICULO: TQuery;
    cdsCRMVEICULO2: TClientDataSet;
    dspCRMVEICULO2: TDataSetProvider;
    qCRMVEICULO2: TQuery;
    cdsCRMTRANSPORTADORA: TClientDataSet;
    dspCRMTRANSPORTADORA: TDataSetProvider;
    qCRMTRANSPORTADORA: TQuery;
    cdsCRMTRANSPORTADORA2: TClientDataSet;
    dspCRMTRANSPORTADORA2: TDataSetProvider;
    qCRMTRANSPORTADORA2: TQuery;
    cdsCRMVEICULOTRANSPORTADORA: TClientDataSet;
    dspCRMVEICULOTRANSPORTADORA: TDataSetProvider;
    qCRMVEICULOTRANSPORTADORA: TQuery;
    cdsCRMVEICULOTRANSPORTADORA2: TClientDataSet;
    dspCRMVEICULOTRANSPORTADORA2: TDataSetProvider;
    qCRMVEICULOTRANSPORTADORA2: TQuery;
    cdsCRMMOTORISTA: TClientDataSet;
    dspCRMMOTORISTA: TDataSetProvider;
    qCRMMOTORISTA: TQuery;
    cdsCRMMOTORISTA2: TClientDataSet;
    dspCRMMOTORISTA2: TDataSetProvider;
    qCRMMOTORISTA2: TQuery;
    cdsCRMMOVIMENTO: TClientDataSet;
    dspCRMMOVIMENTO: TDataSetProvider;
    qCRMMOVIMENTO: TQuery;
    cdsCRMMOVIMENTO2: TClientDataSet;
    dspCRMMOVIMENTO2: TDataSetProvider;
    qCRMMOVIMENTO2: TQuery;
    cdsCRMITMMOVIMENTO: TClientDataSet;
    dspCRMITMMOVIMENTO: TDataSetProvider;
    qCRMITMMOVIMENTO: TQuery;
    cdsCRMITMMOVIMENTO2: TClientDataSet;
    dspCRMITMMOVIMENTO2: TDataSetProvider;
    qCRMITMMOVIMENTO2: TQuery;
    cdsCRMPESAGEM: TClientDataSet;
    dspCRMPESAGEM: TDataSetProvider;
    qCRMPESAGEM: TQuery;
    cdsCRMPESAGEM2: TClientDataSet;
    dspCRMPESAGEM2: TDataSetProvider;
    qCRMPESAGEM2: TQuery;
    cdsCRMRELAC: TClientDataSet;
    dspCRMRELAC: TDataSetProvider;
    qCRMRELAC: TQuery;
    cdsCRMRELAC2: TClientDataSet;
    dspCRMRELAC2: TDataSetProvider;
    qCRMRELAC2: TQuery;
    cdsCRMLANCAMENTO: TClientDataSet;
    dspCRMLANCAMENTO: TDataSetProvider;
    qCRMLANCAMENTO: TQuery;
    cdsCRMLANCAMENTO2: TClientDataSet;
    dspCRMLANCAMENTO2: TDataSetProvider;
    qCRMLANCAMENTO2: TQuery;
    cdsIntegracao: TClientDataSet;
    dspIntegracao: TDataSetProvider;
    qIntegracao: TQuery;
    cdsIntegracao2: TClientDataSet;
    dspIntegracao2: TDataSetProvider;
    qIntegracao2: TQuery;
    procedure dspCRMVEICULO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMTRANSPORTADORA2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMMOTORISTA2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMVEICULOTRANSPORTADORA2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMMOVIMENTO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMITMMOVIMENTO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMPESAGEM2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMRELAC2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspCRMLANCAMENTO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure MostraErro(MsgErro: String);
    procedure dspIntegracao2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspIntegracaoUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmIntegracaoCRM: TdmIntegracaoCRM;

implementation

uses uMain, udmIntegracao;

{$R *.dfm}

procedure TdmIntegracaoCRM.dspCRMVEICULO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMVEICULO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMTRANSPORTADORA2UpdateError(
  Sender: TObject; DataSet: TCustomClientDataSet; E: EUpdateError;
  UpdateKind: TUpdateKind; var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMTRANSPORTADORA - ' + e.Message;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMMOTORISTA2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMMOTORISTA - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMVEICULOTRANSPORTADORA2UpdateError(
  Sender: TObject; DataSet: TCustomClientDataSet; E: EUpdateError;
  UpdateKind: TUpdateKind; var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMVEICULOTRANSPORTADORA - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMMOVIMENTO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMMOVIMENTO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMITMMOVIMENTO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMITMMOVIMENTO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMPESAGEM2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMPESAGEM - ' + e.Message;
    dmIntegracao.ErroIntegracaoPesagem := e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMRELAC2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMRELAC - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspCRMLANCAMENTO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro CRMLANCAMENTO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.MostraErro(MsgErro: String);
begin
  if (Pos('CONSTRAINT', UpperCase(MsgErro)) <> 0) and (Pos('VIOLATION', UpperCase(MsgErro)) <> 0) and (Pos('PK', UpperCase(MsgErro)) <> 0) then
    ShowMessage(MsgErro);
end;

procedure TdmIntegracaoCRM.dspIntegracao2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro Integração II - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracaoCRM.dspIntegracaoUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro Integração - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

end.
