import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_change_over/modules/auth/cubit/mqtt_cubit.dart';
import 'package:quick_change_over/modules/auth/cubit/login_cubit.dart';
import 'package:quick_change_over/modules/root/cubit/init_cubit.dart';
import 'package:quick_change_over/modules/root/cubit/payment_backdoor_cubit.dart';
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
                  create: (context) => MqttCubit(),
                ),
                BlocProvider(
                  create: (context) => LoginCubit(),
                ),
                BlocProvider(
                  create: (context) => PaymentBackdoorCubit(),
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
    final cubit = context.read<PaymentBackdoorCubit>();
    final fCubit = context.read<MqttCubit>();
    final lCubit = context.read<LoginCubit>();

    useEffect(() {
      cubit.setPaymentBackdoor();
      return;
    }, [lCubit, cubit, fCubit]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: MultiBlocListener(
        listeners: [
          BlocListener<MqttCubit, MqttState>(
            listener: (context, state) {
              if (state.mqttStatus.isSuccess) {
                print('Success mqtt setup');
              }
              if (state.mqttStatus.isFailed) {
                print('Failed mqtt setup');
              }
            },
          ),
          BlocListener<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state.loginStatus.isSuccess) {
                if (state.user != null) {
                  fCubit.setMqtt(
                      uuid: state.user!.uuid,
                      role: state.user!.roleId.toString());
                }
                GoRouter.of(context).goNamed('home');
              }
              if (state.loginStatus.isFailed) {
                GoRouter.of(context).goNamed('login');
              }
            },
          ),
        ],
        child: BlocBuilder<PaymentBackdoorCubit, PaymentBackdoorState>(
          builder: (context, state) {
            if (state.status.isFailed) {
              return const OnErrorWidget();
            }
            if (state.status.isSuccess) {
              lCubit.checkLogin();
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
