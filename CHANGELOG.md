## [0.63.0]
- Added typed artifact references, artifact models, artifact listing and mutation APIs, previews, frames, and artifact-scoped file access.
- Added managed-agent artifact and skills toolkit support plus project, room, agent, and thread resource clients.
- Added live read-only message views for incrementally consumed agent sessions.
- Added support for updating your own profile, including private metadata.

## [0.62.0]
- Added `roomPoolManager` and `networkAdmin` project roles to the Dart SDK constants, enum, role lists, labels, and relation parsing.
- Added an `onSubmitted` callback to multi-select autocomplete and subject-selection widgets, allowing consumers to submit after keyboard selection or typed-value validation.

## [0.61.5]
- Added detailed signup-offer redemption results containing applied credits and validated optional call-to-action URLs while preserving the existing redemption API.
- Enhanced shared subject-selection widgets with project-user search, multi-email invitations, asynchronous resolution, and improved focus and selection handling.

## [0.61.4]
- Stability

## [0.61.3]
- Stability

## [0.61.2]
- Added configurable fast or high read consistency through `withConsistency`.
- Added project-creation event streaming and project creation-status retrieval with backward-compatible responses.
- Added signup-offer redemption that returns applied credit in cents.
- Added reusable JSON Server-Sent Events parsing for API event streams.

## [0.61.1]
- Added wildcard `run_as` scope support, defaulting to all project-permitted scopes while preserving explicit scope restrictions.
- Added authenticated MeshAgent toolkit connections using `auth: run_as` and `base_path`.
- Added continuation-token pagination and optional total-count requests for project scheduled-task listings.

## [0.61.0]
- Added `inviteProjectMember` for inviting project members by email with an optional redirect URL.
- Added an optional `saveCard` parameter to credit checkout requests.
- Improved chat-thread rendering with agent display names, participant-aware headers, accurate turn-duration summaries, normal completion handling, and improved sub-second duration formatting.
- Standardized Markdown and code typography, including bundled DM Mono font resolution.

## [0.60.6]
- Stability

## [0.60.5]
- Stability

## [0.60.4]
- Stability

## [0.60.3]
- Stability

## [0.60.2]
- Added optional room scoping to managed-agent CRUD, listing, connection, route, and session APIs.
- Added room-agent identifiers and storage-name handling, plus room-aware route backend targets.

## [0.60.1]
- Added HTTP as a room toolkit transport, with native handling for JSON, text, files, binary data, links, errors, and empty responses while preserving SSE and WebSocket transports.

## [0.60.0]
- Added optional offer-code support to project creation and a method to redeem signup offers.
- Added embedded Stripe billing checkout support for subscriptions and credit purchases, including optional card saving.

## [0.59.10]
- Stability

## [0.59.9]
- Stability

## [0.59.8]
- Stability

## [0.59.7]
- Stability

## [0.59.6]
- Stability

## [0.59.5]
- Stability

## [0.59.4]
- Added reconnect-time room authorization through `RoomConnectionTokenProvider`, with target validation and support for renewed participant tokens.
- Added participant-token expiry controls and OAuth client service-account bindings.
- Added per-turn MCP connector preparation and short-lived secret-proxy capability support, reducing exposure of long-lived proxy credentials.
- Added bounded Arrow IPC decoding budgets for values and buffers, including compressed buffers and dictionary deltas.
- Added bounded, isolate/worker-backed regular-expression searching for room-storage tools.
- Added YAML key hashing and equality complexity limits with cycle and alias handling.
- Improved dataset filter literal escaping for strings, dates, JSON values, and structs.
- Improved webhook authentication by honoring `MESHAGENT_WEBHOOK_SECRET` and validating the transmitted payload bytes.
- Improved room connection error status propagation and retry classification for unauthorized, forbidden, missing, and locked rooms.

## [0.59.3]
- Stability

## [0.59.2]
- Stability

## [0.59.1]
- Stability

## [0.59.0]

