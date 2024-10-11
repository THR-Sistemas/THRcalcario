unit uImpressaoPesagem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AdvGlowButton, AdvToolBar, StdCtrls, ppDB,
  ppParameter, ppModule, raCodMod, ppBands, ppVar, ppCtrls, ppPrnabl,
  ppClass, ppCache, ppProd, ppReport, ppComm, ppRelatv, ppDBPipe, ppDBBDE,
  DB, DBTables, Grids, DBGrids, ppStrtch, ppSubRpt;

type
  TfImpressaoPesagem = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btSair: TAdvGlowButton;
    Panel1: TPanel;
    Edit1: TEdit;
    Label1: TLabel;
    Edit2: TEdit;
    Label2: TLabel;
    Edit3: TEdit;
    Label3: TLabel;
    qRel: TQuery;
    qRelCODCOLIGADA: TSmallintField;
    qRelIDPESAGEM: TIntegerField;
    qRelCODMOTORISTA: TStringField;
    qRelIDVEICULO: TIntegerField;
    qRelPESOBRUTO: TFloatField;
    qRelPESOCALIBRACAO: TFloatField;
    qRelPESO1: TFloatField;
    qRelPESO2: TFloatField;
    qRelTARACAMINHAO: TFloatField;
    qRelDATACRIACAO: TDateTimeField;
    qRelUSUARIOCRIACAO: TStringField;
    qRelDATAALTERACAO: TDateTimeField;
    qRelUSUARIOALTERACAO: TStringField;
    qRelPESOLIQUIDO: TFloatField;
    qRelPESLIQUIDOTOTAL: TFloatField;
    qRelPESOLIQUIDOTOTAL: TFloatField;
    qRelIDPRD: TIntegerField;
    qRelCODLOC: TStringField;
    qRelDATAHORACRIACAO: TDateTimeField;
    qRelNOME: TStringField;
    qRelDESC_PRD: TStringField;
    qRelCODCFO: TStringField;
    qRelPESO_LIQUIDO: TFloatField;
    qRelNOMECLIENTE: TStringField;
    qRelPLACA: TStringField;
    dsRel: TDataSource;
    ppBDEPipeline1: TppBDEPipeline;
    ppReport2: TppReport;
    ppParameterList2: TppParameterList;
    ppHeaderBand2: TppHeaderBand;
    ppDetailBand2: TppDetailBand;
    ppFooterBand2: TppFooterBand;
    ppLabel19: TppLabel;
    ppDBText14: TppDBText;
    ppLabel20: TppLabel;
    ppDBText15: TppDBText;
    ppLabel21: TppLabel;
    ppDBText16: TppDBText;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppDBText17: TppDBText;
    ppLabel24: TppLabel;
    ppDBText18: TppDBText;
    ppLabel25: TppLabel;
    ppDBText19: TppDBText;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppDBText22: TppDBText;
    ppLabel32: TppLabel;
    ppDBText23: TppDBText;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppDBText24: TppDBText;
    ppDBText25: TppDBText;
    ppDBText26: TppDBText;
    ppLabel36: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppLine1: TppLine;
    ppDetailBand1: TppDetailBand;
    ppSummaryBand1: TppSummaryBand;
    ppHeaderBand1: TppHeaderBand;
    ppLabel1: TppLabel;
    ppDBText3: TppDBText;
    ppLabel2: TppLabel;
    ppDBText4: TppDBText;
    ppLabel3: TppLabel;
    ppDBText5: TppDBText;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDBText6: TppDBText;
    ppLabel6: TppLabel;
    ppDBText7: TppDBText;
    ppLabel7: TppLabel;
    ppDBText8: TppDBText;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppDBText11: TppDBText;
    ppLabel14: TppLabel;
    ppDBText12: TppDBText;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppDBText13: TppDBText;
    ppDBText27: TppDBText;
    ppDBText28: TppDBText;
    ppLabel18: TppLabel;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    procedure btokClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fImpressaoPesagem: TfImpressaoPesagem;

implementation

uses uMain, uDM;

{$R *.dfm}

procedure TfImpressaoPesagem.btokClick(Sender: TObject);
begin
  if Trim(Edit1.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Número da Nota!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Trim(Edit2.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Série da Nota!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Trim(Edit3.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  qRel.Close;
  qRel.Params[0].Value := fMain.Empresa;
  qRel.Params[1].Value := Edit1.Text;
  qRel.Params[2].Value := Edit3.Text;
  qRel.Params[3].Value := Edit2.Text;
  qRel.Open;

//  if not qRel.IsEmpty then
    ppReport2.Print
//  else
//    Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfImpressaoPesagem.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfImpressaoPesagem.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    btSairClick(Nil);
end;

procedure TfImpressaoPesagem.FormShow(Sender: TObject);
begin
  Edit1.SetFocus;
end;

end.
