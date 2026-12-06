# @capgo/capacitor-background-task

Run periodic background tasks in your Capacitor app on iOS and Android, with named tasks that survive app restarts. Sync data or refresh content while the app is not open.

<a href="https://capgo.app/?ref=plugin_background_task"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-background-task" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_background_task">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_background_task) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-background-task` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-background-task to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_background_task) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_background_task)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-background-task/main/assets/github-social-preview.png" alt="@capgo/capacitor-background-task for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Named tasks**: `registerTaskAsync()` and `unregisterTaskAsync()` with options like `minimumInterval` and `requiresNetwork`.
- **Status**: `isTaskRegisteredAsync()`, `getRegisteredTasksAsync()` and `getStatusAsync()` report what is scheduled and available.
- **Missed runs**: `getPendingTaskRunsAsync()` returns runs recorded natively before JavaScript was ready.
- **Testing**: `triggerTaskWorkerForTestingAsync()` runs all registered tasks right away during development.
- **Familiar API**: an Expo BackgroundTask style API plus React Native background-task compatible `schedule()`, `cancel()` and `finish()`.
- **Platforms**: iOS and Android. iOS uses BackgroundTasks, Android uses WorkManager. Web is a stub.

## What It Does

- Schedules periodic background work on Android with WorkManager.
- Schedules background processing on iOS with BGTaskScheduler.
- Supports multiple named tasks with `minimumInterval` in minutes.
- Emits retained task events so task runs recorded before JavaScript is ready can be drained.
- Provides a small `react-native-background-task` compatible API: `define`, `schedule`, `cancel`, `statusAsync`, and `finish`.

## Limits

- Background tasks are not exact timers. Android and iOS decide when work actually runs.
- Android enforces a 15 minute minimum interval.
- iOS may delay runs substantially based on battery, network, and user behavior.
- iOS background tasks do not run in the simulator; use a physical device.
- This plugin cannot make an app run indefinitely in the background.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | On demand   |

Policy:

- New plugins start at version `9.0.0` (Capacitor 9 baseline).
- Backward compatibility for older Capacitor majors is supported on demand.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-background-task` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-background-task@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-background-task` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-background-task
npx cap sync
```

## iOS Setup

Add the background processing mode and permitted task identifier to `ios/App/App/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
  <string>processing</string>
</array>
<key>BGTaskSchedulerPermittedIdentifiers</key>
<array>
  <string>app.capgo.backgroundtask.processing</string>
</array>
```

## Usage

Define tasks at module scope so they are available as soon as the app is started by the OS.

```typescript
import { BackgroundTask, BackgroundTaskResult } from '@capgo/capacitor-background-task';

const SYNC_TASK = 'sync-offline-data';

BackgroundTask.defineTask(SYNC_TASK, async () => {
  try {
    await fetch('https://example.com/sync', { method: 'POST' });
    return BackgroundTaskResult.Success;
  } catch {
    return BackgroundTaskResult.Failed;
  }
});

await BackgroundTask.registerTaskAsync(SYNC_TASK, {
  minimumInterval: 30,
  requiresNetwork: true,
});
```

## Testing

```typescript
await BackgroundTask.triggerTaskWorkerForTestingAsync();
```

## React Native Compatibility

```typescript
import { BackgroundTask } from '@capgo/capacitor-background-task';

BackgroundTask.define(async () => {
  await fetch('https://example.com/sync', { method: 'POST' });
});

await BackgroundTask.schedule({
  period: 1800,
});
```

## Example App

The `example-app/` folder is linked via `file:..` and is intended for validating native wiring during development.

## API

<docgen-index>

