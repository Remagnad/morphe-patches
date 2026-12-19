package com.honeyspace.gesture.repository.systemui;

import bn.o;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import gi.k;
import java.util.regex.Pattern;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;
import xm.b;
import xm.d;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class SystemUiRepository implements LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private final d _assistantAvailable$delegate;
    private final d _spayWidth$delegate;
    private final d _systemUiFlags$delegate;
    private final OverviewEventSource overviewEventSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.systemui.SystemUiRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.systemui.SystemUiRepository$1", f = "SystemUiRepository.kt", i = {}, l = {45}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SystemUiRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<OverviewEvent> overviewEvent = SystemUiRepository.this.overviewEventSource.getOverviewEvent();
                final SystemUiRepository systemUiRepository = SystemUiRepository.this;
                FlowCollector<? super OverviewEvent> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.systemui.SystemUiRepository.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((OverviewEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(OverviewEvent overviewEvent2, Continuation<? super n> continuation) {
                        if (overviewEvent2 instanceof OverviewEvent.SystemUiStateChanged) {
                            systemUiRepository.set_systemUiFlags(((OverviewEvent.SystemUiStateChanged) overviewEvent2).getStateFlags());
                        } else if (overviewEvent2 instanceof OverviewEvent.AssistantAvailable) {
                            systemUiRepository.set_assistantAvailable(((OverviewEvent.AssistantAvailable) overviewEvent2).getAvailable());
                        } else if (overviewEvent2 instanceof OverviewEvent.NotifyPayInfo) {
                            OverviewEvent.NotifyPayInfo notifyPayInfo = (OverviewEvent.NotifyPayInfo) overviewEvent2;
                            systemUiRepository.set_spayWidth(notifyPayInfo.isShowing() ? notifyPayInfo.getWidth() : 0);
                        }
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (overviewEvent.collect(flowCollector, this) == coroutine_suspended) {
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

    static {
        m mVar = new m(SystemUiRepository.class, "_systemUiFlags", "get_systemUiFlags()J");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{mVar, new m(SystemUiRepository.class, "_assistantAvailable", "get_assistantAvailable()Z"), new m(SystemUiRepository.class, "_spayWidth", "get_spayWidth()I")};
    }

    @Inject
    public SystemUiRepository(CoroutineScope coroutineScope, OverviewEventSource overviewEventSource) {
        k.m(coroutineScope, "scope");
        k.m(overviewEventSource, "overviewEventSource");
        this.overviewEventSource = overviewEventSource;
        this.tag = "SystemUiRepository";
        final long j10 = 0L;
        this._systemUiFlags$delegate = new b(j10) { // from class: com.honeyspace.gesture.repository.systemui.SystemUiRepository$special$$inlined$observable$1
            @Override // xm.b
            public void afterChange(o oVar, Long l10, Long l11) {
                k.m(oVar, "property");
                long jLongValue = l11.longValue();
                l10.longValue();
                SystemUiRepository systemUiRepository = this;
                LogTagBuildersKt.info(systemUiRepository, "systemUiFlags: " + systemUiRepository.asStateString(jLongValue));
            }
        };
        final Boolean bool = Boolean.FALSE;
        this._assistantAvailable$delegate = new b(bool) { // from class: com.honeyspace.gesture.repository.systemui.SystemUiRepository$special$$inlined$observable$2
            @Override // xm.b
            public void afterChange(o oVar, Boolean bool2, Boolean bool3) {
                k.m(oVar, "property");
                boolean zBooleanValue = bool3.booleanValue();
                bool2.booleanValue();
                LogTagBuildersKt.info(this, "assistantAvailable = " + zBooleanValue);
            }
        };
        final int i6 = 0;
        this._spayWidth$delegate = new b(i6) { // from class: com.honeyspace.gesture.repository.systemui.SystemUiRepository$special$$inlined$observable$3
            @Override // xm.b
            public void afterChange(o oVar, Integer num, Integer num2) {
                k.m(oVar, "property");
                int iIntValue = num2.intValue();
                num.intValue();
                LogTagBuildersKt.info(this, "_spayWidth = " + iIntValue);
            }
        };
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String asStateString(long j10) {
        String systemUiStateString = QuickStepContract.getSystemUiStateString(j10);
        k.l(systemUiStateString, "getSystemUiStateString(this)");
        Pattern patternCompile = Pattern.compile("\\|+");
        k.l(patternCompile, "compile(pattern)");
        String strReplaceAll = patternCompile.matcher(systemUiStateString).replaceAll("|");
        k.l(strReplaceAll, "nativePattern.matcher(in…).replaceAll(replacement)");
        return strReplaceAll;
    }

    private final boolean get_assistantAvailable() {
        return ((Boolean) this._assistantAvailable$delegate.getValue(this, $$delegatedProperties[1])).booleanValue();
    }

    private final int get_spayWidth() {
        return ((Number) this._spayWidth$delegate.getValue(this, $$delegatedProperties[2])).intValue();
    }

    private final long get_systemUiFlags() {
        return ((Number) this._systemUiFlags$delegate.getValue(this, $$delegatedProperties[0])).longValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void set_assistantAvailable(boolean z2) {
        this._assistantAvailable$delegate.setValue(this, $$delegatedProperties[1], Boolean.valueOf(z2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void set_spayWidth(int i6) {
        this._spayWidth$delegate.setValue(this, $$delegatedProperties[2], Integer.valueOf(i6));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void set_systemUiFlags(long j10) {
        this._systemUiFlags$delegate.setValue(this, $$delegatedProperties[0], Long.valueOf(j10));
    }

    public final boolean getAssistantAvailable() {
        return get_assistantAvailable();
    }

    public final int getSpayWidth() {
        return get_spayWidth();
    }

    public final long getSystemUiFlags() {
        return get_systemUiFlags();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