- Added room- and managed-agent-scoped REST clients for files, datasets, SQLite, services, routes, feeds, storage, sessions, scheduled tasks, queues, and toolkits.
- Added mailbox sending, delivery inspection, delivery events, and typed email request models.
- Added typed toolkit invocation over SSE and WebSockets, including streamed input and output.
- Added HTTP room-data support for dataset and SQLite operations with Arrow IPC streaming and multipart transfers.
- Added site-scoped file targets, service telemetry retrieval, scheduled-script diagnostics, and connection client metadata.
- Removed unscoped top-level file access. Use the `files` property on a room or managed-agent client.

## [0.58.2]
- Updated Dart `listVersions` to transparently fetch paginated dataset histories while preserving oldest-to-newest results and compatibility with older servers.

## [0.58.1]
- Managed Agent route specifications now support IAP-protected file content while continuing to reject service-port options.

## [0.58.0]
- Stability

## [0.57.2]
- Stability

## [0.57.1]
- Added optional ETag matching to Dart file uploads, including validation that the ETag is non-empty.

## [0.57.0]
- Added typed Dart models and client methods for room storage connection management, including authenticated and anonymous S3, Google Cloud Storage, and Azure configurations.
- Added Dart support for registering existing external Lance datasets as read-only room tables.

## [0.56.2]
- Breaking change: effective-access requests now require a roles list and send roles separately from capability relations.

## [0.56.1]
- Stability

## [0.56.0]
- Added support for the login-branding API route.

## [0.55.2]
- Stability

## [0.55.1]
- Added SQLite replication modes and settings, create-time replication options, database-settings retrieval and updates, and explicit database flushing.

## [0.55.0]
- Stability

## [0.54.2]
- Stability

## [Unreleased]
- Added `WebSocketChatClient.withAnonymous` with persistent anonymous sessions and fresh credentials on reconnect. Existing WebSocket clients now accept token providers.

## [0.54.1]
- Stability

## [0.54.0]
- Stability

## [0.53.5]
- Added typed project and global profile models, `project`, `user`, and `merged` views, project-local profile updates with inheritance, and sysadmin user search and profile administration.
- Project member listings now default to merged profile data.
- Project profile updates require `user_profile_editor`; global profile access is self-only and global annotations require sysadmin APIs.

## [0.53.4]
- Stability

## [0.53.3]
- Stability

## [0.53.2]
- Added typed project profile views, inheritance fields, profile models, sysadmin user search, and global profile administration.
- Project updates now modify project-local overrides and require `user_profile_editor`; global profile access is self-only and global annotations require sysadmin APIs.

## [0.53.1]
- Stability

## [0.53.0]
- Added user profile metadata and annotations to project-member models, plus optional metadata, annotations, and project ID options for profile updates.
- Added the `user_profile_editor` role to role constants, parsing, serialization, and assignment support.
- Improved video preview lifecycle handling and added manual retry behavior for failed playback.
- Added `video_player_platform_interface` `^6.7.0` as a development dependency.

## [0.52.4]
- Stability

## [0.52.3]
- Added an exported developer typography API with bundled Source Code Pro styling for terminals, container logs, and trace viewers.

## [0.52.2]
- Added an `includeRoles` option to project-member queries, allowing consumers to omit role details while retaining typed user profiles.

## [0.52.1]
- Added typed custom-domain models and CRUD methods, including DNS authorization records, routing records, certificate state, availability, pagination, and wildcard detection.
- Added custom-domain role constants so the Dart SDK can express route-level custom-domain permissions.

## [0.52.0]
- Added custom-domain models and client methods for create/get/list/delete, including DNS record and provisioning status data plus custom-domain project roles.
- Route specs now support `notFound` and `unavailable` fallback fields.

## [0.51.5]
- Stability

## [0.51.4]
- Stability

## [0.51.3]
- Stability

## [0.51.2]
- Stability

## [0.51.1]
- Stability

## [0.51.0]
- Dart clients now expose stable room lifecycle diagnostics and mailbox delivery tracking, with matching public test coverage.
- Flutter-facing Dart packages switched the web code editor to Lapce, upgraded the editor/runtime stack, and removed runtime font dependencies from Flutter builds.
- Dependency updates include `livekit_client 2.10.0`, `lapce_editor_flutter 0.1.1`, and `super_drag_and_drop`/`super_clipboard`/`super_native_extensions 0.10.0-dev.2`; `meshagent-flutter-shadcn` now requires Dart `^3.12.0`.

