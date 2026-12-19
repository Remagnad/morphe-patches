package com.honeyspace.ui.common.intelligentPlatform;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import androidx.emoji2.text.l;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gg.b;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import nm.o;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class IntelligentPlatformManager implements LogTag {
    private final Context context;
    private final CoroutineDispatcher defaultDispatcher;
    private final CoroutineScope scope;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeAllWidgetFocus$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeAllWidgetFocus$1", f = "IntelligentPlatformManager.kt", i = {}, l = {84}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ List<Integer> $ids;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeAllWidgetFocus$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeAllWidgetFocus$1$1", f = "IntelligentPlatformManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00561 extends SuspendLambda implements e {
            final /* synthetic */ List<Integer> $ids;
            int label;
            final /* synthetic */ IntelligentPlatformManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00561(List<Integer> list, IntelligentPlatformManager intelligentPlatformManager, Continuation<? super C00561> continuation) {
                super(2, continuation);
                this.$ids = list;
                this.this$0 = intelligentPlatformManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00561(this.$ids, this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                List<Integer> list = this.$ids;
                IntelligentPlatformManager intelligentPlatformManager = this.this$0;
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    intelligentPlatformManager.subscribeWidgetFocus(((Number) it.next()).intValue());
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00561) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(List<Integer> list, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$ids = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return IntelligentPlatformManager.this.new AnonymousClass1(this.$ids, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                CoroutineDispatcher coroutineDispatcher = IntelligentPlatformManager.this.defaultDispatcher;
                C00561 c00561 = new C00561(this.$ids, IntelligentPlatformManager.this, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, c00561, this) == coroutine_suspended) {
                    return coroutine_suspended;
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

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeWidgetFocus$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeWidgetFocus$1", f = "IntelligentPlatformManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02681 extends SuspendLambda implements e {
        final /* synthetic */ int $stackedWidgetId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02681(int i6, Continuation<? super C02681> continuation) {
            super(2, continuation);
            this.$stackedWidgetId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return IntelligentPlatformManager.this.new C02681(this.$stackedWidgetId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            LogTagBuildersKt.info(IntelligentPlatformManager.this, "subscribeWidgetFocus() id: " + this.$stackedWidgetId);
            gg.a widgetRotation = IntelligentPlatformManager.this.getWidgetRotation();
            if (widgetRotation != null) {
                Boxing.boxBoolean(IntelligentPlatformManager.this.subscribeWidgetFocus(widgetRotation, this.$stackedWidgetId));
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02681) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeAllWidgetFocus$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeAllWidgetFocus$1", f = "IntelligentPlatformManager.kt", i = {}, l = {101}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02691 extends SuspendLambda implements e {
        final /* synthetic */ List<Integer> $ids;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeAllWidgetFocus$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeAllWidgetFocus$1$1", f = "IntelligentPlatformManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00571 extends SuspendLambda implements e {
            final /* synthetic */ List<Integer> $ids;
            int label;
            final /* synthetic */ IntelligentPlatformManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00571(List<Integer> list, IntelligentPlatformManager intelligentPlatformManager, Continuation<? super C00571> continuation) {
                super(2, continuation);
                this.$ids = list;
                this.this$0 = intelligentPlatformManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00571(this.$ids, this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                List<Integer> list = this.$ids;
                IntelligentPlatformManager intelligentPlatformManager = this.this$0;
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    intelligentPlatformManager.unsubscribeWidgetFocus(((Number) it.next()).intValue());
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00571) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02691(List<Integer> list, Continuation<? super C02691> continuation) {
            super(2, continuation);
            this.$ids = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return IntelligentPlatformManager.this.new C02691(this.$ids, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                CoroutineDispatcher coroutineDispatcher = IntelligentPlatformManager.this.defaultDispatcher;
                C00571 c00571 = new C00571(this.$ids, IntelligentPlatformManager.this, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, c00571, this) == coroutine_suspended) {
                    return coroutine_suspended;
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
            return ((C02691) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeWidgetFocus$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$unsubscribeWidgetFocus$1", f = "IntelligentPlatformManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02701 extends SuspendLambda implements e {
        final /* synthetic */ int $stackedWidgetId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02701(int i6, Continuation<? super C02701> continuation) {
            super(2, continuation);
            this.$stackedWidgetId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return IntelligentPlatformManager.this.new C02701(this.$stackedWidgetId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            LogTagBuildersKt.info(IntelligentPlatformManager.this, "unsubscribeWidgetFocus() id: " + this.$stackedWidgetId);
            gg.a widgetRotation = IntelligentPlatformManager.this.getWidgetRotation();
            if (widgetRotation != null) {
                Boxing.boxBoolean(((b) widgetRotation).c(this.$stackedWidgetId));
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02701) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public IntelligentPlatformManager(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "defaultDispatcher");
        this.context = context;
        this.scope = coroutineScope;
        this.defaultDispatcher = coroutineDispatcher;
        this.tag = "IntelligentPlatformManager";
    }

    private final Intent getTriggerIntent() {
        Intent intent = new Intent(IntelligenceEventContract.ACTION_IP_ROTATE_EVENT);
        intent.setClass(this.context, IntelligenceEventReceiver.class);
        return intent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final gg.a getWidgetRotation() {
        gg.a aVar = (gg.a) yf.a.f26112d.G(this.context).f26115b.getValue();
        if (aVar == null) {
            LogTagBuildersKt.info(this, "DeepSky.getWidgetRotation is null");
        }
        return aVar;
    }

    public final void disableAndUnsubscribeWidgetFocus(int i6) {
        LogTagBuildersKt.info(this, "disableAndUnsubscribeWidgetFocus() id: " + i6);
        gg.a widgetRotation = getWidgetRotation();
        if (widgetRotation != null) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new IntelligentPlatformManager$disableAndUnsubscribeWidgetFocus$1$1(this, widgetRotation, i6, null), 3, null);
        }
    }

    public final void enableAndSubscribeWidgetFocus(int i6, ArrayList<ComponentName> arrayList) {
        gg.a widgetRotation;
        LogTagBuildersKt.info(this, "enableAndSubscribeWidgetFocus() id: " + i6 + ", componentNames: " + arrayList);
        if (arrayList == null || (widgetRotation = getWidgetRotation()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1(this, widgetRotation, i6, arrayList, null), 3, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void sendFeedbackClickWidget(ComponentName componentName) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        try {
            LogTagBuildersKt.info(this, "sendFeedbackClickWidget() componentName: " + componentName);
            cg.a aVar = (cg.a) yf.a.f26112d.G(this.context).f26116c.getValue();
            if (aVar != null) {
                cg.b bVar = (cg.b) aVar;
                bVar.f4604b.execute(new l(bVar, componentName, 6, ag.b.POSITIVE_IMPLICIT));
            }
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "sendFeedbackClickWidget : DeepSky error");
        }
    }

    public final void sendFeedbackSwipeWidget(int i6, ComponentName componentName) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        try {
            LogTagBuildersKt.info(this, "sendFeedbackSwipeWidget() stackedWidgetId: " + i6 + ", componentName: " + componentName);
            cg.a aVar = (cg.a) yf.a.f26112d.G(this.context).f26116c.getValue();
            if (aVar != null) {
                cg.b bVar = (cg.b) aVar;
                bVar.f4604b.execute(new t2.a(bVar, i6, componentName, 2));
            }
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "sendFeedbackSwipeWidget : DeepSky error");
        }
    }

    public final void subscribeAllWidgetFocus(List<Integer> list) {
        k.m(list, "ids");
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(list, null), 3, null);
    }

    public final void subscribeWidgetFocus(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02681(i6, null), 3, null);
    }

    public final void syncNonActiveAutoRotation(List<Integer> list) {
        k.m(list, "autoRotationInstanceIds");
        LogTagBuildersKt.info(this, "syncNonActiveAutoRotation()");
        gg.a widgetRotation = getWidgetRotation();
        if (widgetRotation != null) {
            StringBuilder sb2 = new StringBuilder("syncNonActiveAutoRotation() stackedWidget : ");
            sb2.append(list);
            b bVar = (b) widgetRotation;
            Log.i("WidgetRotationImpl", "getEnabledIdList");
            bVar.f12211b.getClass();
            Bundle bundleB = ((zf.b) bVar.f12210a).b(new Bundle(), "getEnabledWidgetFocusIdList");
            Iterable integerArrayList = bundleB == null ? null : bundleB.getIntegerArrayList("result_widget_focus");
            if (integerArrayList == null) {
                integerArrayList = o.f18313e;
            }
            sb2.append(" widgetRotation : ");
            sb2.append(integerArrayList);
            String string = sb2.toString();
            k.l(string, "debugString.toString()");
            LogTagBuildersKt.info(this, string);
            ArrayList arrayList = new ArrayList();
            for (Object obj : integerArrayList) {
                if (!list.contains(Integer.valueOf(((Number) obj).intValue()))) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                bVar.a(((Number) it.next()).intValue());
            }
        }
    }

    public final void unsubscribeAllWidgetFocus(List<Integer> list) {
        k.m(list, "ids");
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02691(list, null), 3, null);
    }

    public final void unsubscribeWidgetFocus(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02701(i6, null), 3, null);
    }

    public final void updateWidgetFocus(int i6, ArrayList<ComponentName> arrayList) {
        gg.a widgetRotation;
        LogTagBuildersKt.info(this, "updateWidgetFocus() id: " + i6 + ", componentNames: " + arrayList);
        if (arrayList == null || (widgetRotation = getWidgetRotation()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new IntelligentPlatformManager$updateWidgetFocus$1$1(this, widgetRotation, i6, arrayList, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean subscribeWidgetFocus(gg.a aVar, int i6) {
        PendingIntent broadcast = PendingIntent.getBroadcast(this.context, i6, getTriggerIntent(), 167772160);
        k.l(broadcast, "getBroadcast(\n          …ATE_CURRENT\n            )");
        b bVar = (b) aVar;
        bVar.getClass();
        Log.i("WidgetRotationImpl", k.U(Integer.valueOf(i6), "subscribeWidgetFocus "));
        bVar.f12211b.getClass();
        Bundle bundle = new Bundle();
        bundle.putInt("smartWidgetIdKey", i6);
        bundle.putParcelable("pendingIntentKey", broadcast);
        Bundle bundleB = ((zf.b) bVar.f12210a).b(bundle, "subscribeWidgetFocus");
        if (bundleB == null) {
            return false;
        }
        return bundleB.getBoolean("result_widget_focus");
    }
}
