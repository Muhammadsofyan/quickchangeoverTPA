import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_change_over/modules/auth/cubit/fcm_cubit.dart';
import 'package:quick_change_over/modules/auth/cubit/login_cubit.dart';
import 'package:quick_change_over/modules/auth/cubit/remote_config_cubit.dart';
import 'package:quick_change_over/modules/root/cubit/init_cubit.dart';
import 'package:quick_change_over/widgets/on_error_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InitCubit(),
      child: const _SplashBody(),
    );
  }
}

class _SplashBody extends HookWidget {
  const _SplashBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InitCubit>();

    useEffect(() {
      cubit.init();
      return;
    }, [cubit]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<InitCubit, InitState>(
        builder: (context, state) {
          if (state.status.isSuccess) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => FcmCubit(),
                ),
                BlocProvider(
                  create: (context) => LoginCubit(),
                ),
                BlocProvider(
                  create: (context) => RemoteConfigCubit(),
                ),
              ],
              child: const _Splash2Body(),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}

class _Splash2Body extends HookWidget {
  const _Splash2Body({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fCubit = context.read<FcmCubit>();
    final lCubit = context.read<LoginCubit>();
    final rCubit = context.read<RemoteConfigCubit>();

    useEffect(() {
      rCubit.setRemoteConfig();
      return;
    }, [lCubit]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: MultiBlocListener(
        listeners: [
          BlocListener<RemoteConfigCubit, RemoteConfigState>(
            listener: (context, state) {
              if (state.pStatus.isSuccess) {
                lCubit.checkLogin();
              }
              if (state.pStatus.isError) {
                lCubit.checkLogin();
              }
            },
          ),
          BlocListener<FcmCubit, FcmState>(
            listener: (context, state) {
              if (state.fcmStatus.isSuccess) {
                print('success fcm set');
              }
              if (state.fcmStatus.isFailed) {
                print('Failed fcm set');
              }
            },
          ),
          BlocListener<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state.loginStatus.isSuccess) {
                if (state.user != null) {
                  fCubit.setFcm(state.user!.uuid);
                }
                GoRouter.of(context).goNamed('home');
              }
              if (state.loginStatus.isFailed) {
                GoRouter.of(context).goNamed('login');
              }
            },
          ),
        ],
        child: BlocBuilder<RemoteConfigCubit, RemoteConfigState>(
          builder: (context, state) {
            if (state.pStatus.isFailed) {
              return const OnErrorWidget();
            }
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }
}
