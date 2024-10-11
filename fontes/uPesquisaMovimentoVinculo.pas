unit uPesquisaMovimentoVinculo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,  JvExControls, JvDBLookup,
  StdCtrls, AdvGlowButton, Mask, JvExMask, JvToolEdit, AdvToolBar, Buttons,
  ExtCtrls, DB, DBTables, DBGrids, DBGridEh, DBGridEhImpExp, JvExDBGrids, JvDBGrid,
  Grids ;

type
  TfPesquisaMovimentoVinculo = class(TForm)
    Panel1: TPanel;
    btOK: TBitBtn;
    btSair: TBitBtn;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    dbgVinculo: TJvDBGrid;
    dsVisaoMovimento: TDataSource;
    qVisaoMovimento: TQuery;
    sbAlteraColuna: TAdvToolBarButton;
    qVisaoMovimentoCODCOLIGADA: TSmallintField;
    qVisaoMovimentoIDMOV: TIntegerField;
    qVisaoMovimentoCODFILIAL: TSmallintField;
    qVisaoMovimentoCODCFO: TStringField;
    qVisaoMovimentoSTATUS: TStringField;
    qVisaoMovimentoDATAEMISSAO: TDateTimeField;
    qVisaoMovimentoDATASAIDA: TDateTimeField;
    qVisaoMovimentoNORDEM: TStringField;
    qVisaoMovimentoCODCPG: TStringField;
    qVisaoMovimentoVALORBRUTO: TFloatField;
    qVisaoMovimentoVALORTOTALIPI: TFloatField;
    qVisaoMovimentoQUANTIDADETOTAL: TFloatField;
    qVisaoMovimentoVALORLIQUIDO: TFloatField;
    qVisaoMovimentoOBSERVACAO: TStringField;
    qVisaoMovimentoVALORDESC: TFloatField;
    qVisaoMovimentoPESOLIQUIDO: TFloatField;
    qVisaoMovimentoPESOBRUTO: TFloatField;
    qVisaoMovimentoDATAMOVIMENTO: TDateTimeField;
    qVisaoMovimentoFRETECIFOUFOB: TSmallintField;
    qVisaoMovimentoVALORFRETE: TFloatField;
    qVisaoMovimentoCODTRA: TStringField;
    qVisaoMovimentoCODTRA2: TStringField;
    qVisaoMovimentoCODCOLCFO: TSmallintField;
    qVisaoMovimentoCODUSUARIO: TStringField;
    qVisaoMovimentoDATAENTREGA: TDateTimeField;
    qVisaoMovimentoUSUARIOCRIACAO: TStringField;
    qVisaoMovimentoDATACRIACAO: TDateTimeField;
    qVisaoMovimentoUSUARIOALTERACAO: TStringField;
    qVisaoMovimentoDATAALTERACAO: TDateTimeField;
    qVisaoMovimentoHISTORICOLONGO: TMemoField;
    qVisaoMovimentoVALOREXTRA2: TFloatField;
    qVisaoMovimentoCONTATO: TStringField;
    qVisaoMovimentoMOVIMPRESSO: TSmallintField;
    qVisaoMovimentoMOVENVIADO: TSmallintField;
    qVisaoMovimentoMOTIVOCANCELAMENTO: TStringField;
    qVisaoMovimentoCODUSUARIOAPROVACAO: TStringField;
    qVisaoMovimentoDATAAPROVACAO: TDateTimeField;
    qVisaoMovimentoTIPOMOVIMENTO: TSmallintField;
    qVisaoMovimentoIDMOVGERADO: TIntegerField;
    qVisaoMovimentoNORDEMGERADO: TStringField;
    qVisaoMovimentoFRETECIFOUFOB2: TSmallintField;
    qVisaoMovimentoVALORFRETE2: TFloatField;
    qVisaoMovimentoCODRPR: TStringField;
    qVisaoMovimentoCODVEN: TStringField;
    qVisaoMovimentoVALORSERVICO: TFloatField;
    qVisaoMovimentoCODCXA: TStringField;
    qVisaoMovimentoFRETEEMITIDO: TSmallintField;
    qVisaoMovimentoCODUSUARIOFRETE: TStringField;
    qVisaoMovimentoDATAFRETE: TDateTimeField;
    qVisaoMovimentoIDNAT: TIntegerField;
    qVisaoMovimentoIDMOVDESDOBRA: TIntegerField;
    qVisaoMovimentoNUMEROMOVGERADO: TStringField;
    qVisaoMovimentoNUMPROCESSO: TStringField;
    qVisaoMovimentoCULTURA: TStringField;
    qVisaoMovimentoDESTACAFRETE: TSmallintField;
    qVisaoMovimentoNOTAMAE: TSmallintField;
    qVisaoMovimentoMENSAGEMPESAGEM: TMemoField;
    qVisaoMovimentoMENSAGEMNOTA: TMemoField;
    qVisaoMovimentoIDTIPONF: TIntegerField;
    qVisaoMovimentoIDMOVORIGEM: TIntegerField;
    qVisaoMovimentoCARREGATTRA: TSmallintField;
    qVisaoMovimentoDATAVENCIMENTO: TDateTimeField;
    qVisaoMovimentoIDINTEGRACAO: TIntegerField;
    qVisaoMovimentoIDPEDIDO: TIntegerField;
    qVisaoMovimentoBLOQUEIO: TStringField;
    qVisaoMovimentoVALORFRETEFOB: TFloatField;
    qVisaoMovimentoNFNFREF: TIntegerField;
    qVisaoMovimentoNFNFREFDATA: TDateTimeField;
    qVisaoMovimentoDATAVALIDADE: TDateTimeField;
    qVisaoMovimentoFLAGOPERACAOTERCEIRO: TStringField;
    qVisaoMovimentoIDMOVVINCULADO: TIntegerField;
    qVisaoMovimentoNOMECLIENTE: TStringField;
    qVisaoMovimentoNOMECPG: TStringField;
    qVisaoMovimentoOBSERVACAOPRODUTO: TStringField;
    qVisaoMovimentoSALDO: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure dbgVinculoDblClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fPesquisaMovimentoVinculo: TfPesquisaMovimentoVinculo;

