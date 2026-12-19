package com.honeyspace.ui.common.intelligentPlatform;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.DoAutoRotationEventData;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import java.util.ArrayList;
import java.util.Set;
import java.util.stream.Collectors;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.d;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class IntelligenceEventReceiver extends Hilt_IntelligenceEventReceiver implements LogTag {
    private static final String APP_WIDGET_COMPONENT_FLATTEN = "appWidgetComponentFlatten";
    private static final String APP_WIDGET_COMPONENT_NAME = "appWidgetComponentName";
    public static final Companion Companion = new Companion(null);
    private static final String DURATION = "duration";
    private static final String STACK_ID = "stackId";
    private static final String TIME = "time";
    private static final String VISIBILITY = "visibility";

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private final String tag = "IntelligenceEventReceiver";
    private final d honeySpaceScope$delegate = k.G(new IntelligenceEventReceiver$honeySpaceScope$2(this));
    private final d honeySharedData$delegate = k.G(new IntelligenceEventReceiver$honeySharedData$2(this));

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligenceEventReceiver$updateRotateEventTrigger$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligenceEventReceiver$updateRotateEventTrigger$1", f = "IntelligenceEventReceiver.kt", i = {}, l = {135}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ ComponentName $componentName;
        final /* synthetic */ long $duration;
        final /* synthetic */ boolean $isVisible;
        final /* synthetic */ int $stackedWidgetId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, ComponentName componentName, long j10, boolean z2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$stackedWidgetId = i6;
            this.$componentName = componentName;
            this.$duration = j10;
            this.$isVisible = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return IntelligenceEventReceiver.this.new AnonymousClass1(this.$stackedWidgetId, this.$componentName, this.$duration, this.$isVisible, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(IntelligenceEventReceiver.this.getHoneySharedData(), "DoAutoRotation");
                if (event != null) {
                    DoAutoRotationEventData doAutoRotationEventData = new DoAutoRotationEventData(this.$stackedWidgetId, this.$componentName, this.$duration, this.$isVisible);
                    this.label = 1;
                    if (event.emit(doAutoRotationEventData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    private final WidgetRotationData createWidgetRotationData(Intent intent) {
        Object parcelableExtra = intent.getParcelableExtra(APP_WIDGET_COMPONENT_NAME, ComponentName.class);
        String stringExtra = intent.getStringExtra(APP_WIDGET_COMPONENT_FLATTEN);
        if (stringExtra != null) {
            parcelableExtra = ComponentName.unflattenFromString(stringExtra);
        }
        logBundle(intent.getExtras());
        return new WidgetRotationData(intent.getIntExtra(STACK_ID, -1), (ComponentName) parcelableExtra, intent.getBooleanExtra(VISIBILITY, false), intent.getLongExtra(DURATION, 0L), intent.getLongExtra(TIME, 0L));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.honeySharedData$delegate.getValue();
    }

    private final CoroutineScope getHoneySpaceScope() {
        return (CoroutineScope) this.honeySpaceScope$delegate.getValue();
    }

    private final void logBundle(Bundle bundle) {
        if (bundle == null) {
            LogTagBuildersKt.info(this, "logBundle: null extra");
            return;
        }
        Set<String> setKeySet = bundle.keySet();
        k.l(setKeySet, "extras.keySet()");
        ArrayList arrayList = new ArrayList(cn.n.u0(setKeySet, 10));
        for (String str : setKeySet) {
            arrayList.add(str + "=" + bundle.get(str));
        }
        LogTagBuildersKt.info(this, "logBundle: " + ((String) arrayList.stream().collect(Collectors.joining(",", "[", "]"))));
    }

    private final void updateRotateEventTrigger(Context context, WidgetRotationData widgetRotationData) {
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            Toast.makeText(context, "Rotate- " + widgetRotationData.getComponentName(), 0).show();
        }
        int stackedWidgetId = widgetRotationData.getStackedWidgetId();
        ComponentName componentName = widgetRotationData.getComponentName();
        long duration = widgetRotationData.getDuration();
        boolean visibility = widgetRotationData.getVisibility();
        long time = widgetRotationData.getTime();
        if (stackedWidgetId < 0 || componentName == null) {
            LogTagBuildersKt.info(this, "updateRotateEventTrigger: invalid component");
            return;
        }
        LogTagBuildersKt.info(this, "updateRotateEventTrigger() id: " + stackedWidgetId + ", componentName: " + componentName + ", duration: " + duration + ", isVisible: " + visibility + ", time: " + time);
        try {
            BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new AnonymousClass1(stackedWidgetId, componentName, duration, visibility, null), 3, null);
        } catch (NullPointerException e3) {
            LogTagBuildersKt.info(this, e3.toString());
        }
    }

    private final void updateTimeExpiredEventTrigger(Context context) {
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getGeneratedComponentManager() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        k.Z("generatedComponentManager");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.intelligentPlatform.Hilt_IntelligenceEventReceiver, android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        super.onReceive(context, intent);
        LogTagBuildersKt.info(this, "onReceive() intent: " + intent + ", context: " + context);
        if (context == null || intent == null) {
            return;
        }
        String action = intent.getAction();
        if (k.d(action, IntelligenceEventContract.ACTION_IP_ROTATE_EVENT)) {
            updateRotateEventTrigger(context, createWidgetRotationData(intent));
        } else if (k.d(action, IntelligenceEventContract.ACTION_TIME_EXPIRED)) {
            updateTimeExpiredEventTrigger(context);
        }
    }

    public final void setGeneratedComponentManager(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        k.m(honeyGeneratedComponentManager, "<set-?>");
        this.generatedComponentManager = honeyGeneratedComponentManager;
    }
}
