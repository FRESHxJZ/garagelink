// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
import 'dart:async';
import 'package:flutter/services.dart' as keys;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future openGarageMessages(BuildContext context, String? listingId) async {
  if (FirebaseAuth.instance.currentUser == null) {
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign in to view messages.')));
    return;
  }
  await Navigator.of(context, rootNavigator: true).push(MaterialPageRoute<void>(
      builder: (_) => _GarageMessenger(listing: listingId)));
}

class _GarageMessenger extends StatefulWidget {
  final String? listing;
  final String? thread;
  const _GarageMessenger({this.listing, this.thread});
  @override
  State<_GarageMessenger> createState() => _GarageMessengerState();
}

class _GarageMessengerState extends State<_GarageMessenger> {
  final input = TextEditingController();
  final scroll = ScrollController();
  final api = FirebaseFunctions.instanceFor(region: 'us-central1');
  final uid = FirebaseAuth.instance.currentUser?.uid;
  Timer? timer;
  StreamSubscription<User?>? auth;
  bool loading = true, sending = false, reading = false, again = false;
  String? id;
  String problem = '', name = '', part = '', version = '';
  List<Map<String, dynamic>> rows = [];
  bool get inbox =>
      (widget.listing ?? '').trim().isEmpty && widget.thread == null;
  @override
  void initState() {
    super.initState();
    id = widget.thread;
    auth = FirebaseAuth.instance.authStateChanges().listen((u) {
      if (mounted && u?.uid != uid) {
        timer?.cancel();
        setState(() {
          rows = [];
          id = null;
          problem = 'Sign in again to view messages.';
          loading = false;
        });
      }
    });
    refresh();
    timer = Timer.periodic(Duration(seconds: inbox ? 15 : 5), (_) {
      if (mounted &&
          !loading &&
          !sending &&
          (inbox || id != null) &&
          ModalRoute.of(context)?.isCurrent == true &&
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed)
        refresh();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    auth?.cancel();
    scroll.dispose();
    input.dispose();
    super.dispose();
  }

  String message(Object e) {
    if (e is FirebaseFunctionsException) {
      if (e.code == 'unauthenticated') return 'Sign in to continue.';
      if ([
        'failed-precondition',
        'permission-denied',
        'not-found',
        'invalid-argument'
      ].contains(e.code))
        return e.message ?? 'This conversation is unavailable.';
    }
    return 'Could not connect. Please try again.';
  }

  Future<void> refresh() async {
    if (reading) {
      again = true;
      return;
    }
    if (!mounted || uid != FirebaseAuth.instance.currentUser?.uid) return;
    reading = true;
    try {
      if (!inbox && id == null) {
        final listing = widget.listing?.trim() ?? '';
        if (listing.isEmpty) throw StateError('Missing listing');
        final result = await api
            .httpsCallable('getOrCreateListingConversation')
            .call({'listingId': listing});
        final dynamic data = result.data;
        id = (data is String ? data : data['conversationId']) as String;
      }
      if (!mounted || uid != FirebaseAuth.instance.currentUser?.uid) return;
      final response = await api
          .httpsCallable('readGarageMessages')
          .call({if (!inbox) 'conversationId': id, 'version': version});
      if (!mounted || uid != FirebaseAuth.instance.currentUser?.uid) return;
      final data = Map<String, dynamic>.from(response.data as Map);
      if (data['unchanged'] != true) {
        rows = (data['rows'] as List)
            .map((v) => Map<String, dynamic>.from(v as Map))
            .toList();
        name = data['name'] ?? '';
        part = data['part'] ?? '';
        version = data['version'] ?? '';
      }
      if (problem.isNotEmpty || loading || data['unchanged'] != true)
        setState(() {
          problem = '';
          loading = false;
        });
    } catch (e) {
      if (mounted)
        setState(() {
          loading = false;
          problem = message(e);
        });
    } finally {
      reading = false;
      if (again && mounted) {
        again = false;
        refresh();
      }
    }
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty ||
        sending ||
        id == null ||
        uid != FirebaseAuth.instance.currentUser?.uid) return;
    setState(() {
      sending = true;
    });
    try {
      await api
          .httpsCallable('sendListingMessage')
          .call({'conversationId': id, 'messageText': text});
      if (!mounted) return;
      input.clear();
      version = '';
      await refresh();
      if (mounted && scroll.hasClients) scroll.jumpTo(0);
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Message not confirmed. ' + message(e))));
    } finally {
      if (mounted)
        setState(() {
          sending = false;
        });
    }
  }

  String stamp(dynamic n) {
    if (n is! num || n <= 0) return '';
    final d = DateTime.fromMillisecondsSinceEpoch(n.toInt());
    final fmt = MaterialLocalizations.of(context);
    return (DateUtils.isSameDay(d, DateTime.now())
            ? ''
            : fmt.formatShortDate(d) + ' ') +
        fmt.formatTimeOfDay(TimeOfDay.fromDateTime(d));
  }

  Widget line(Map<String, dynamic> r) {
    if (inbox) {
      final person = r['name'] as String;
      return ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          leading: CircleAvatar(
              backgroundColor: const Color(0xffe5efff),
              child: Text(person.isEmpty
                  ? '?'
                  : person.characters.first.toUpperCase())),
          title:
              Text(person, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(
              [r['part'], r['text'] == '' ? 'Start a conversation' : r['text']]
                  .join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          trailing: Text(stamp(r['time']),
              style: Theme.of(context).textTheme.bodySmall),
          onTap: () async {
            await Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => _GarageMessenger(thread: r['id'] as String)));
            if (mounted) refresh();
          });
    }
    final mine = r['mine'] == true;
    return Align(
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
            constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context)
                        .width
                        .clamp(260, 760)
                        .toDouble() *
                    .76),
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 14),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
                color: mine ? const Color(0xff1357c2) : const Color(0xffedf1f7),
                borderRadius: BorderRadius.circular(17)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SelectableText(r['text'] as String,
                  style: TextStyle(
                      fontSize: 16,
                      color: mine ? Colors.white : Colors.black87)),
              const SizedBox(height: 4),
              Text(stamp(r['time']),
                  style: TextStyle(
                      fontSize: 11,
                      color: mine ? Colors.white70 : Colors.black54))
            ])));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text(
                inbox
                    ? 'Messages'
                    : name.isEmpty
                        ? 'Conversation'
                        : name,
                overflow: TextOverflow.ellipsis),
            actions: [
              IconButton(
                  tooltip: 'Refresh',
                  onPressed: refresh,
                  icon: const Icon(Icons.refresh))
            ]),
        body: SafeArea(
            child: Center(
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: Column(children: [
                      if (!inbox && part.isNotEmpty)
                        ListTile(
                            leading: const Icon(Icons.directions_car_outlined),
                            title: Text(part,
                                maxLines: 2, overflow: TextOverflow.ellipsis)),
                      if (problem.isNotEmpty)
                        ListTile(
                            title: Text(problem),
                            trailing: TextButton(
                                onPressed: refresh,
                                child: const Text('Retry'))),
                      Expanded(
                          child: loading
                              ? const Center(child: CircularProgressIndicator())
                              : rows.isEmpty
                                  ? Center(
                                      child: Text(
                                          problem.isNotEmpty
                                              ? ''
                                              : inbox
                                                  ? 'No conversations yet. Tap a listing to contact its seller.'
                                                  : 'Send a message to start the conversation.',
                                          textAlign: TextAlign.center))
                                  : ListView.builder(
                                      controller: scroll,
                                      reverse: !inbox,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      itemCount: rows.length,
                                      itemBuilder: (_, i) => line(rows[i]))),
                      if (!inbox && id != null && name.isNotEmpty)
                        Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                      child: Focus(
                                          canRequestFocus: false,
                                          onKeyEvent: (_, event) {
                                            if (event.logicalKey !=
                                                    keys.LogicalKeyboardKey
                                                        .enter &&
                                                event.logicalKey !=
                                                    keys.LogicalKeyboardKey
                                                        .numpadEnter) {
                                              return KeyEventResult.ignored;
                                            }
                                            final value = input.value;
                                            if (!value.composing.isCollapsed)
                                              return KeyEventResult.ignored;
                                            if (event is keys.KeyDownEvent &&
                                                !sending) {
                                              if (keys.HardwareKeyboard.instance
                                                  .isShiftPressed) {
                                                final selection =
                                                    value.selection;
                                                if (selection.isValid) {
                                                  final next = value.replaced(
                                                      selection, '\n');
                                                  if (next.text.characters
                                                          .length <=
                                                      2000) {
                                                    input.value = next.copyWith(
                                                        selection: TextSelection
                                                            .collapsed(
                                                                offset: selection
                                                                        .start +
                                                                    1));
                                                  }
                                                }
                                              } else {
                                                send();
                                              }
                                            }
                                            return KeyEventResult.handled;
                                          },
                                          child: TextField(
                                              textInputAction:
                                                  TextInputAction.send,
                                              onEditingComplete: () {},
                                              onSubmitted: (_) => send(),
                                              controller: input,
                                              readOnly: sending,
                                              minLines: 1,
                                              maxLines: 4,
                                              maxLength: 2000,
                                              textCapitalization:
                                                  TextCapitalization.sentences,
                                              decoration: const InputDecoration(
                                                  hintText: 'Type a message…',
                                                  border: OutlineInputBorder(),
                                                  counterText: '')))),
                                  const SizedBox(width: 8),
                                  IconButton.filled(
                                      tooltip: 'Send',
                                      onPressed: sending ? null : send,
                                      icon: sending
                                          ? const SizedBox.square(
                                              dimension: 18,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2))
                                          : const Icon(Icons.send_rounded))
                                ]))
                    ])))));
  }
}