## [0.50.1]
- Flutter developer-console launches now inject Anthropic, Grok, and XAI API keys alongside the existing OpenAI and Meshagent tokens so agent containers can talk to every supported provider.

## [0.50.0]
- The Dart client now exposes `connectLlm`, LLM quota defaults and state, `llm_quota_manager`, and room and service `enabled` state.
- Room connections now surface a dedicated disabled-room error, and access subjects can be serialized without synthetic IDs.
- Chat clients can request per-turn LLM authorization via a provider callback, reject expired tokens, and keep attachment-only content in thread ordering.
- Flutter chat widgets now support attachment-aware save flows, custom message options, markdown and link handlers, and richer file and image previews.

## [0.49.1]
- Stability

## [0.49.0]
- Breaking: `createProject` no longer accepts inline settings; project settings are now document-based (`get/set/delete`) with `room_roles` support.
- Route path models now support either a service port or room-content target, with CORS, index, IAP, and compression options, and require exactly one target.
- `RoomRole` now includes `guest`, and missing project-settings documents return `null`.

## [0.48.1]
- Stability

## [0.48.0]
- Added Dart client support for device sessions, storage volumes, mounts, and room-server volume operations.
- Improved repository image listing pagination and room-server client behavior.
- Reworked Flutter-facing chat and tool rendering so threaded and injected messages preserve order and display correctly.
- Refreshed shared Dart package dependencies for the new client surface and Builder/desktop-updater integrations.

## [0.47.1]
- Added duplex messaging stream subscriptions and aligned replay pending-state behavior across the Dart chat clients so completed replay inputs stay resolved and pending work clears consistently.
- Reworked room client and participant-token handling to match site-only room access and the newer ordered dispatch and close behavior.
- Expanded Dart SDK test coverage for messaging presence, stream latency, token validation, and replay handling.

## [0.47.0]
- Improved Dart room client messaging and startup behavior, including the Rust tunnel-backed room routing path.
- Hardened managed-agent and V1 thread flows, including activation, replay, uninstall lifecycle, and preview-link decoding.
- Expanded chat and thread rendering for ask-agent flows, dataset threads, and thread typography.
- Added and strengthened SDK tests for messaging, managed-agent clients, file previews, and chat thread state.

## [0.46.3]
- Added `Meshagent.getProjectSettings(projectId)` to fetch project settings from the API and return them as a JSON map.
- The Dart service webhook helper now merges optional headers with null-aware spread semantics.

## [0.46.2]
- Stability

## [0.46.1]
- Breaking change: `ServicesClient.list()` now returns the combined services-and-runtime-state result instead of a plain service array, so callers must read the `services` field for the old list-only behavior.

## [0.46.0]
- Stability

## [0.45.9]
- Breaking change: `SecretVersion.encryptionKeyId` was removed from the generated client models.
- Room server clients now expose typed service runtime state via `list()`, including `ServiceRuntimeStatus` and per-port liveness records, and `PortNum` now compares by value.
- The dev terminal and trace-viewer package now uses a Ghostty-backed controller/view API, bundles the `libghostty` 0.0.10 WASM runtime, and formats durations in milliseconds with improved span handling.
- The deprecated `meshagent_flutter_widgets` and `meshagent_luau` packages were removed.

## [0.45.8]
- Stability

## [0.45.7]
- Updated Dart SDK package dependency versions and release metadata for the published Dart APIs.

## [0.45.6]
- Aligned the core Dart SDK packages and their inter-package dependencies across the Dart, service, arrow, agents, Flutter, and Luau surfaces.

## [0.45.5]
- Fixed the status counter wheel animation so digits wrap smoothly during transitions and no longer glitch at rollover.

## [0.45.4]
- Stability