implementation

uses uDM, uMain, uVisaoMovimento, uConfiguraColuna, uFuncCustom;

{$R *.dfm}

procedure TfPesquisaMovimentoVinculo.FormShow(Sender: TObject);
begin
  qVisaoMovimento.Close;
  qVisaoMovimento.SQL.Clear;
  qVisaoMovimento.SQL.Add(' SELECT A.*, ' +
                          '        B.NOMEFANTASIA NOMECLIENTE, ' +
                          '        C.NOME NOMECPG, ' +
                          '        (SELECT SALDO FROM CRMSALDOVENDA WHERE IDCRMSALDOVENDA = (SELECT MAX(IDCRMSALDOVENDA) FROM CRMSALDOVENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ((IDMOVVINCULADO = A.IDMOV) OR ((IDMOV = A.IDMOV) AND (IDMOVVINCULADO = 0)))) AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') SALDO ' +
                          '   FROM CRMMOVIMENTO A, ' +
                          '        FCFO B, ' +
                          '        TCPG C ' +
                          ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          '   AND A.FLAGOPERACAOTERCEIRO = ''S'' ' +
                          '   AND A.QUANTIDADETOTAL > 0 ' +
//                          '   AND A.STATUS = ''O'' ' +
                          '   AND ((A.CODCFO = B.CODCFO) OR (B.CODCFO = 0)) ' +
                          '   AND A.CODCFO = B.CODCFO ' +
                          '   AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                          '   AND A.IDTIPONF IN (2,3) ' +
                          '   AND A.CODCPG = C.CODCPG ' +
                          '   AND (SELECT SALDO FROM CRMSALDOVENDA WHERE IDCRMSALDOVENDA = (SELECT MAX(IDCRMSALDOVENDA) FROM CRMSALDOVENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ((IDMOVVINCULADO = A.IDMOV) OR ((IDMOV = A.IDMOV) AND (IDMOVVINCULADO = 0)))) AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') > 0 ' +
                          '   AND IDMOV IN (SELECT IDMOV FROM CRMSALDOVENDA WHERE SALDO > 0 AND CODCOLIGADA = A.CODCOLIGADA AND IDMOVVINCULADO = 0) ');