* [`defineTask(...)`](#definetask)
* [`registerTaskAsync(...)`](#registertaskasync)
* [`unregisterTaskAsync(...)`](#unregistertaskasync)
* [`isTaskRegisteredAsync(...)`](#istaskregisteredasync)
* [`getRegisteredTasksAsync()`](#getregisteredtasksasync)
* [`getPendingTaskRunsAsync()`](#getpendingtaskrunsasync)
* [`getStatusAsync()`](#getstatusasync)
* [`triggerTaskWorkerForTestingAsync()`](#triggertaskworkerfortestingasync)
* [`addExpirationListener(...)`](#addexpirationlistener)
* [`define(...)`](#define)
* [`schedule(...)`](#schedule)
* [`cancel()`](#cancel)
* [`statusAsync()`](#statusasync)
* [`finish(...)`](#finish)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)
* [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### defineTask(...)

```typescript
defineTask(taskName: string, callback: BackgroundTaskCallback) => void
```

Define the JavaScript callback for a task. Call this at module/global scope.

| Param          | Type                                                                      |
| -------------- | ------------------------------------------------------------------------- |
| **`taskName`** | <code>string</code>                                                       |
| **`callback`** | <code><a href="#backgroundtaskcallback">BackgroundTaskCallback</a></code> |

--------------------


### registerTaskAsync(...)

```typescript
registerTaskAsync(taskName: string, options?: BackgroundTaskOptions | undefined) => Promise<void>
```

Register a named periodic background task.

| Param          | Type                                                                    |
| -------------- | ----------------------------------------------------------------------- |
| **`taskName`** | <code>string</code>                                                     |
| **`options`**  | <code><a href="#backgroundtaskoptions">BackgroundTaskOptions</a></code> |

--------------------


### unregisterTaskAsync(...)

```typescript
unregisterTaskAsync(taskName: string) => Promise<void>
```

Unregister a named periodic background task.

| Param          | Type                |
| -------------- | ------------------- |
| **`taskName`** | <code>string</code> |

--------------------


### isTaskRegisteredAsync(...)

```typescript
isTaskRegisteredAsync(taskName: string) => Promise<boolean>
```

Check whether a named task is registered.

| Param          | Type                |
| -------------- | ------------------- |
| **`taskName`** | <code>string</code> |

**Returns:** <code>Promise&lt;boolean&gt;</code>

--------------------


### getRegisteredTasksAsync()

```typescript
getRegisteredTasksAsync() => Promise<string[]>
```

Return all registered task names.

**Returns:** <code>Promise&lt;string[]&gt;</code>

--------------------


### getPendingTaskRunsAsync()

```typescript
getPendingTaskRunsAsync() => Promise<BackgroundTaskEvent[]>
```

Return pending task runs that native recorded before JavaScript was ready.

**Returns:** <code>Promise&lt;BackgroundTaskEvent[]&gt;</code>

--------------------


### getStatusAsync()

```typescript
getStatusAsync() => Promise<BackgroundTaskStatus>
```

Return native background task availability.

**Returns:** <code>Promise&lt;<a href="#backgroundtaskstatus">BackgroundTaskStatus</a>&gt;</code>

--------------------


### triggerTaskWorkerForTestingAsync()

```typescript
triggerTaskWorkerForTestingAsync() => Promise<boolean>
```

Trigger all registered tasks immediately for development/testing.

**Returns:** <code>Promise&lt;boolean&gt;</code>

--------------------


### addExpirationListener(...)

```typescript
addExpirationListener(listener: (event: BackgroundTaskEvent) => void) => Promise<PluginListenerHandle>
```

Listen for iOS expiration callbacks.

| Param          | Type                                                                                    |
| -------------- | --------------------------------------------------------------------------------------- |
| **`listener`** | <code>(event: <a href="#backgroundtaskevent">BackgroundTaskEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### define(...)

```typescript
define(callback: BackgroundTaskCallback) => void
```

React Native background-task compatible single-task define helper.

| Param          | Type                                                                      |
| -------------- | ------------------------------------------------------------------------- |
| **`callback`** | <code><a href="#backgroundtaskcallback">BackgroundTaskCallback</a></code> |

--------------------


### schedule(...)

```typescript
schedule(options?: ReactNativeBackgroundTaskOptions | undefined) => Promise<void>
```

React Native background-task compatible single-task scheduler.

| Param         | Type                                                                                          |
| ------------- | --------------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#reactnativebackgroundtaskoptions">ReactNativeBackgroundTaskOptions</a></code> |

--------------------


### cancel()

```typescript
cancel() => Promise<void>
```

React Native background-task compatible single-task cancel helper.

--------------------


### statusAsync()

```typescript
statusAsync() => Promise<ReactNativeBackgroundTaskStatus>
```

React Native background-task compatible status helper.

**Returns:** <code>Promise&lt;<a href="#reactnativebackgroundtaskstatus">ReactNativeBackgroundTaskStatus</a>&gt;</code>

--------------------


### finish(...)

```typescript
finish(result?: BackgroundTaskResult | undefined) => Promise<void>
```

React Native background-task compatible finish helper. Normal Expo-style
callbacks are finished automatically.

| Param        | Type                                                                  |
| ------------ | --------------------------------------------------------------------- |
| **`result`** | <code><a href="#backgroundtaskresult">BackgroundTaskResult</a></code> |

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

On web, resolves with `{ version: 'web' }`.

On a native binary built before this method existed (9.1.0), the call rejects with
code `UNIMPLEMENTED`: treat that as a plugin version older than 9.1.0.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 9.1.0

--------------------


### Interfaces


#### BackgroundTaskEvent

Payload emitted when native scheduling asks JavaScript to run a task.

| Prop            | Type                 | Description                                                                                                 |
| --------------- | -------------------- | ----------------------------------------------------------------------------------------------------------- |
| **`taskName`**  | <code>string</code>  | Name passed to registerTaskAsync.                                                                           |
| **`taskId`**    | <code>string</code>  | Native run identifier. The JavaScript wrapper finishes it automatically when the defined callback resolves. |
| **`timestamp`** | <code>number</code>  | Native timestamp for the run.                                                                               |
| **`test`**      | <code>boolean</code> | True when triggered through triggerTaskWorkerForTestingAsync.                                               |


#### BackgroundTaskOptions

Options for registering a periodic background task.

| Prop                  | Type                 | Description                                                                                                                                                                     |
| --------------------- | -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`minimumInterval`** | <code>number</code>  | Inexact interval in minutes between task runs. Defaults to 720 minutes. Android enforces a 15 minute minimum. iOS treats this as an earliest begin date and may run much later. |
| **`requiresNetwork`** | <code>boolean</code> | Require an active network before running the native scheduler. Defaults to true.                                                                                                |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


#### ReactNativeBackgroundTaskOptions

React Native background-task compatible schedule options.

| Prop          | Type                | Description                                                                |
| ------------- | ------------------- | -------------------------------------------------------------------------- |
| **`period`**  | <code>number</code> | Desired seconds between each execution. Mapped to minimumInterval minutes. |
| **`timeout`** | <code>number</code> | Android-only timeout hint kept for API compatibility.                      |


#### ReactNativeBackgroundTaskStatus

React Native background-task compatible status payload.

| Prop                    | Type                 | Description                                        |
| ----------------------- | -------------------- | -------------------------------------------------- |
| **`available`**         | <code>boolean</code> | Whether background tasks are available to the app. |
| **`unavailableReason`** | <code>string</code>  | Reason when unavailable.                           |


### Type Aliases


#### BackgroundTaskCallback

Function executed for a background task.

<code>(event: <a href="#backgroundtaskevent">BackgroundTaskEvent</a>): void | <a href="#backgroundtaskresult">BackgroundTaskResult</a> | Promise&lt;void | <a href="#backgroundtaskresult">BackgroundTaskResult</a>&gt;</code>


### Enums


#### BackgroundTaskResult

| Members       | Value          | Description                     |
| ------------- | -------------- | ------------------------------- |
| **`Success`** | <code>1</code> | The task finished successfully. |
| **`Failed`**  | <code>2</code> | The task failed.                |


#### BackgroundTaskStatus

| Members          | Value          | Description                                              |
| ---------------- | -------------- | -------------------------------------------------------- |
| **`Restricted`** | <code>1</code> | Background task scheduling is unavailable or restricted. |
| **`Available`**  | <code>2</code> | Background task scheduling is available.                 |

</docgen-api>
