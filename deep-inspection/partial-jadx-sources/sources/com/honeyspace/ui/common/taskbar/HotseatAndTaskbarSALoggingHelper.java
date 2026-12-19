package com.honeyspace.ui.common.taskbar;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.time.LocalDateTime;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class HotseatAndTaskbarSALoggingHelper implements LogTag {
    private final Context applicationContext;
    private final CoroutineScope honeySpaceScope;
    private a insertHotseatLogging;
    private a insertTaskbarLogging;
    private final CoroutineDispatcher ioDispatcher;
    private final StateFlow<String> naviTypeHotseatRecent;
    private final StateFlow<Integer> recentAppsInTaskbar;
    private final SALogging saLogging;
    private final StateFlow<Integer> showHideTaskbar;
    private final String tag;
    private final StateFlow<Integer> taskbarOnOffAndStyle;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[NaviMode.values().length];
            try {
                iArr[NaviMode.NO_BUTTON.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[NaviMode.S_GESTURE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$startHotseat$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$startHotseat$1", f = "HotseatAndTaskbarSALoggingHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = HotseatAndTaskbarSALoggingHelper.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            a aVar;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            LocalDateTime localDateTime = (LocalDateTime) this.L$0;
            n nVar = n.f17980a;
            if (localDateTime != null && (aVar = HotseatAndTaskbarSALoggingHelper.this.insertHotseatLogging) != null) {
                aVar.mo181invoke();
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(LocalDateTime localDateTime, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(localDateTime, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$startTaskBar$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$startTaskBar$1", f = "HotseatAndTaskbarSALoggingHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03111 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public C03111(Continuation<? super C03111> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C03111 c03111 = HotseatAndTaskbarSALoggingHelper.this.new C03111(continuation);
            c03111.L$0 = obj;
            return c03111;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            LocalDateTime localDateTime = (LocalDateTime) this.L$0;
            n nVar = n.f17980a;
            if (localDateTime == null) {
                return nVar;
            }
            HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper = HotseatAndTaskbarSALoggingHelper.this;
            HotseatAndTaskbarSALoggingHelper.insertStatusLog$default(hotseatAndTaskbarSALoggingHelper, SALogging.Constants.Status.TASKBAR_ON_OFF, ((Number) hotseatAndTaskbarSALoggingHelper.taskbarOnOffAndStyle.getValue()).intValue(), null, 4, null);
            HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper2 = HotseatAndTaskbarSALoggingHelper.this;
            HotseatAndTaskbarSALoggingHelper.insertStatusLog$default(hotseatAndTaskbarSALoggingHelper2, SALogging.Constants.Status.SHOW_HIDE_TASKBAR, ((Number) hotseatAndTaskbarSALoggingHelper2.showHideTaskbar.getValue()).intValue(), null, 4, null);
            HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper3 = HotseatAndTaskbarSALoggingHelper.this;
            HotseatAndTaskbarSALoggingHelper.insertStatusLog$default(hotseatAndTaskbarSALoggingHelper3, SALogging.Constants.Status.RECENT_APPS_IN_TASKBAR, ((Number) hotseatAndTaskbarSALoggingHelper3.recentAppsInTaskbar.getValue()).intValue(), null, 4, null);
            HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper4 = HotseatAndTaskbarSALoggingHelper.this;
            hotseatAndTaskbarSALoggingHelper4.insertStatusLog(SALogging.Constants.Status.NAVI_TYPE_HOTSEAT_RECENT_MAX, -1, (String) hotseatAndTaskbarSALoggingHelper4.naviTypeHotseatRecent.getValue());
            a aVar = HotseatAndTaskbarSALoggingHelper.this.insertTaskbarLogging;
            if (aVar != null) {
                aVar.mo181invoke();
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(LocalDateTime localDateTime, Continuation<? super n> continuation) {
            return ((C03111) create(localDateTime, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public HotseatAndTaskbarSALoggingHelper(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, SALogging sALogging, GlobalSettingsDataSource globalSettingsDataSource, HoneySharedData honeySharedData, NavigationModeSource navigationModeSource) {
        k.m(context, "applicationContext");
        k.m(coroutineScope, "honeySpaceScope");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(sALogging, "saLogging");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(honeySharedData, "honeySharedData");
        k.m(navigationModeSource, "navigationModeSource");
        this.applicationContext = context;
        this.honeySpaceScope = coroutineScope;
        this.ioDispatcher = coroutineDispatcher;
        this.saLogging = sALogging;
        this.tag = "TaskbarSALoggingHelper";
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        StateFlow stateFlow = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED());
        StateFlow stateFlow2 = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_TYPE());
        StateFlow<NaviMode> mode = navigationModeSource.getMode();
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "WideNavi");
        k.j(state);
        Flow flowFlowOn = FlowKt.flowOn(FlowKt.combine(stateFlow, stateFlow2, mode, state, new HotseatAndTaskbarSALoggingHelper$taskbarOnOffAndStyle$1(this, null)), coroutineDispatcher);
        SharingStarted.Companion companion = SharingStarted.Companion;
        this.taskbarOnOffAndStyle = FlowKt.stateIn(flowFlowOn, coroutineScope, companion.getEagerly(), -1);
        StateFlow stateFlow3 = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED());
        StateFlow stateFlow4 = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_TYPE());
        StateFlow stateFlow5 = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_HIDE_ON_HOLD_ENABLED());
        StateFlow<NaviMode> mode2 = navigationModeSource.getMode();
        MutableStateFlow state2 = HoneySharedDataKt.getState(honeySharedData, "IsTaskbarStashed");
        k.j(state2);
        this.showHideTaskbar = FlowKt.stateIn(FlowKt.flowOn(FlowKt.combine(stateFlow3, stateFlow4, stateFlow5, mode2, state2, new HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1(this, null)), coroutineDispatcher), coroutineScope, companion.getEagerly(), -1);
        this.recentAppsInTaskbar = FlowKt.stateIn(FlowKt.flowOn(FlowKt.combine(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED()), globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_RECENT_ENABLED()), globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_MAX_RECENT_COUNT()), new HotseatAndTaskbarSALoggingHelper$recentAppsInTaskbar$1(this, null)), coroutineDispatcher), coroutineScope, companion.getEagerly(), -1);
        StateFlow<NaviMode> mode3 = navigationModeSource.getMode();
        MutableStateFlow state3 = HoneySharedDataKt.getState(honeySharedData, "HotseatCount");
        k.j(state3);
        this.naviTypeHotseatRecent = FlowKt.stateIn(FlowKt.flowOn(FlowKt.combine(mode3, state3, globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_RECENT_ENABLED()), globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_MAX_RECENT_COUNT()), globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED()), new HotseatAndTaskbarSALoggingHelper$naviTypeHotseatRecent$1(this, null)), coroutineDispatcher), coroutineScope, companion.getEagerly(), "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getSynthesizeValue(NaviMode naviMode, int i6, Integer num, Integer num2, Integer num3) {
        StringBuilder sb2 = new StringBuilder();
        int i10 = WhenMappings.$EnumSwitchMapping$0[naviMode.ordinal()];
        if (i10 == 1 || i10 == 2) {
            sb2.append("G_");
        } else {
            sb2.append("B_");
        }
        sb2.append(i6);
        sb2.append("_");
        if (num != null && num.intValue() == 1) {
            sb2.append(num2);
            sb2.append("_");
        } else {
            sb2.append("0_");
        }
        if (num3 != null && num3.intValue() == 1) {
            sb2.append("ON");
        } else {
            sb2.append("OFF");
        }
        String string = sb2.toString();
        k.l(string, "status.toString()");
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getTaskbarOnOffValue(Integer num, Integer num2, NaviMode naviMode, int i6) {
        if (num == null || num.intValue() != 1) {
            int i10 = WhenMappings.$EnumSwitchMapping$0[naviMode.ordinal()];
            if (i10 != 1) {
                return i10 != 2 ? 1 : 3;
            }
            return 2;
        }
        int i11 = WhenMappings.$EnumSwitchMapping$0[naviMode.ordinal()];
        if (i11 == 1) {
            return (num2 != null && num2.intValue() == 1) ? 5 : 9;
        }
        if (i11 != 2) {
            return i6 == 0 ? 7 : 8;
        }
        return (num2 != null && num2.intValue() == 1) ? 6 : 10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getTaskbarRecentValue(Integer num, Integer num2, Integer num3) {
        if (num != null && num.intValue() == 0) {
            return 3;
        }
        if (num2 != null && num2.intValue() == 0) {
            return 2;
        }
        if (num3 != null && num3.intValue() == 3) {
            return 4;
        }
        return (num3 != null && num3.intValue() == 4) ? 5 : 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getTaskbarShowHideValue(Integer num, Integer num2, Integer num3, NaviMode naviMode, boolean z2) {
        if (num != null && num.intValue() == 0) {
            return 3;
        }
        if (naviMode != NaviMode.NO_BUTTON && naviMode != NaviMode.S_GESTURE) {
            return 3;
        }
        if (num2 != null && num2.intValue() == 0) {
            return 3;
        }
        if (num3 != null && num3.intValue() == 0) {
            return 4;
        }
        return z2 ? 2 : 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void insertStatusLog(String str, int i6, String str2) {
        SALogging.insertStatusLog$default(this.saLogging, this.applicationContext, str, i6, str2, false, 16, null);
    }

    public static /* synthetic */ void insertStatusLog$default(HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, String str, int i6, String str2, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        if ((i10 & 4) != 0) {
            str2 = "";
        }
        hotseatAndTaskbarSALoggingHelper.insertStatusLog(str, i6, str2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setup(a aVar, a aVar2) {
        k.m(aVar, "insertTaskbarLogging");
        k.m(aVar2, "insertHotseatLogging");
        this.insertTaskbarLogging = aVar;
        this.insertHotseatLogging = aVar2;
    }

    public final void startHotseat() {
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(this.saLogging.getStatusLoggingEvent(), new AnonymousClass1(null)), this.ioDispatcher), this.honeySpaceScope);
    }

    public final void startTaskBar() {
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(this.saLogging.getStatusLoggingEvent(), new C03111(null)), this.ioDispatcher), this.honeySpaceScope);
    }
}
