// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get internalServerError =>
      'Algo deu errado do nosso lado. Tente novamente mais tarde ou entre em contato com o suporte se o problema persistir.';

  @override
  String get badRequestError =>
      'A requisição está malformada ou contém dados inválidos. Verifique os dados enviados e tente novamente.';

  @override
  String get notFoundError =>
      'O recurso solicitado não pôde ser encontrado. Ele pode ter sido excluído ou nunca existiu.';

  @override
  String get noConnectionError =>
      'Sem conexão com a internet. Verifique sua conexão e tente novamente.';

  @override
  String get invalidCredentialsError =>
      'O e-mail ou senha informados estão incorretos. Verifique e tente novamente.';

  @override
  String get nameIsTooShortError =>
      'O nome informado é muito curto. Use pelo menos o número mínimo de caracteres exigido.';

  @override
  String get nameIsTooLongError =>
      'O nome informado excede o comprimento máximo permitido. Encurte-o e tente novamente.';

  @override
  String get biographyIsTooLongError =>
      'A biografia informada excede o comprimento máximo permitido. Encurte-a e tente novamente.';

  @override
  String get invalidEmailError =>
      'O endereço de e-mail informado não é válido. Insira um e-mail com formato correto (ex: usuario@exemplo.com).';

  @override
  String get weakPasswordError =>
      'Sua senha deve ter de 8 a 32 caracteres, com pelo menos um número e um símbolo (qualquer caractere que não seja letra, número ou espaço, ex.: ! ou _), e não pode começar nem terminar com espaço.';

  @override
  String get userAlreadyExistsError =>
      'Já existe uma conta com este e-mail. Tente fazer login ou use um e-mail diferente para se cadastrar.';

  @override
  String get accountCreatedLoginRequiredError =>
      'Sua conta foi criada. Faça login para continuar.';

  @override
  String get outOfStockError =>
      'Este produto está indisponível no momento. Verifique novamente mais tarde ou escolha um produto diferente.';

  @override
  String get unauthorizedError =>
      'Você não tem permissão para realizar esta ação. Faça login com a conta correta.';

  @override
  String get loginTitle => 'Cada passo conta.';

  @override
  String get stepRedeem => 'Troque';

  @override
  String get stepCollect => 'Acumule';

  @override
  String get stepMove => 'Mova-se';

  @override
  String get registerAction => 'Criar conta';

  @override
  String get loginRewardsHint =>
      'Cada km ao ar livre vira folhas para trocar por prêmios.';

  @override
  String get registerTitle => 'Comece sua trilha.';

  @override
  String get emailHint => 'voce@email.com';

  @override
  String get loginPasswordHint => 'Sua senha';

  @override
  String get nameHint => 'Como podemos te chamar?';

  @override
  String get registerPasswordHint => 'Crie uma senha';

  @override
  String get loginSubtitle =>
      'Entre para seguir registrando suas atividades ao ar livre.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Senha';

  @override
  String get name => 'Nome';

  @override
  String get loginAction => 'Entrar';

  @override
  String get noAccountQuestion => 'Não tem uma conta?';

  @override
  String get hasAccountQuestion => 'Já tem uma conta?';

  @override
  String get signUp => 'Cadastre-se';

  @override
  String get signIn => 'Entrar';

  @override
  String get defaultErrorMessage => 'Ocorreu um erro.';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get registerSubtitle =>
      'Mova-se ao ar livre e transforme cada atividade em prêmios.';

  @override
  String get navHome => 'Início';

  @override
  String get navActivities => 'Atividades';

  @override
  String get navStore => 'Loja';

  @override
  String get navProfile => 'Perfil';
}
