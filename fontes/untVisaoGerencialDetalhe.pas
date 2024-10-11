unit untVisaoGerencialDetalhe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, JvExDBGrids, JvDBGrid, ExtCtrls,
  AdvToolBar, AdvGlowButton, Math;

type
  TfVisaoGerencialDetalhe = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    Panel2: TPanel;
    dbgCliente: TJvDBGrid;
    Panel1: TPanel;
    lbTotalItem: TLabel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    btIntegrar: TAdvGlowButton;
    dbgFrete: TJvDBGrid;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btIntegrarClick(Sender: TObject);
    procedure GerarRelacionamentoMovimentos(IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String; CodCondicaoPagto: String);
    procedure GerarRelacionamentoMovimentosCompra(IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String);
    procedure GerarRelacionamentoMovimentosFretePagar(IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String);
    procedure FormCreate(Sender: TObject);
    function RetornaCentroCustoGerencialCompra(Coligada: Integer; CodCFO: String): String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoGerencialDetalhe: TfVisaoGerencialDetalhe;

implementation

uses udmGerencial, uMain, uFuncCustom, DB, untVisaoGerencial, uDM;

{$R *.dfm}

procedure TfVisaoGerencialDetalhe.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfVisaoGerencialDetalhe.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu(fVisaoGerencialDetalhe);

  fVisaoGerencialDetalhe := Nil;
  Action := caFree;
end;

procedure TfVisaoGerencialDetalhe.FormShow(Sender: TObject);
begin                                                
  dmGerencial.qVisaoDetalheAfterOpen(Nil);
end;

procedure TfVisaoGerencialDetalhe.btIntegrarClick(Sender: TObject);
var CODTB1FLX, CODTB1FLXAUX, Aux, CODTB1FLXAUX_COMPRA, CODTB1FLXAUX_FRETE,
    CODTDO_COMPRA, CODTDO_FRETE, CODTDO_FRETE_PAGAR, CODCXAFRETE_PAGAR, CODCPG_TRANSP, CODCCUSTO_TRANSP, CODCPG, CODCPG_AUX : String;
    Valor : Real;
    ColigadaAux, FilialAux, varIDCRMANALISEFECHAMENTO, varIDCRMANALISEFECHAMENTOPAI : Integer;

  function RetornaFTB1(IDPRD: Integer; Coligada: Integer; Filial: Integer): String;
  begin
    with dmGerencial do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMRELACFATURAMENTO WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODFILIAL = ' + IntToStr(Filial) + ' AND IDPRD = ' + IntToStr(IDPRD));
      qAux.Open;

      Result := qAux.FieldByName('CODTB1FL').AsString;
    end;
  end;

  function RetornaCampoTransportadora(Coligada: Integer; CodCFOTra: String; Campo: String): String;
  begin
    with dmGerencial do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ' + Campo + ' FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODCFO = ' + QuotedStr(CodCFOTra));
      qAux.Open;

      Result := qAux.FieldByName(Campo).AsString;
    end;
  end;

begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  CODTB1FLXAUX_COMPRA := DM.qParTotal.FieldByName('CODTB1FLXGERENCIALCOMPRA').AsString;
  CODTB1FLXAUX_FRETE := DM.qParTotal.FieldByName('CODTB1FLXGERENCIALFRETE').AsString;
  CODTDO_COMPRA := DM.qParTotal.FieldByName('CODTDOGERENCIALCOMPRA').AsString;
  CODTDO_FRETE := DM.qParTotal.FieldByName('CODTDOGERENCIALFRETE').AsString;
  CODTDO_FRETE_PAGAR := DM.qParTotal.FieldByName('CODTDOGERENCIALFRETEPAGAR').AsString;

  CODCXAFRETE_PAGAR := DM.qParTotal.FieldByName('CODCXAFRETEPAGAR').AsString;

  if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 0 then
  begin
    if dmGerencial.qVisaoDetalhe.IsEmpty then
      Abort;

    if Trim(CODTB1FLXAUX_COMPRA) = '' then
    begin
      Application.MessageBox('Plano financeiro de compras não informado em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if Trim(CODTB1FLXAUX_FRETE) = '' then
    begin
      Application.MessageBox('Plano financeiro de frete à receber não informado em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if Trim(CODTDO_COMPRA) = '' then
    begin
      Application.MessageBox('Tipo de documento de compras não informado em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if Trim(CODTDO_FRETE) = '' then
    begin
      Application.MessageBox('Tipo de documento de frete à receber não informado em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if Trim(CODTDO_FRETE_PAGAR) = '' then
    begin
      Application.MessageBox('Tipo de documento de frete à pagar não informado em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;

    with dmGerencial do
    begin
      qVisaoDetalhe.DisableControls;
      qVisaoDetalhe.First;

      CODCPG := '#';

      while not qVisaoDetalhe.Eof do
      begin
        Aux := qVisaoDetalheCODCPG.AsString;

        if Pos(Aux, CODCPG) = 0 then
          CODCPG := CODCPG + Aux + '#';

        qVisaoDetalhe.Next;
      end;

      varIDCRMANALISEFECHAMENTOPAI := valorAutomatico('CRMANALISEGERENCIALPAI', 'C');

      while (CODCPG <> '') do
      begin
        Delete(CODCPG, 1, 1);
        CODCPG_AUX := Copy(CODCPG, 1, Pos('#', CODCPG) - 1);
        Delete(CODCPG, 1, Pos('#', CODCPG) - 1);

        qVisaoDetalhe.Filtered := False;
        qVisaoDetalhe.Filter := 'CODCPG = ' + QuotedStr(CODCPG_AUX);
        qVisaoDetalhe.Filtered := True;

        CODTB1FLX := '#';
        CODTB1FLXAUX := '#';

        while not qVisaoDetalhe.Eof do
        begin
          Aux := RetornaFTB1(qVisaoDetalheIDPRD.AsInteger, qVisaoDetalheCODCOLIGADA.AsInteger, qVisaoDetalheCODFILIAL.AsInteger);

          if Pos(Aux, CODTB1FLX) = 0 then
            CODTB1FLX := CODTB1FLX + Aux + '#';

          qVisaoDetalhe.Next;
        end;

        if (Trim(CODCPG) = '#') then
          CODCPG := '';

        while (CODTB1FLX <> '') do
        begin
          qVisaoDetalhe.First;

          Valor := 0;
          ColigadaAux := 0;
          FilialAux := 0;

          Delete(CODTB1FLX, 1, 1);
          CODTB1FLXAUX := Copy(CODTB1FLX, 1, Pos('#', CODTB1FLX) - 1);
          Delete(CODTB1FLX, 1, Pos('#', CODTB1FLX) - 1);

          if (Trim(CODTB1FLX) = '#') then
            CODTB1FLX := '';

          while not qVisaoDetalhe.Eof do
          begin
            if (CODTB1FLXAUX = RetornaFTB1(qVisaoDetalheIDPRD.AsInteger, qVisaoDetalheCODCOLIGADA.AsInteger, qVisaoDetalheCODFILIAL.AsInteger)) then
            begin
              Valor := Valor + qVisaoDetalheVALORDIFERENCA.Value;
              ColigadaAux := qVisaoDetalheCODCOLIGADA.Value;
              FilialAux := qVisaoDetalheCODFILIAL.Value;
            end;

            qVisaoDetalhe.Next;
          end;

          varIDCRMANALISEFECHAMENTO := valorAutomatico('CRMANALISEGERENCIAL', 'C');

          InsertMov('CRMANALISEFECHAMENTO',
                    'CODCOLIGADA;' +
                    'TIPO;' +
                    'CODFILIAL;' +
                    'IDCRMANALISEFECHAMENTO;' +
                    'IDCRMANALISEFECHAMENTOPAI;' +
                    'CODCXAGERENCIAL;' +
                    'CODCCUSTOGERENCIAL;' +
                    'CODCPG;' +
                    'DATAVENCIMENTO;' +
      //              'NUMERODOCUMENTO;' +
                    'DATAPREVBAIXA;' +
                    'CODTDO;' +
                    'CODTB1FLX;' +
                    'VALORORIGINAL;' +
                    'CODCFO;' +
                    'CODCOLCFO;' +
                    'DATACRIACAO;' +
                    'DATAEMISSAO;' +
                    'USUARIOCRIACAO;' +
                    'PAGREC;' +
                    'OBSERVACAOPRODUTO'
                    ,VarArrayOf([
                     ColigadaAux,
                     '1',
                     FilialAux,
                     IntToStr(varIDCRMANALISEFECHAMENTO),
                     IntToStr(varIDCRMANALISEFECHAMENTOPAI),
                     qVisaoResumoCODCXAGERENCIAL.AsString,
                     qVisaoResumoCODCCUSTOGERENCIAL.AsString,
                     CODCPG_AUX,
                     FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, CODCPG_AUX)),
      //               NULL,
                     FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, CODCPG_AUX)),
                     DM.qParTotal.FieldByName('CODTDOGERENCIAL').AsString,
                     CODTB1FLXAUX,
                     RoundTo(Valor, -2),
                     qVisaoResumoCODCFO.AsString,
                     qVisaoResumoCODCOLCFO.AsString,
                     FormatDateTime('YYYY-MM-DD', Trunc(Now)),
                     FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date),
                     fMain.Usuario,
                     1,
                     qVisaoDetalheOBSERVACAOPRODUTO.AsString
                     ]));

          GerarRelacionamentoMovimentos(varIDCRMANALISEFECHAMENTO, varIDCRMANALISEFECHAMENTOPAI, CODTB1FLXAUX, CODCPG_AUX);

          if Valor <= 0 then
          begin
            qAux.Close;
            qAux.SQL.Clear;
            qAux.SQL.Add('UPDATE CRMANALISEFECHAMENTO SET IDLAN = -1 WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         ' AND IDCRMANALISEFECHAMENTO = ' + IntToStr(varIDCRMANALISEFECHAMENTO));
            qAux.ExecSQL;
          end;
        end;
      end;

      { ANALISE FECHAMENTO FRETE }
      if qVisaoResumoVALORFRETE.AsFloat > 0 then
      begin
        varIDCRMANALISEFECHAMENTO := valorAutomatico('CRMANALISEGERENCIAL', 'C');

        InsertMov('CRMANALISEFECHAMENTO',
                  'CODCOLIGADA;' +
                  'TIPO;' +
                  'CODFILIAL;' +
                  'IDCRMANALISEFECHAMENTO;' +
                  'IDCRMANALISEFECHAMENTOPAI;' +
                  'CODCXAGERENCIAL;' +
                  'CODCCUSTOGERENCIAL;' +
                  'CODCPG;' +
                  'DATAVENCIMENTO;' +
    //              'NUMERODOCUMENTO;' +
                  'DATAPREVBAIXA;' +
                  'CODTDO;' +
                  'CODTB1FLX;' +
                  'VALORORIGINAL;' +
                  'CODCFO;' +
                  'CODCOLCFO;' +
                  'DATACRIACAO;' +
                  'DATAEMISSAO;' +
                  'USUARIOCRIACAO;' +
                  'PAGREC'
                  ,VarArrayOf([
                   ColigadaAux,
                   '2',
                   FilialAux,
                   IntToStr(varIDCRMANALISEFECHAMENTO),
                   IntToStr(varIDCRMANALISEFECHAMENTOPAI),
                   qVisaoResumoCODCXAGERENCIAL.AsString,
                   qVisaoResumoCODCCUSTOGERENCIAL.AsString,
                   qVisaoResumoCODCPG.AsString,
                   FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, qVisaoResumoCODCPG.AsString)),
    //               NULL,
                   FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, qVisaoResumoCODCPG.AsString)),
                   CODTDO_FRETE,
                   CODTB1FLXAUX_FRETE,
                   RoundTo(qVisaoResumoVALORFRETE.AsFloat, -2),
                   qVisaoResumoCODCFO.AsString,
                   qVisaoResumoCODCOLCFO.AsString,
                   FormatDateTime('YYYY-MM-DD', Trunc(Now)),
                   FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date),
                   fMain.Usuario,
                   1
                   ]));

        GerarRelacionamentoMovimentos(varIDCRMANALISEFECHAMENTO, varIDCRMANALISEFECHAMENTOPAI, CODTB1FLXAUX_FRETE, CODCPG_AUX);
      end;

      { ANALISE FECHAMENTO COMPRA }
      if qVisaoResumoVALORPESAGEM_COMPRA.AsFloat > 0 then
      begin
        varIDCRMANALISEFECHAMENTO := valorAutomatico('CRMANALISEGERENCIAL', 'C');

        InsertMov('CRMANALISEFECHAMENTO',
                  'CODCOLIGADA;' +
                  'TIPO;' +
                  'CODFILIAL;' +
                  'IDCRMANALISEFECHAMENTO;' +
                  'IDCRMANALISEFECHAMENTOPAI;' +
                  'CODCXAGERENCIAL;' +
                  'CODCCUSTOGERENCIAL;' +
                  'CODCPG;' +
                  'DATAVENCIMENTO;' +
    //              'NUMERODOCUMENTO;' +
                  'DATAPREVBAIXA;' +
                  'CODTDO;' +
                  'CODTB1FLX;' +
                  'VALORORIGINAL;' +
                  'CODCFO;' +
                  'CODCOLCFO;' +
                  'DATACRIACAO;' +
                  'DATAEMISSAO;' +
                  'USUARIOCRIACAO;' +
                  'PAGREC'
                  ,VarArrayOf([
                   ColigadaAux,
                   '3',
                   FilialAux,
                   IntToStr(varIDCRMANALISEFECHAMENTO),
                   IntToStr(varIDCRMANALISEFECHAMENTOPAI),
                   qVisaoResumoCODCXAGERENCIAL.AsString,
                   RetornaCentroCustoGerencialCompra(qVisaoResumoCODCOLCFO.AsInteger, qVisaoResumoCODCFO.AsString),
                   qVisaoResumoCODCPG.AsString,
                   FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, qVisaoResumoCODCPG.AsString)),
    //               NULL,
                   FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, qVisaoResumoCODCPG.AsString)),
                   CODTDO_COMPRA,
                   CODTB1FLXAUX_COMPRA,
                   RoundTo(qVisaoResumoVALORPESAGEM_COMPRA.AsFloat, -2),
                   qVisaoResumoCODCFO.AsString,
                   qVisaoResumoCODCOLCFO.AsString,
                   FormatDateTime('YYYY-MM-DD', Trunc(Now)),
                   FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date),
                   fMain.Usuario,
                   2
                   ]));

        GerarRelacionamentoMovimentosCompra(varIDCRMANALISEFECHAMENTO, varIDCRMANALISEFECHAMENTOPAI, CODTB1FLXAUX_COMPRA);
      end;

      qVisaoDetalhe.Filtered := False;
      
      fVisaoGerencial.btPesquisarClick(Nil);

      qVisaoDetalhe.First;
      qVisaoDetalhe.EnableControls;

      Application.MessageBox('Geração de Análise finalizada!', 'CRMi', MB_ICONINFORMATION);
      fVisaoGerencialDetalhe.Close;
    end;
  end
  else
  begin
    if dmGerencial.qVisaoDetalheFrete.IsEmpty then
      Abort;

    with dmGerencial do
    begin
      CODCPG_TRANSP := RetornaCampoTransportadora(fMain.Empresa, qVisaoResumoFreteCODCFO_TRA.AsString, 'CODCPG');
      CODCCUSTO_TRANSP := RetornaCampoTransportadora(fMain.Empresa, qVisaoResumoFreteCODCFO_TRA.AsString, 'CODCCUSTO');

      if Trim(CODCPG_TRANSP) = '' then
      begin
        Application.MessageBox('Condição de pagamento não parametrizada no cadastro de transportadora!', 'CRMi', MB_ICONWARNING);
        Abort;
      end
      else if Trim(CODCCUSTO_TRANSP) = '' then
      begin
        Application.MessageBox('Centro de custo não parametrizado no cadastro de transportadora!', 'CRMi', MB_ICONWARNING);
        Abort;
      end
      else if Trim(CODCXAFRETE_PAGAR) = '' then
      begin
        Application.MessageBox('Conta caixa de frete à pagar não informada em parâmetros gerais!', 'CRMi', MB_ICONWARNING);
        Abort;
      end;

      qVisaoDetalheFrete.DisableControls;
      qVisaoDetalheFrete.First;

      while not qVisaoDetalheFrete.Eof do
      begin
        if Trim(qVisaoDetalheFreteCODTB1FLX.AsString) <> '' then
        begin
          varIDCRMANALISEFECHAMENTO := valorAutomatico('CRMANALISEGERENCIAL', 'C');
          varIDCRMANALISEFECHAMENTOPAI := valorAutomatico('CRMANALISEGERENCIALPAI', 'C');

          InsertMov('CRMANALISEFECHAMENTO',
                    'CODCOLIGADA;' +
                    'TIPO;' +
                    'CODFILIAL;' +
                    'IDCRMANALISEFECHAMENTO;' +
                    'IDCRMANALISEFECHAMENTOPAI;' +
                    'CODCXAGERENCIAL;' +
                    'CODCCUSTOGERENCIAL;' +
                    'CODCPG;' +
                    'DATAVENCIMENTO;' +
      //              'NUMERODOCUMENTO;' +
                    'DATAPREVBAIXA;' +
                    'CODTDO;' +
                    'CODTB1FLX;' +
                    'VALORORIGINAL;' +
                    'CODCFO;' +
                    'CODCOLCFO;' +
                    'DATACRIACAO;' +
                    'DATAEMISSAO;' +
                    'USUARIOCRIACAO;' +
                    'PAGREC'
                    ,VarArrayOf([
                     qVisaoDetalheFreteCODCOLIGADA.AsString,
                     '4',
                     qVisaoDetalheFreteCODFILIAL.AsString,
                     IntToStr(varIDCRMANALISEFECHAMENTO),
                     IntToStr(varIDCRMANALISEFECHAMENTOPAI),
                     CODCXAFRETE_PAGAR,
                     CODCCUSTO_TRANSP,
                     CODCPG_TRANSP,
                     FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, CODCPG_TRANSP)),
      //               NULL,
                     FormatDateTime('YYYY-MM-DD', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, CODCPG_TRANSP)),
                     CODTDO_FRETE_PAGAR,
                     qVisaoDetalheFreteCODTB1FLX.AsString,
                     RoundTo(qVisaoDetalheFreteVALOR.AsFloat, -2),
                     qVisaoResumoFreteCODCFO_TRA.AsString,
                     qVisaoResumoFreteCODCOLIGADA.AsString,
                     FormatDateTime('YYYY-MM-DD', Trunc(Now)),
                     FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date),
                     fMain.Usuario,
                     2
                     ]));

          GerarRelacionamentoMovimentosFretePagar(varIDCRMANALISEFECHAMENTO, varIDCRMANALISEFECHAMENTOPAI, qVisaoDetalheFreteCODTB1FLX.AsString);

          if qVisaoDetalheFreteVALOR.AsFloat <= 0 then
          begin
            qAux.Close;
            qAux.SQL.Clear;
            qAux.SQL.Add('UPDATE CRMANALISEFECHAMENTO SET IDLAN = -1 WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         ' AND IDCRMANALISEFECHAMENTO = ' + IntToStr(varIDCRMANALISEFECHAMENTO));
            qAux.ExecSQL;
          end;
        end
        else
         Application.MessageBox('Plano financeiro do item não informado no cadastro de produto!', 'CRMi', MB_ICONWARNING);

        qVisaoDetalheFrete.Next;
      end;

      fVisaoGerencial.btPesquisarClick(Nil);

      qVisaoDetalheFrete.First;
      qVisaoDetalheFrete.EnableControls;

      Application.MessageBox('Geração de Análise finalizada!', 'CRMi', MB_ICONINFORMATION);
      fVisaoGerencialDetalhe.Close;
    end;
  end;
end;

procedure TfVisaoGerencialDetalhe.GerarRelacionamentoMovimentos(IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String; CodCondicaoPagto: String);
begin
  with dmGerencial do
  begin
    { SN }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.CODFILIAL, ' +
                 '        A.CODCOLIGADA, ' +
                 '        A.IDMOV, ' +
                 '        C.IDPESAGEM ' +
                 ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMINDEX F , CRMITMINDEX G, CRMRELACFATURAMENTO H, CRMCLIENTEDEPARAPRODUTO I ' +
                 ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '   AND A.IDMOV = B.IDMOV ' +
                 '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                 '   AND B.IDPRD = D.IDPRD ' +
                 '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                 '   AND A.CODCFO = E.CODCFO ' +
                 '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                 '   AND A.CODCFO = F.CODCFO ' +
                 '   AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                 '   AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                 '   AND F.IDINDEX = G.IDINDEX ' +
                 '   AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND C.CODCOLIGADA = H.CODCOLIGADA ' +
                 '   AND C.CODFILIAL = H.CODFILIAL ' +
                 '   AND C.IDPRD = H.IDPRD ' +
                 '   AND E.CODCOLIGADA = I.CODCOLCFO ' +
                 '   AND E.CODCFO = I.CODCFO ' +
                 '   AND H.CODTB1FL = ' + QuotedStr(CodTb1) +
                 '   AND G.IDPRD = C.IDPRD ' +
                 '   AND C.STATUS <> ''2''  ' +

                 '   AND A.CODCPG = ' + QuotedStr(CodCondicaoPagto) +

                 '   AND E.CODCFO = ' + QuotedStr(dmGerencial.qVisaoResumoCODCFO.AsString) +
                 '   AND A.CODFILIAL = ' + dmGerencial.qVisaoDetalheCODFILIAL.AsString +
                 '   AND C.DATACRIACAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date)) +
                 '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    while not qAux.Eof do
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMMOVIMENTOGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDMOV, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('IDMOV').AsString + ', ' +
                                                                                                                                              IntToStr(IdAnalise) + ', ' +
                                                                                                                                              IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                              QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
//        ShowMessage(e.Message);
      end;

      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMPESAGEMGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDPESAGEM, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('IDPESAGEM').AsString + ', ' +
                                                                                                                                                IntToStr(IdAnalise) + ', ' +
                                                                                                                                                IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                                QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
//        ShowMessage(e.Message);
      end;

      qAux.Next;
    end;

    { CN }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.CODFILIAL, ' +
                 '        A.CODCOLIGADA, ' +
                 '        A.IDMOV ' +
                 ' FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMCLIENTEDEPARAPRODUTO H ' +
                 ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '   AND A.IDMOV = B.IDMOV ' +
                 '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND B.IDPRD = C.IDPRD ' +
                 '   AND A.CODCOLCFO = D.CODCOLIGADA ' +
                 '   AND A.CODCFO = D.CODCFO ' +
                 '   AND A.CODFILIAL IN (1,5) ' +
//                 '   AND A.CODCOLIGADA = E.CODCOLDESTINO ' +
//                 '   AND A.IDMOV = E.IDMOVDESTINO ' +
                 '   AND D.CODCOLIGADA = H.CODCOLCFO ' +
                 '   AND D.CODCFO = H.CODCFO ' +
                 '   AND A.CODTMV IN (''2.2.10'', ''2.2.12'', ''2.2.20'',''2.2.21'', ''2.2.30'') ' +
                 '   AND A.STATUS <> ''C'' ' +
//                 '   AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE CODCOLIGADA = A.CODCOLIGADA AND STATUS = ''A'') ' +
                 '   AND A.CODCFO = ' + QuotedStr(dmGerencial.qVisaoResumoCODCFO.AsString) +
                 '   AND A.CODTB1FLX = ' + QuotedStr(CodTb1) +
                 '   AND A.CODFILIAL = ' + dmGerencial.qVisaoDetalheCODFILIAL.AsString +

                 '   AND A.CODCPG = ' + QuotedStr(CodCondicaoPagto) +

                 '   AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = ''V'') ' +
                 '   AND A.DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date)) +
                 '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    while not qAux.Eof do
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO TMOVGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDMOV, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                      qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                      qAux.FieldByName('IDMOV').AsString + ', ' +
                                                                                                                                      IntToStr(IdAnalise) + ', ' +
                                                                                                                                      IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                      QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
//        ShowMessage(e.Message);
      end;

      qAux.Next;
    end;

    { CALCARIO }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.CODFILIAL, ' +
                 '        A.CODCOLIGADA, ' +
                 '        A.IDMOV, ' +
                 '        C.IDPESAGEM ' +
                 ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMRELACFATURAMENTO F, CRMCLIENTEDEPARAPRODUTO G ' +
                 ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '   AND A.IDMOV = B.IDMOV ' +
                 '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                 '   AND B.IDPRD = D.IDPRD ' +
                 '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                 '   AND A.CODCFO = E.CODCFO ' +
                 '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                 '   AND C.CODCOLIGADA = F.CODCOLIGADA ' +
                 '   AND C.CODFILIAL = F.CODFILIAL ' +
                 '   AND C.IDPRD = F.IDPRD ' +
                 '   AND F.CODTB1FL = ' + QuotedStr(CodTb1) +
                 '   AND C.STATUS <> ''2'' ' +
                 '   AND A.TIPOMOVIMENTO = ''2'' ' +
                 '   AND E.CODCOLIGADA = G.CODCOLCFO ' +
                 '   AND E.CODCFO = G.CODCFO ' +
                 '   AND A.CODCFO = ' + QuotedStr(dmGerencial.qVisaoResumoCODCFO.AsString) +

                 '   AND A.CODCPG = ' + QuotedStr(CodCondicaoPagto) +

                 '   AND A.CODFILIAL = ' + dmGerencial.qVisaoDetalheCODFILIAL.AsString +
                 '   AND C.DATACRIACAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date)) +
                 '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    while not qAux.Eof do
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMMOVIMENTOGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDMOV, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('IDMOV').AsString + ', ' +
                                                                                                                                              IntToStr(IdAnalise) + ', ' +
                                                                                                                                              IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                              QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
//        ShowMessage(e.Message);
      end;

      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMPESAGEMGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDPESAGEM, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('IDPESAGEM').AsString + ', ' +
                                                                                                                                                IntToStr(IdAnalise) + ', ' +
                                                                                                                                                IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                                QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
//        ShowMessage(e.Message);
      end;

      qAux.Next;
    end;
  end;
end;

procedure TfVisaoGerencialDetalhe.GerarRelacionamentoMovimentosCompra(
  IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String);
begin
  with dmGerencial do
  begin
    { COMPRA }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.CODFILIAL, ' +
                 '        A.CODCOLIGADA, ' +
                 '        A.IDMOV, ' +
                 '        C.IDPESAGEM ' +
                 ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, ' +
                 '      TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                 ' WHERE    A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '      AND A.IDMOV = B.IDMOV ' +
                 '      AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '      AND B.IDPESAGEM = C.IDPESAGEM ' +
                 '      AND B.IDPRD = D.IDPRD ' +
                 '      AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                 '      AND A.CODCFO = E.CODCFO ' +
                 '      AND A.CODCOLCFO = E.CODCOLIGADA ' +
                 '      AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '      AND E.CODCOLIGADA = F.CODCOLCFO ' +
                 '      AND E.CODCFO = F.CODCFO ' +
                 '      AND A.TIPOMOVIMENTO = ''3'' ' +
                 '      AND CAST(C.DATACRIACAO AS DATE) BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date)) +
                 '      AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                 '      AND C.STATUS <> ''2'' ' +
                 '      AND A.CODFILIAL = ' + dmGerencial.qVisaoDetalheCODFILIAL.AsString);
    qAux.Open;

    while not qAux.Eof do
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMMOVIMENTOGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDMOV, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('IDMOV').AsString + ', ' +
                                                                                                                                              IntToStr(IdAnalise) + ', ' +
                                                                                                                                              IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                              QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
        ShowMessage(e.Message);
      end;

      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMPESAGEMGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDPESAGEM, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('IDPESAGEM').AsString + ', ' +
                                                                                                                                                IntToStr(IdAnalise) + ', ' +
                                                                                                                                                IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                                QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except on e:exception do
        ShowMessage(e.Message);
      end;

      qAux.Next;
    end;
  end;
