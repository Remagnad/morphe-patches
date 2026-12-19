package com.honeyspace.common.utils;

import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.os.Trace;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.R;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import gi.k;
import i4.e;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.f;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class OverlayAppsHelper implements LogTag {
    private static final String APPS_EDGE_AUTHORITY = "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider";
    public static final String DATA_CANCEL_TO_LOAD = "cancelToLoad";
    public static final String DATA_FROM_MW = "fromMw";
    public static final String DATA_FROM_PANEL = "fromPanel";
    public static final String DATA_FROM_RECENT = "fromRecent";
    public static final String DATA_FROM_TASKBAR = "fromTaskBar";
    public static final String DATA_HIDE_BY_TOGGLE = "hideByToggle";
    public static final String DATA_RELOAD = "reload";
    public static final String DATA_RESET_SEARCH = "resetSearch";
    public static final String DATA_SEARCH = "search";
    public static final int EXECUTE_TYPE_APP = 1;
    public static final int EXECUTE_TYPE_APP_IN_FOLDER = 2;
    public static final int EXECUTE_TYPE_APP_IN_SEARCH_RESULT = 3;
    private static final String EXTRA_BUTTON_POS = "buttonPos";
    private static final String EXTRA_BUTTON_SIZE = "buttonSize";
    public static final String EXTRA_LAUNCH_TASK_ID = "launchTaskId";
    private static final String EXTRA_MODE = "mode";
    public static final int FROM_MW = 3;
    public static final int FROM_PANEL = 1;
    public static final int FROM_RECENT = 2;
    public static final int FROM_TASKBAR = 0;
    public static final int INIT_MODE = -1;
    private static final String METHOD_LOGGING_OPEN_ALL_APPS = "loggingAllApps";
    private static final String SERVICE_OVERLAY_APPS = "com.sec.android.app.launcher.overlayapps.OverlayAppsService";
    public static final int TYPE_EDGE_OVERLAY = 2226;
    public static final OverlayAppsHelper INSTANCE = new OverlayAppsHelper();
    private static final String tag = "OverlayAppsHelper";
    private static int fromMode = -1;
    private static int focusedTaskId = -1;
    private static int fromModeForSaLogging = -1;
    private static final MutableSharedFlow<f> appExecuteRequestFlow = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    private static final MutableSharedFlow<n> appExecuteNotifyFlow = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    private static final MutableSharedFlow<SaLoggingInfo> sendSaLoggingFlow = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    private static final MutableSharedFlow<Integer> syncFolderUnlockFlow = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);

    public static final class SaLoggingInfo {
        private Map<String, String> dimension;
        private String eventId;
        private long longValue;
        private String screenId;
        private String stringValue;

        public SaLoggingInfo() {
            this(null, null, 0L, null, null, 31, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SaLoggingInfo copy$default(SaLoggingInfo saLoggingInfo, String str, String str2, long j10, String str3, Map map, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = saLoggingInfo.screenId;
            }
            if ((i6 & 2) != 0) {
                str2 = saLoggingInfo.eventId;
            }
            String str4 = str2;
            if ((i6 & 4) != 0) {
                j10 = saLoggingInfo.longValue;
            }
            long j11 = j10;
            if ((i6 & 8) != 0) {
                str3 = saLoggingInfo.stringValue;
            }
            String str5 = str3;
            if ((i6 & 16) != 0) {
                map = saLoggingInfo.dimension;
            }
            return saLoggingInfo.copy(str, str4, j11, str5, map);
        }

        public final String component1() {
            return this.screenId;
        }

        public final String component2() {
            return this.eventId;
        }

        public final long component3() {
            return this.longValue;
        }

        public final String component4() {
            return this.stringValue;
        }

        public final Map<String, String> component5() {
            return this.dimension;
        }

        public final SaLoggingInfo copy(String str, String str2, long j10, String str3, Map<String, String> map) {
            k.m(str, "screenId");
            k.m(str2, "eventId");
            k.m(str3, "stringValue");
            k.m(map, "dimension");
            return new SaLoggingInfo(str, str2, j10, str3, map);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof SaLoggingInfo)) {
                return false;
            }
            SaLoggingInfo saLoggingInfo = (SaLoggingInfo) obj;
            return k.d(this.screenId, saLoggingInfo.screenId) && k.d(this.eventId, saLoggingInfo.eventId) && this.longValue == saLoggingInfo.longValue && k.d(this.stringValue, saLoggingInfo.stringValue) && k.d(this.dimension, saLoggingInfo.dimension);
        }

        public final Map<String, String> getDimension() {
            return this.dimension;
        }

        public final String getEventId() {
            return this.eventId;
        }

        public final long getLongValue() {
            return this.longValue;
        }

        public final String getScreenId() {
            return this.screenId;
        }

        public final String getStringValue() {
            return this.stringValue;
        }

        public int hashCode() {
            return this.dimension.hashCode() + e.f(this.stringValue, android.support.v4.media.e.h(this.longValue, e.f(this.eventId, this.screenId.hashCode() * 31, 31), 31), 31);
        }

        public final void setDimension(Map<String, String> map) {
            k.m(map, "<set-?>");
            this.dimension = map;
        }

        public final void setEventId(String str) {
            k.m(str, "<set-?>");
            this.eventId = str;
        }

        public final void setLongValue(long j10) {
            this.longValue = j10;
        }

        public final void setScreenId(String str) {
            k.m(str, "<set-?>");
            this.screenId = str;
        }

        public final void setStringValue(String str) {
            k.m(str, "<set-?>");
            this.stringValue = str;
        }

        public String toString() {
            String str = this.screenId;
            String str2 = this.eventId;
            long j10 = this.longValue;
            String str3 = this.stringValue;
            Map<String, String> map = this.dimension;
            StringBuilder sbM = e.m("SaLoggingInfo(screenId=", str, ", eventId=", str2, ", longValue=");
            sbM.append(j10);
            sbM.append(", stringValue=");
            sbM.append(str3);
            sbM.append(", dimension=");
            sbM.append(map);
            sbM.append(")");
            return sbM.toString();
        }

        public SaLoggingInfo(String str, String str2, long j10, String str3, Map<String, String> map) {
            k.m(str, "screenId");
            k.m(str2, "eventId");
            k.m(str3, "stringValue");
            k.m(map, "dimension");
            this.screenId = str;
            this.eventId = str2;
            this.longValue = j10;
            this.stringValue = str3;
            this.dimension = map;
        }

        public /* synthetic */ SaLoggingInfo(String str, String str2, long j10, String str3, Map map, int i6, kotlin.jvm.internal.f fVar) {
            this((i6 & 1) != 0 ? OverlayAppsHelper.INSTANCE.getScreenId() : str, (i6 & 2) != 0 ? "" : str2, (i6 & 4) != 0 ? -1L : j10, (i6 & 8) == 0 ? str3 : "", (i6 & 16) != 0 ? new LinkedHashMap() : map);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$executeAppViaEdge$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$executeAppViaEdge$1", f = "OverlayAppsHelper.kt", i = {}, l = {308}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ AppItem $appItem;
        final /* synthetic */ View $view;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(View view, AppItem appItem, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$view = view;
            this.$appItem = appItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$view, this.$appItem, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                LogTagBuildersKt.info(overlayAppsHelper, "appExecuteRequestFlow");
                MutableSharedFlow<f> appExecuteRequestFlow = overlayAppsHelper.getAppExecuteRequestFlow();
                f fVar = new f(this.$view, this.$appItem);
                this.label = 1;
                if (appExecuteRequestFlow.emit(fVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$notifyAppExecution$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$notifyAppExecution$1", f = "OverlayAppsHelper.kt", i = {}, l = {282}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01401 extends SuspendLambda implements um.e {
        int label;

        public C01401(Continuation<? super C01401> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01401(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow<n> appExecuteNotifyFlow = OverlayAppsHelper.INSTANCE.getAppExecuteNotifyFlow();
                this.label = 1;
                if (appExecuteNotifyFlow.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01401) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$notifyCloseOverlayApps$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$notifyCloseOverlayApps$1", f = "OverlayAppsHelper.kt", i = {}, l = {288}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01411 extends SuspendLambda implements um.e {
        final /* synthetic */ HoneySharedData $honeySharedData;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01411(HoneySharedData honeySharedData, Continuation<? super C01411> continuation) {
            super(2, continuation);
            this.$honeySharedData = honeySharedData;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01411(this.$honeySharedData, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(this.$honeySharedData, "ExecuteCloseExternal");
                if (event != null) {
                    this.label = 1;
                    if (event.emit(nVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01411) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$notifyFolderUnlock$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$notifyFolderUnlock$1", f = "OverlayAppsHelper.kt", i = {}, l = {154}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01421 extends SuspendLambda implements um.e {
        final /* synthetic */ int $folderId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01421(int i6, Continuation<? super C01421> continuation) {
            super(2, continuation);
            this.$folderId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01421(this.$folderId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow<Integer> syncFolderUnlockFlow = OverlayAppsHelper.INSTANCE.getSyncFolderUnlockFlow();
                Integer numBoxInt = Boxing.boxInt(this.$folderId);
                this.label = 1;
                if (syncFolderUnlockFlow.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01421) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$notifyVisibleOverlayApps$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$notifyVisibleOverlayApps$1", f = "OverlayAppsHelper.kt", i = {}, l = {298}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01431 extends SuspendLambda implements um.e {
        final /* synthetic */ HoneySharedData $honeySharedData;
        final /* synthetic */ int $visible;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01431(HoneySharedData honeySharedData, int i6, Continuation<? super C01431> continuation) {
            super(2, continuation);
            this.$honeySharedData = honeySharedData;
            this.$visible = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01431(this.$honeySharedData, this.$visible, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(this.$honeySharedData, "OverlayAppsVisible");
                if (event != null) {
                    Integer numBoxInt = Boxing.boxInt(this.$visible);
                    this.label = 1;
                    if (event.emit(numBoxInt, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01431) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForAppExecution$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForAppExecution$1", f = "OverlayAppsHelper.kt", i = {}, l = {196}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01441 extends SuspendLambda implements um.e {
        final /* synthetic */ AppItem $appItem;
        final /* synthetic */ int $executeType;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01441(AppItem appItem, int i6, Continuation<? super C01441> continuation) {
            super(2, continuation);
            this.$appItem = appItem;
            this.$executeType = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01441(this.$appItem, this.$executeType, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                MutableSharedFlow<SaLoggingInfo> sendSaLoggingFlow = overlayAppsHelper.getSendSaLoggingFlow();
                SaLoggingInfo saLoggingInfoForAppExecution = overlayAppsHelper.getSaLoggingInfoForAppExecution(this.$appItem, this.$executeType);
                this.label = 1;
                if (sendSaLoggingFlow.emit(saLoggingInfoForAppExecution, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01441) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForDragAndDrop$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForDragAndDrop$1", f = "OverlayAppsHelper.kt", i = {}, l = {184}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01451 extends SuspendLambda implements um.e {
        final /* synthetic */ AppItem $appItem;
        final /* synthetic */ int $executeType;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01451(AppItem appItem, int i6, Continuation<? super C01451> continuation) {
            super(2, continuation);
            this.$appItem = appItem;
            this.$executeType = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01451(this.$appItem, this.$executeType, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                MutableSharedFlow<SaLoggingInfo> sendSaLoggingFlow = overlayAppsHelper.getSendSaLoggingFlow();
                SaLoggingInfo saLoggingInfoForDragAndDrop = overlayAppsHelper.getSaLoggingInfoForDragAndDrop(this.$appItem, this.$executeType);
                this.label = 1;
                if (sendSaLoggingFlow.emit(saLoggingInfoForDragAndDrop, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01451) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForTapFolder$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForTapFolder$1", f = "OverlayAppsHelper.kt", i = {}, l = {162}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01461 extends SuspendLambda implements um.e {
        int label;

        public C01461(Continuation<? super C01461> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01461(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                MutableSharedFlow<SaLoggingInfo> sendSaLoggingFlow = overlayAppsHelper.getSendSaLoggingFlow();
                SaLoggingInfo saLoggingForTapFolder = overlayAppsHelper.getSaLoggingForTapFolder();
                this.label = 1;
                if (sendSaLoggingFlow.emit(saLoggingForTapFolder, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01461) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForTapSearchBar$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.OverlayAppsHelper$sendSaLoggingForTapSearchBar$1", f = "OverlayAppsHelper.kt", i = {}, l = {173}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01471 extends SuspendLambda implements um.e {
        int label;

        public C01471(Continuation<? super C01471> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01471(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                MutableSharedFlow<SaLoggingInfo> sendSaLoggingFlow = overlayAppsHelper.getSendSaLoggingFlow();
                SaLoggingInfo saLoggingInfoForTapSearchBar = overlayAppsHelper.getSaLoggingInfoForTapSearchBar();
                this.label = 1;
                if (sendSaLoggingFlow.emit(saLoggingInfoForTapSearchBar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01471) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    private OverlayAppsHelper() {
    }

    private final void addAppExecutionInfo(SaLoggingInfo saLoggingInfo, AppItem appItem, int i6) {
        saLoggingInfo.setStringValue(getDetailForSaLogging(i6));
        saLoggingInfo.getDimension().put(SALogging.Constants.Detail.KEY_PACKAGE_NAME, INSTANCE.getPackageNameForSaLogging(appItem, i6));
    }

    private final void executeApp(Context context, AppItem appItem) {
        boolean z2 = fromMode == 0;
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setFlags(268435456);
        intent.setComponent(appItem.getComponent().getComponentName());
        if (!z2) {
            SemWrapper.INSTANCE.semSetLaunchOverTargetTask(intent, focusedTaskId, false);
        }
        ActivityOptions activityOptionsMakeActivityOptionsForStartActivity = makeActivityOptionsForStartActivity(context, appItem, z2);
        try {
            if (k.d(appItem.getComponent().getUser(), Process.myUserHandle())) {
                context.startActivity(intent, activityOptionsMakeActivityOptionsForStartActivity.toBundle());
            } else {
                new ContextReflection().startActivityAsUser(context, intent, activityOptionsMakeActivityOptionsForStartActivity.toBundle(), appItem.getComponent().getUser());
            }
        } catch (ActivityNotFoundException e3) {
            LogTagBuildersKt.errorInfo(this, "executeApp " + e3);
        }
    }

    private final void executeAppViaEdge(View view, AppItem appItem) {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new AnonymousClass1(view, appItem, null), 3, null);
    }

    private final int[] getButtonPosition(View view) {
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        return iArr;
    }

    private final int[] getButtonSize(View view) {
        return new int[]{view.getMeasuredWidth(), view.getMeasuredHeight()};
    }

    private final String getDetailForSaLogging(int i6) {
        if (i6 != 1) {
            return i6 != 2 ? "" : "2";
        }
        return "1";
    }

    private final String getEventIdForAppExecution(int i6) {
        int i10 = fromModeForSaLogging;
        if (i10 == 0) {
            return i6 == 3 ? SALogging.Constants.Event.TASKBAR_TAP_ON_SEARCH_RESULT : SALogging.Constants.Event.TASKBAR_TAP_ON_OVERLAY_APPS;
        }
        if (i10 == 1) {
            return i6 == 3 ? SALogging.Constants.Event.EDGE_TAP_ON_SEARCH_RESULT : SALogging.Constants.Event.EDGE_TAP_ON_OVERLAY_APPS;
        }
        if (i10 != 2) {
            return i6 == 3 ? SALogging.Constants.Event.MW_TAP_ON_SEARCH_RESULT : SALogging.Constants.Event.MW_TAP_ON_OVERLAY_APPS;
        }
        return i6 == 3 ? SALogging.Constants.Event.FROM_RECENT_TAP_ON_SEARCH_RESULT : SALogging.Constants.Event.FROM_RECENT_TAP_ON_OVERLAY_APPS;
    }

    private final String getEventIdForDragAndDrop() {
        int i6 = fromModeForSaLogging;
        if (i6 == 0) {
            return SALogging.Constants.Event.TASKBAR_PRESS_AND_HOLD_ON_OVERLAY_APPS;
        }
        if (i6 != 1) {
            return i6 != 2 ? SALogging.Constants.Event.MW_PRESS_AND_HOLD_ON_OVERLAY_APPS : SALogging.Constants.Event.FROM_RECENT_PRESS_AND_HOLD_ON_OVERLAY_APPS;
        }
        return SALogging.Constants.Event.EDGE_PRESS_AND_HOLD_ON_OVERLAY_APPS;
    }

    private final String getEventIdForTapSearchBar() {
        int i6 = fromModeForSaLogging;
        if (i6 == 0) {
            return SALogging.Constants.Event.TASKBAR_TAP_SEARCH_BAR;
        }
        if (i6 != 1) {
            return i6 != 2 ? SALogging.Constants.Event.MW_TAP_SEARCH_BAR : SALogging.Constants.Event.FROM_RECENT_TAP_SEARCH_BAR;
        }
        return SALogging.Constants.Event.EDGE_TAP_SEARCH_BAR;
    }

    private final String getPackageNameForSaLogging(AppItem appItem, int i6) {
        return i6 == 2 ? com.honeyspace.ui.common.parser.a.j(appItem.getComponent().getPackageName(), "_Folder") : appItem.getComponent().getPackageName();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SaLoggingInfo getSaLoggingForTapFolder() {
        SaLoggingInfo saLoggingInfo = new SaLoggingInfo(null, null, 0L, null, null, 31, null);
        saLoggingInfo.setEventId(SALogging.Constants.Event.TASKBAR_TAP_FOLDER_ON_OVERLAY_APPS);
        return saLoggingInfo;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SaLoggingInfo getSaLoggingInfoForAppExecution(AppItem appItem, int i6) {
        SaLoggingInfo saLoggingInfo = new SaLoggingInfo(null, null, 0L, null, null, 31, null);
        OverlayAppsHelper overlayAppsHelper = INSTANCE;
        saLoggingInfo.setEventId(overlayAppsHelper.getEventIdForAppExecution(i6));
        overlayAppsHelper.addAppExecutionInfo(saLoggingInfo, appItem, i6);
        return saLoggingInfo;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SaLoggingInfo getSaLoggingInfoForDragAndDrop(AppItem appItem, int i6) {
        SaLoggingInfo saLoggingInfo = new SaLoggingInfo(null, null, 0L, null, null, 31, null);
        OverlayAppsHelper overlayAppsHelper = INSTANCE;
        saLoggingInfo.setEventId(overlayAppsHelper.getEventIdForDragAndDrop());
        overlayAppsHelper.addAppExecutionInfo(saLoggingInfo, appItem, i6);
        return saLoggingInfo;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SaLoggingInfo getSaLoggingInfoForTapSearchBar() {
        SaLoggingInfo saLoggingInfo = new SaLoggingInfo(null, null, 0L, null, null, 31, null);
        saLoggingInfo.setEventId(INSTANCE.getEventIdForTapSearchBar());
        return saLoggingInfo;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getScreenId() {
        int i6 = fromModeForSaLogging;
        if (i6 == 0) {
            return "910";
        }
        if (i6 != 1) {
            return i6 != 2 ? SALogging.Constants.Screen.OVERLAY_APPS_FROM_MW : SALogging.Constants.Screen.OVERLAY_APPS_FROM_RECENT;
        }
        return SALogging.Constants.Screen.OVERLAY_APPS_FROM_EDGE;
    }

    private final boolean isSaLoggingNeeded() {
        int i6 = fromMode;
        return i6 == 1 || i6 == 2 || i6 == 3;
    }

    private final ActivityOptions makeActivityOptionsForStartActivity(Context context, AppItem appItem, boolean z2) {
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        k.l(activityOptionsMakeBasic, "makeBasic()");
        activityOptionsMakeBasic.setLaunchDisplayId(0);
        if (z2) {
            if (TaskStateChecker.INSTANCE.isShowingComponent(appItem.getComponent().getComponentName(), appItem.getComponent().getUserId())) {
                new ActivityOptionsReflection().setResumedAffordanceAnimation(activityOptionsMakeBasic);
            }
        } else if (MultiWindowUtils.INSTANCE.isMultiInstanceComponent(context, appItem.getComponent().getComponentName())) {
            new ActivityOptionsReflection().setStartedFromWindowTypeLauncher(activityOptionsMakeBasic, true);
        } else if (TaskStateChecker.INSTANCE.isShowingComponent(appItem.getComponent().getComponentName(), appItem.getComponent().getUserId())) {
            new ActivityOptionsReflection().setResumedAffordanceAnimation(activityOptionsMakeBasic);
        }
        return activityOptionsMakeBasic;
    }

    private final void notifyAppExecution() {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01401(null), 3, null);
    }

    private final void sendSaLoggingForAppExecution(AppItem appItem, int i6) {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01441(appItem, i6, null), 3, null);
    }

    private final void sendSaLoggingForOpenAllApps(Context context) {
        try {
            context.getContentResolver().call(Uri.parse("content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"), METHOD_LOGGING_OPEN_ALL_APPS, String.valueOf(fromMode), (Bundle) null);
        } catch (SecurityException e3) {
            LogTagBuildersKt.errorInfo$default((LogTag) this, (Throwable) e3, false, 2, (Object) null);
        }
    }

    public static /* synthetic */ void show$default(OverlayAppsHelper overlayAppsHelper, Context context, View view, int[] iArr, int i6, int i10, int i11, Object obj) {
        if ((i11 & 4) != 0) {
            iArr = new int[2];
        }
        int[] iArr2 = iArr;
        if ((i11 & 16) != 0) {
            i10 = -1;
        }
        overlayAppsHelper.show(context, view, iArr2, i6, i10);
    }

    public final void clearOverlayAppsInfo() {
        fromMode = -1;
        focusedTaskId = -1;
    }

    public final void executeAppItem(Context context, View view, AppItem appItem, int i6) {
        k.m(context, "context");
        k.m(view, "view");
        k.m(appItem, "appItem");
        LogTagBuildersKt.info(this, "execute app from OverlayApps " + appItem.getComponent() + " mode = " + fromMode);
        if (fromMode == 1) {
            executeAppViaEdge(view, appItem);
        } else {
            executeApp(context, appItem);
        }
        notifyAppExecution();
        clearOverlayAppsInfo();
        sendSaLoggingForAppExecution(appItem, i6);
    }

    public final void executePairAppsItem(um.e eVar, View view, PairAppsItem pairAppsItem) {
        k.m(eVar, "executePairApps");
        k.m(view, "view");
        k.m(pairAppsItem, "appItem");
        LogTagBuildersKt.info(this, "execute pair apps from OverlayApps");
        Context context = view.getContext();
        k.l(context, "view.context");
        eVar.invoke(pairAppsItem, context);
        notifyAppExecution();
        clearOverlayAppsInfo();
    }

    public final void executeShortcutItem(um.f fVar, View view, ShortcutItem shortcutItem, int i6) {
        k.m(fVar, "executeShortcutApps");
        k.m(view, "view");
        k.m(shortcutItem, "appItem");
        LogTagBuildersKt.info(this, "execute shortcut item from OverlayApps");
        fVar.invoke(view, shortcutItem, Integer.valueOf(i6));
        notifyAppExecution();
        clearOverlayAppsInfo();
    }

    public final MutableSharedFlow<n> getAppExecuteNotifyFlow() {
        return appExecuteNotifyFlow;
    }

    public final MutableSharedFlow<f> getAppExecuteRequestFlow() {
        return appExecuteRequestFlow;
    }

    public final int getMode() {
        return fromMode;
    }

    public final MutableSharedFlow<SaLoggingInfo> getSendSaLoggingFlow() {
        return sendSaLoggingFlow;
    }

    public final MutableSharedFlow<Integer> getSyncFolderUnlockFlow() {
        return syncFolderUnlockFlow;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final void notifyCloseOverlayApps(CoroutineScope coroutineScope, HoneySharedData honeySharedData) {
        k.m(coroutineScope, "scope");
        k.m(honeySharedData, "honeySharedData");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new C01411(honeySharedData, null), 3, null);
    }

    public final void notifyFolderUnlock(int i6) {
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01421(i6, null), 3, null);
        }
    }

    public final void notifyVisibleOverlayApps(CoroutineScope coroutineScope, HoneySharedData honeySharedData, int i6) {
        k.m(coroutineScope, "scope");
        k.m(honeySharedData, "honeySharedData");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new C01431(honeySharedData, i6, null), 3, null);
    }

    public final void putExtraForDnDSaLogging(Intent intent) {
        k.m(intent, "intent");
        int i6 = fromModeForSaLogging;
        if (i6 == 0) {
            IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_TASK_BAR);
        } else {
            if (i6 != 1) {
                return;
            }
            IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_APPS_EDGE);
        }
    }

    public final void sendSaLoggingForDragAndDrop(AppItem appItem, int i6) {
        k.m(appItem, "appItem");
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01451(appItem, i6, null), 3, null);
    }

    public final void sendSaLoggingForTapFolder() {
        if (fromModeForSaLogging != 0) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01461(null), 3, null);
    }

    public final void sendSaLoggingForTapSearchBar() {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new C01471(null), 3, null);
    }

    public final void setModeForSaLogging(int i6) {
        fromModeForSaLogging = i6;
    }

    public final void setUpOverlayAppsInfo(Context context, int i6, int i10) {
        k.m(context, "context");
        fromMode = i6;
        focusedTaskId = i10;
        if (isSaLoggingNeeded()) {
            sendSaLoggingForOpenAllApps(context);
        }
    }

    public final void show(Context context, View view, int[] iArr, int i6, int i10) {
        k.m(context, "context");
        k.m(view, "view");
        k.m(iArr, "buttonPosition");
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            Trace.beginAsyncSection("[HS] OpenOverlayApps", 0);
        }
        fromMode = i6;
        fromModeForSaLogging = i6;
        focusedTaskId = i10;
        Intent intent = new Intent();
        intent.setClassName(context.getPackageName(), SERVICE_OVERLAY_APPS);
        if (fromMode == 1) {
            intent.putExtra(EXTRA_BUTTON_POS, iArr);
        } else {
            intent.putExtra(EXTRA_BUTTON_POS, INSTANCE.getButtonPosition(view));
        }
        intent.putExtra(EXTRA_LAUNCH_TASK_ID, focusedTaskId);
        intent.putExtra(EXTRA_BUTTON_SIZE, INSTANCE.getButtonSize(view));
        intent.putExtra(EXTRA_MODE, i6);
        try {
            context.startService(intent);
        } catch (RuntimeException e3) {
            if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                Trace.endAsyncSection("[HS] OpenOverlayApps", 0);
            }
            LogTagBuildersKt.errorInfo(this, "failed to startService() " + e3);
        }
    }

    public final void showToastInKeyGuardState(Context context) {
        k.m(context, "context");
        String string = context.getString(R.string.not_support_multiwindow);
        k.l(string, "context.getString(R.stri….not_support_multiwindow)");
        String str = String.format(string, Arrays.copyOf(new Object[]{context.getString(R.string.lockscreen)}, 1));
        k.l(str, "format(format, *args)");
        Toast.makeText(context, str, 0).show();
    }
}
