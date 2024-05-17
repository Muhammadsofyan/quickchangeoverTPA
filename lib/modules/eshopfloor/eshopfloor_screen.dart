import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quick_change_over/modules/settings/cubit/user_cubit.dart';
import 'package:quick_change_over/utils/custom_toast.dart';
import 'package:quick_change_over/widgets/logout_widget.dart';

// Global variables to persist WebViewController and URL
WebViewController? _globalWebViewController;
String? _globalInstanceUrl;

class eShopFloorScreen extends StatelessWidget {
  const eShopFloorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UserCubit(),
        ),
      ],
      child: const _eShopFloorScreen(),
    );
  }
}

class _eShopFloorScreen extends StatefulWidget {
  const _eShopFloorScreen({Key? key}) : super(key: key);

  @override
  _eShopFloorScreenState createState() => _eShopFloorScreenState();
}

class _eShopFloorScreenState extends State<_eShopFloorScreen> with AutomaticKeepAliveClientMixin {
  bool _isWebViewLoaded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    if (_globalWebViewController == null || _globalInstanceUrl == null) {
      _authenticateUser();
    } else {
      _isWebViewLoaded = true;
    }
  }

  Future<void> _authenticateUser() async {
    try {
      final cubit = context.read<UserCubit>();
      await cubit.checkUser();

      final state = cubit.state;
      if (state.userStatus == UserStatus.success) {
        final email = state.user?.email;

        final response = await http.post(
          // Uri.parse('http://techpack-iot.duckdns.org:1880/api/Login'),
          Uri.parse('http://10.192.9.11:1880/api/Login'),
          body: jsonEncode({'username': email}),
          headers: {'Content-Type': 'application/json'},
        );

        if (response.statusCode == 200) {
          final responseData = jsonDecode(response.body);
          final instanceUrl = responseData['instance'];

          if (instanceUrl != null) {
            setState(() {
              _globalInstanceUrl = instanceUrl;
            });
            if (_globalWebViewController != null) {
              _globalWebViewController!.loadUrl(instanceUrl);
            }
            _isWebViewLoaded = true;
          } else {
            CustomToast.showToastError('All instance occupied');
          }
        } else {
          final responseData = jsonDecode(response.body);
          CustomToast.showToastError(responseData);
        }
      }
    } catch (error) {
      print(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Ensure the state is retained
    return Scaffold(
      body: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 20.0),
            child: WebView(
              initialUrl: _globalInstanceUrl ?? 'about:blank',
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (WebViewController webViewController) {
                if (_globalWebViewController == null) {
                  _globalWebViewController = webViewController;
                  if (_globalInstanceUrl != null) {
                    webViewController.loadUrl(_globalInstanceUrl!);
                  }
                } else {
                  // Reuse the existing WebViewController
                  _globalWebViewController = webViewController;
                  if (_globalInstanceUrl != null && !_isWebViewLoaded) {
                    webViewController.loadUrl(_globalInstanceUrl!);
                  }
                }
              },
            ),
          ),
          Positioned(
            top: 20.0,
            right: 16.0,
            child: FloatingActionButton(
              onPressed: () {
                _authenticateUser();
              },
              child: const Icon(Icons.refresh),
            ),
          ),
        ],
      ),
    );
  }
}