## [0.45.3]
- Added `pull_secret` support for service container specs, service-account `view` filtering, and surfaced service runtime startup errors plus lifecycle events in Dart clients.
- Improved dataset-thread shutdown so close operations do not hang on long-running subscriptions or refresh work.
- Updated injected chat-client handling so new threads wait for agent readiness and refresh when the agent participant changes.
- Enforced id-only secret payload validation, which breaks older named-secret service specs.

## [0.45.2]
- Added `pull_secret` support to service container specs and exposed service runtime startup errors plus lifecycle events in Dart clients.
- Added `view` support to service-account listing and tightened service-spec validation so pull secrets must be id-only, which breaks legacy named-secret payloads.
- Improved dataset thread storage shutdown so close operations do not hang on long-running subscriptions or refresh work.

## [0.45.1]
- `listServiceAccountsPage` now accepts a `view` parameter so Dart callers can request personal or full service-account listings.

## [0.45.0]
- Added `pull_secret` to service container specs and exposed service runtime startup errors and lifecycle events in the Dart room client.
- Enforced id-only secret payloads, rejecting legacy secret fields, which is a breaking change for older service specs.
- Updated service-state and room-client tests to cover the new runtime fields and secret handling.

## [0.44.13]
- Added `ChatThreadCustomInputBuilder` and `ChatThreadInputConfig` so callers can replace the default composer while still reusing thread state, attachment handling, audio hooks, and menu wiring.
- Added `ThreadTypographyOverride` and helper APIs to customize thread fonts, spacing, colors, link styling, code blocks, inline code, markdown headings, and attachment/error surfaces.
- Extended chat bubble and message widgets with border color and typography override support for finer-grained rendering control.
- Exported the new typography and composer primitives through the SDK surface.

## [0.44.12]
- Added shared profile and session support for native auth flows, including profile switching and environment-aware API URL overrides.
- Added realtime audio output and refreshed voice session state, controls, and waveform rendering behavior.
- Improved meeting layout responsiveness and right-sidebar behavior.
- Powerboards config handling now sources the mail domain from runtime configuration instead of a fixed value.

## [0.44.11]
- Stability

## [0.44.10]
- Stability

## [0.44.9]
START SUMMARY OF NODEJS API CHANGES END SUMMARY OF NODEJS API CHANGES
START SUMMARY OF PYTHON API CHANGES END SUMMARY OF PYTHON API CHANGES

## [0.44.8]
- Stability

## [0.44.7]
- Stability

## [0.44.6]
- Updated `code_forge` to 9.10.0 and `code_forge_web` to 2.10.0, and removed the git override so the Flutter package now resolves `code_forge_web` from pub.dev.

## [0.44.5]
- Chat thread attachments and pending attachment previews now use stable widget identities, preserving image and file preview state across rebuilds and tab changes.

## [0.44.4]
- `AgentMessage` now carries arbitrary metadata and round-trips it through JSON parsing and serialization, preserving provider-specific payloads such as encrypted reasoning content.

## [0.44.3]
- Fixed animated status counters in the Flutter chat UI so large byte and count jumps render correctly without runaway digit growth.

## [0.44.2]
- Messaging chat clients now track agent participant presence and room status more accurately, distinguish first connect from reconnect, and reopen open thread sessions after reconnect.
- Thread storage repositories now resubscribe and refresh thread lists after a reconnect, restoring watched-thread state automatically.
- Agent connection status is no longer fanned out into open thread sessions, preventing duplicate status messages from appearing in reopened chats.

## [0.44.1]
- Stability

## [0.44.0]
- Added thread watch/unwatch messages plus multiple thread-storage support to the Dart agent client API.
- Chat session state now preserves created timestamps and resets replay state correctly when reopening threads, improving message ordering and pending-input handling.
- Updated agent message modeling to carry richer thread metadata for live assistant, mail, and storage-aware workflows.

## [0.43.4]
- `AgentMessage` now serializes `created_at` and restores it from incoming payloads so Dart agents keep message timestamps across round trips.
- `AgentMessageEvent` now carries its own timestamp, supports listeners, and keeps merged payloads aligned with the original event time.
- `MessagingChatClient` now routes participantless thread lifecycle updates and preserves room message timestamps when turning messages into session events.
- UI helpers now support an injectable reference time for relative labels, show seconds for recent timestamps, and expose more resilient dataset row timestamp resolution.