//                          '   AND ISNULL(A.QUANTIDADETOTAL, 0) > ISNULL((SELECT SUM(ISNULL(QUANTIDADETOTAL, 0)) FROM CRMMOVIMENTO WHERE STATUS <> ''C'' AND CODCOLIGADA = A.CODCOLIGADA AND IDMOVVINCULADO = A.IDMOV), 0) ');
  qVisaoMovimento.Open;

  CarregaGridj( dbgVinculo );
end;

procedure TfPesquisaMovimentoVinculo.btOKClick(Sender: TObject);

  function SaldoSuperiorPedido(IdMovVinculado: Integer): Boolean;
  var QuantidadePedidoInicial, QtdAux : Real;
  begin
    with DM do
    begin
      QtdAux := 0;

      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT QUANTIDADETOTAL ' +
                   '   FROM CRMMOVIMENTO ' +
                   '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND IDMOV = ' + IntToStr(IdMovVinculado));
      QAux.Open;

      QuantidadePedidoInicial := QAux.FieldByName('QUANTIDADETOTAL').AsFloat;

      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT SUM(QUANTIDADETOTAL) QUANTIDADETOTAL ' +
                   '   FROM CRMMOVIMENTO ' +
                   '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
//                   '    AND STATUS <> ''C'' '+
                   '    AND IDMOV IN( SELECT IDMOV ' +
                   '                    FROM CRMMOVIMENTO ' +
                   '                   WHERE IDMOV = IDMOVORIGEM ' +
                   '                     AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '                     AND IDMOVVINCULADO = ' + IntToStr(IdMovVinculado) + ') ');
      QAux.Open;

      QtdAux := QAux.FieldByName('QUANTIDADETOTAL').AsFloat;

(*      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT SUM(A.PESOLIQUIDOTOTAL) PESO ' +
                   '   FROM CRMITMMOVIMENTO A, CRMMOVIMENTO B ' +
                   ' WHERE A.IDMOV = B.IDMOV ' +
                   '    AND B.STATUS = ''C'' '+
                   '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                   '    AND B.IDMOVVINCULADO = ' + IntToStr(IdMovVinculado) +
                   '    AND B.IDMOV <> B.IDMOVVINCULADO ' +
                   '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      QAux.Open;

      QtdAux := QtdAux + QAux.FieldByName('PESO').AsFloat;    *)

      if (QtdAux + fVisaoMovimento.qVisaoMovimentoQUANTIDADETOTAL.AsFloat) > QuantidadePedidoInicial then
        Result := True
      else
        Result := False;
    end;
  end;

begin
//  if SaldoSuperiorPedido(qVisaoMovimento.FieldByName('IDMOVORIGEM').AsInteger) then
  if qVisaoMovimentoSALDO.AsFloat < fVisaoMovimento.qVisaoMovimentoQUANTIDADETOTAL.AsFloat then
  begin
    Application.MessageBox('Não é possível realizar o vínculo!' + #13 +
                           'Saldo excede o total do pedido de origem', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  fVisaoMovimento.IdPedidoVinculo := qVisaoMovimento.FieldByName('IDMOVORIGEM').AsInteger;
  Close;
end;

procedure TfPesquisaMovimentoVinculo.btSairClick(Sender: TObject);
begin
  fVisaoMovimento.IdPedidoVinculo := 0;
  Close;
end;

procedure TfPesquisaMovimentoVinculo.dbgVinculoDblClick(Sender: TObject);
begin
  btOKClick(Nil);
end;

procedure TfPesquisaMovimentoVinculo.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgVinculo;
  fConfiguraColuna.ShowModal;

  CarregaGridj( dbgVinculo );
end;

end.
