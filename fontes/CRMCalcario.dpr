program CRMCalcario;

uses
  Forms,
  uMain in 'uMain.pas' {fMain},
  uDM in 'uDM.pas' {DM: TDataModule},
  uSelecaoEmpresa in 'uSelecaoEmpresa.pas' {fSelecaoEmpresa},
  uSeleciona in 'uSeleciona.pas' {fSeleciona},
  uConfiguraColuna in 'uConfiguraColuna.pas' {fConfiguraColuna},
  uCadastroAcesso in 'uCadastroAcesso.pas' {fCadastroAcesso},
  uCadastroUsuario in 'uCadastroUsuario.pas' {fCadastroUsuario},
  uCadastroPerfil in 'uCadastroPerfil.pas' {fCadastroPerfil},
  uVisializarFiltro in 'uVisializarFiltro.pas' {fVizualizaFiltro},
  uFuncCustom in 'uFuncCustom.pas',
  uParametrosRelatorio in 'uParametrosRelatorio.pas' {fParametrosRelatorio},
  myQueryWizard in 'myQueryWizard.pas' {myQueryWizardDialog},
  myRapFuncs in 'myRapFuncs.pas',
  uVisaoAcesso in 'uVisaoAcesso.pas' {fVisaoAcessos},
  uVisaoPerfil in 'uVisaoPerfil.pas' {fVisaoPerfil},
  uVisaoUsuario in 'uVisaoUsuario.pas' {fVisaoUsuarios},
  uAlterarSenha in 'uAlterarSenha.pas' {fAlteraSenha},
  uParametrosGerais in 'uParametrosGerais.pas' {fParametrosGerais},
  uSelecionaFiltro in 'uSelecionaFiltro.pas' {fSelecionaFiltro},
  uCadastroFiltro in 'uCadastroFiltro.pas' {fCadastroFiltro},
  uSelecionaRelatorios in 'uSelecionaRelatorios.pas' {fSelecionaRelatorios},
  udmMotorista in 'udmMotorista.pas' {dmMotorista: TDataModule},
  uVisaoMotorista in 'uVisaoMotorista.pas' {fVisaoMotorista},                                
  uCadastroMotorista in 'uCadastroMotorista.pas' {fCadastroMotorista},
  uVisaoIndice in 'uVisaoIndice.pas' {fVisaoIndice},
  uCadastroIndice in 'uCadastroIndice.pas' {fCadastroIndice},
  udmIndice in 'udmIndice.pas' {dmIndice: TDataModule},
  udmTransportadora in 'udmTransportadora.pas' {dmTransportadora: TDataModule},
  uVisaoTransportadora in 'uVisaoTransportadora.pas' {fVisaoTransporte},
  uCadastroTransportadora in 'uCadastroTransportadora.pas' {fCadastroTransportadora},
  udmVeiculo in 'udmVeiculo.pas' {dmVeiculo: TDataModule},
  uVisaoVeiculo in 'uVisaoVeiculo.pas' {fVisaoVeiculo},
  uCadastroVeiculo in 'uCadastroVeiculo.pas' {fCadastroVeiculo},
  udmTabelaPreco in 'udmTabelaPreco.pas' {dmTabelaPreco: TDataModule},
  uVisaoTabelaPreco in 'uVisaoTabelaPreco.pas' {fVisaoTabelaPreco},
  uCadastroTabelaPreco in 'uCadastroTabelaPreco.pas' {fCadastroTabelaPreco},
  udmDePara in 'udmDePara.pas' {dmDePara: TDataModule},
  uVisaoDePara in 'uVisaoDePara.pas' {fVisaoDePara},
  uCadastroDePara in 'uCadastroDePara.pas' {fCadastroDePara},
  uCadastroItensMovimento in 'uCadastroItensMovimento.pas' {fCadastroItensMovimento},
  uCadastroMovimento in 'uCadastroMovimento.pas' {fCadastroMovimento},
  uCadastroControleBalanca in 'uCadastroControleBalanca.pas' {fCadastroControleBalanca},
  uVisaoMovimento in 'uVisaoMovimento.pas' {fVisaoMovimento},
  uVisaoControleBalanca in 'uVisaoControleBalanca.pas' {fVisaoControleBalanca},
  untResumoVendas in 'untResumoVendas.pas' {fResumoVendas},
  uDMResumoVendas in 'uDMResumoVendas.pas' {dmResumoVendas: TDataModule},
  uCadastroFCFO in 'uCadastroFCFO.pas' {fCadastroFCFO},
  uVisaoFCFO in 'uVisaoFCFO.pas' {fVisaoFCFO},
  uVisaoDeParaCliente in 'uVisaoDeParaCliente.pas' {fVisaoDeParaCliente},
  udmClientedePara in 'udmClientedePara.pas' {dmClientedePara: TDataModule},
  uCadastroDeParaCliente in 'uCadastroDeParaCliente.pas' {fCadastroDeParaCliente},
  untTelasGerais in 'untTelasGerais.pas' {fTelasGerais},
  uVisaoTipoVeiculo in 'uVisaoTipoVeiculo.pas' {fVisaoTipoVeiculo},
  uDMTipoVeiculo in 'uDMTipoVeiculo.pas' {DataModule1: TDataModule},
  uCadastroTipoVeiculo in 'uCadastroTipoVeiculo.pas' {fCadastroTipoVeiculo},
  untprtPesagem in 'untprtPesagem.pas' {frmImpressao},
  utnTelas in 'utnTelas.pas' {frmTelas},
  udmEmbracal in 'udmEmbracal.pas' {dmEmbracal: TDataModule},
  udmMotivo in 'udmMotivo.pas' {dmMotivo: TDataModule},
  uVisaoMotivo in 'uVisaoMotivo.pas' {fVisaoMotivo},
  uCadastroMotivo in 'uCadastroMotivo.pas' {fCadastroMotivo},
  udmAmarraCFOP in 'udmAmarraCFOP.pas' {dmAmarraCFOP: TDataModule},
  untVisaoAmarracao in 'untVisaoAmarracao.pas' {frmVisaoAmarracao},
  untCadastroAmarracao in 'untCadastroAmarracao.pas' {frmCadatroAmarracao},
  untVisaoRelFat in 'untVisaoRelFat.pas' {frmVisaoRelFat},
  udmRelFat in 'udmRelFat.pas' {dmRelFat: TDataModule},
  untCadastroFatura in 'untCadastroFatura.pas' {frmCadastroFatura},
  udmFormaPgto in 'udmFormaPgto.pas' {dmFormaPgto: TDataModule},
  uVisaoFormaPgto in 'uVisaoFormaPgto.pas' {fVisaoFormaPgto},
  uCadastroFormaPgto in 'uCadastroFormaPgto.pas' {fCadastroFormaPgto},
  untVisaoGerencial in 'untVisaoGerencial.pas' {fVisaoGerencial},
  untVisaoGerencialDetalhe in 'untVisaoGerencialDetalhe.pas' {fVisaoGerencialDetalhe},
  udmGerencial in 'udmGerencial.pas' {dmGerencial: TDataModule},
  uVisaoLiberacaoGerencial in 'uVisaoLiberacaoGerencial.pas' {fLiberacaoGerencial},
  uCadastroLiberacaoGerencial in 'uCadastroLiberacaoGerencial.pas' {fCadastroLiberacaoGerencial},
  uGeracaoLotes in 'uGeracaoLotes.pas' {frmGeracaoLotes},
  udmIntegracao in 'udmIntegracao.pas' {dmIntegracao: TDataModule},
  udmIntegracaoCRM in 'udmIntegracaoCRM.pas' {dmIntegracaoCRM: TDataModule},
  udmFilialDePara in 'udmFilialDePara.pas' {dmFilialDePara: TDataModule},
  uVisaoFilialDePara in 'uVisaoFilialDePara.pas' {fVisaoFilialDePara},
  uCadastroFilialDePara in 'uCadastroFilialDePara.pas' {fCadastroFilialDePara};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'CRMi';
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TdmMotorista, dmMotorista);
  Application.CreateForm(TdmIndice, dmIndice);
  Application.CreateForm(TdmTransportadora, dmTransportadora);
  Application.CreateForm(TdmVeiculo, dmVeiculo);
  Application.CreateForm(TdmTabelaPreco, dmTabelaPreco);
  Application.CreateForm(TdmDePara, dmDePara);
  Application.CreateForm(TdmResumoVendas, dmResumoVendas);
  Application.CreateForm(TdmClientedePara, dmClientedePara);
  Application.CreateForm(TdmTipoVeiculo, dmTipoVeiculo);
  Application.CreateForm(TfrmImpressao, frmImpressao);
  Application.CreateForm(TdmEmbracal, dmEmbracal);
  Application.CreateForm(TdmMotivo, dmMotivo);
  Application.CreateForm(TdmAmarraCFOP, dmAmarraCFOP);
  Application.CreateForm(TdmRelFat, dmRelFat);
  Application.CreateForm(TdmIntegracao, dmIntegracao);
  Application.CreateForm(TdmIntegracaoCRM, dmIntegracaoCRM);
  Application.CreateForm(TdmFilialDePara, dmFilialDePara);
  DM.CRM.Connected := FALSE;
  DM.CRMGerencial.Connected := FALSE;
  Application.Run;
end.