## [0.43.3]
- Stability

## [0.43.2]
- Added optional backend fields throughout `meshagent-agents-dart` messages and chat session methods, enabling multi-backend conversations and model changes.
- Added IAP-aware websocket helpers in `meshagent-api`, including `WebSocketClientProtocol.withIAP()` and Authorization-header based room connections instead of token query parameters.
- Breaking: websocket room auth now uses `meshagent-agent.<token>` instead of `bearer.<token>`.
- Expanded `meshagent_flutter_desktop_updater` with update-check dialog, controller-scope, and menu-copy exports for desktop apps.

## [0.43.1]
- Added IAP room websocket support to the Dart agent chat client.
- Reworked the Flutter chat and thread components to load thread lists through `MessagingChatClient` and `AgentThreadStorageRepository` instead of direct document mutation.
- Added the desktop update bridge APIs used by Flutter apps for update checks on macOS and Windows.

## [0.43.0]
- Room websocket clients now support IAP connections through `withIAP()` helpers, nullable tokens, and the new auth flow that avoids query-string token handling.
- Agent and chat payloads now carry backend metadata through thread starts, turn starts, model changes, and realtime audio commits.
- The shared Dart UI/tooling packages now understand backend-aware model lists, unified diff previews, and Codex diff tool calls, and the desktop updater exports reusable dialog and scope helpers.

## [0.42.2]
- Added container and build model fields for image IDs, runtime stats, exit status details, and published build image metadata.
- Added `waitForExitStatus` alongside `waitForExit`, preserving the existing exit-code convenience while exposing richer exit information.
- Updated container list parsing to consume the new metadata fields in responses without breaking existing callers.

## [0.42.1]
- Stability

## [0.42.0]
- Added project lookup by key.
- Container and room APIs now model ports as structured `containerPort`/`hostPort` pairs, which is a breaking response-shape change for container listings.
- `RoutePath` and `PortSpec` now support `stripPrefix` and `hostPort`, and room service MCP URL resolution uses `hostPort` when present.
- Room creation now serializes permissions correctly and preserves annotations.
- Container creation now accepts a `template` option.

## [0.41.10]
- Stability

## [0.41.9]
- Stability

## [0.41.8]
- Stability

## [0.41.7]
- Stability

## [0.41.6]
- Extended the Dart storage client `downloadUrl` API with an optional `download` flag for inline versus attachment links.

## [0.41.5]
- Stability

## [0.41.4]
- Stability

## [0.41.3]
- Stability

## [0.41.2]
- The Dart backend-agent sample now exposes a hosted local toolkit with `ping`, `status`, and `echo`, verifies the toolkit through room tool calls, and persists a small proof payload once validation succeeds.

## [0.41.1]
- Dart feed subscription models and create/update methods now carry an optional `filenameDatetimeFormat` through the client.

## [0.41.0]
- Route APIs now use `RouteSpec`, support room or agent backends, and still parse legacy route payloads.
- Managed-agent chat/session APIs now support thread listing, thread lifecycle events, and attachment names.
- `AgentsClient.invoke` no longer accepts `callerContext`, and `ToolStreamOutput` now carries `inputClosed`.
- Toolkit metadata serialization no longer includes `thumbnailUrl` or `pricing`.
- The SDK's Dart bridge packages were refreshed to align the generated models and interop helpers with the new route and managed-agent shapes.

## [0.40.3]
- Added `meshagent-agents-dart`, a websocket-backed agent chat package with rich agent message types, thread storage, and pending-input/session management.
- Expanded the core Dart client with route-spec CRUD/listing, agent sessions, managed-agent secret APIs, and agent route queries.
- Added the reusable Flutter desktop updater package.
- Added third-party dependencies `msgpack_dart ^1.0.1`, `uuid ^4.5.1`, and `web_socket_channel ^3.0.3`.

## [0.40.2]
- Initial Dart agent chat session support.