end;

procedure TfVisaoGerencialDetalhe.FormCreate(Sender: TObject);
begin
  if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 0 then
  begin
    dbgCliente.Align := alClient;
    dbgCliente.Visible := True;
    dbgFrete.Visible := False;
  end
  else
  begin
    dbgFrete.Align := alClient;
    dbgFrete.Visible := True;
    dbgCliente.Visible := False;
  end;
end;

procedure TfVisaoGerencialDetalhe.GerarRelacionamentoMovimentosFretePagar(
  IdAnalise: Integer; IdAnalisePai: Integer; CodTb1: String);
begin
  with dmGerencial do
  begin
    { SN }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('  SELECT A.CODCOLIGADA, ' +
                 '         A.CODFILIAL, ' +
                 '         A.IDMOV, ' +
                 '         C.IDPESAGEM ' +
                 '      FROM CRMMOVIMENTO A, ' +
                 '           CRMITMMOVIMENTO B, ' +
                 '           CRMPESAGEM C, ' +
                 '           TPRD D, ' +
                 '           CRMVEICULO E, ' +
                 '           FCFO F, ' +
                 '           CRMVEICULOTRANSPORTADORA G, ' +
                 '           CRMTRANSPORTADORA H, ' +
                 '           CRMPARAMETROS I ' +
                 '     WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '       AND A.IDMOV = B.IDMOV ' +
                 '       AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '       AND B.IDPESAGEM = C.IDPESAGEM ' +
                 '       AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                 '       AND B.IDPRD = D.IDPRD ' +
                 '       AND C.CODCOLIGADA = E.CODCOLIGADA ' +
                 '       AND C.IDVEICULO = E.IDVEICULO ' +
                 '       AND A.CODCOLCFO = F.CODCOLIGADA ' +
                 '       AND A.CODCFO = F.CODCFO ' +
                 '       AND E.CODCOLIGADA = G.CODCOLIGADA ' +
                 '       AND E.IDVEICULO = G.IDVEICULO ' +
                 '       AND G.CODCOLIGADA = H.CODCOLIGADA ' +
                 '       AND G.CODTRANSPORTADORA = H.CODTRANSPORTADORA ' +
                 '       AND A.CODCOLIGADA = I.CODCOLIGADA ' +
                 '       AND A.CODFILIAL = C.CODFILIAL ' +
                 '       AND A.TIPOMOVIMENTO <> ''3'' ' +
                 '       AND A.VALORFRETE2 > 0 ' +
                 '       AND C.STATUS <> 2 ' +
                 '       AND C.CODFILIAL IN (1,5) ' +
                 '       AND H.CONTROLAFRETE = ''S'' ' +
                 '       AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
           //      '       AND A.CODFILIAL = ' + dmGerencial.qVisaoDetalheFreteCODFILIAL.AsString +
                 '       AND C.DATACRIACAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', fVisaoGerencial.dtFim.Date)) +
                 '       AND ISNULL(H.CONTROLAFRETE, ''S'') = ''S'' ' +
                 '       AND H.CODCFO = ' + QuotedStr(qVisaoResumoFreteCODCFO_TRA.AsString));
    qAux.Open;

    while not qAux.Eof do
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMMOVIMENTOGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDMOV, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                              qAux.FieldByName('IDMOV').AsString + ', ' +
                                                                                                                                              IntToStr(IdAnalise) + ', ' +
                                                                                                                                              IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                              QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except
      end;

      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMPESAGEMGERENCIALGERADO(CODCOLIGADA, CODFILIAL, IDPESAGEM, IDCRMANALISEFECHAMENTO, IDCRMANALISEFECHAMENTOPAI, CODTB1FLX) VALUES (' + qAux.FieldByName('CODCOLIGADA').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('CODFILIAL').AsString + ', ' +
                                                                                                                                                qAux.FieldByName('IDPESAGEM').AsString + ', ' +
                                                                                                                                                IntToStr(IdAnalise) + ', ' +
                                                                                                                                                IntToStr(IdAnalisePai) + ', ' +
                                                                                                                                                QuotedStr(CodTb1) +
                      ')');
        qAux2.ExecSQL;
      except
      end;

      qAux.Next;
    end;
  end;
end;

function TfVisaoGerencialDetalhe.RetornaCentroCustoGerencialCompra(
  Coligada: Integer; CodCFO: String): String;
begin
  with dmGerencial do
  begin
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT CODCCUSTOGERENCIALCOMPRA FROM CRMINDEX WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODCFO = ' + QuotedStr(CodCFO) + ' AND ISNULL(CODCCUSTOGERENCIALCOMPRA, '''') <> '''' ');
      qAux.Open;

      Result := qAux.FieldByName('CODCCUSTOGERENCIALCOMPRA').AsString;
    except
      Result := '';
    end;
  end;
end;

end.

