package com.honeyspace.ui.common;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class SPayHandler implements LogTag {
    private static final String ACTION_UPDATE_SPAY_HANDLER = "com.sec.android.app.launcher.intent.action.UPDATE_SPAY_HANDLER";
    public static final Companion Companion = new Companion(null);
    private static final String EXTRA_DEFAULT_PAGE_SPAY_HANDLER = "com.sec.android.app.launcher.intent.extra.CURRENT_DEFAULT_PAGE";
    private static final String EXTRA_UPDATE_SPAY_HANDLER = "com.sec.android.app.launcher.intent.extra.SPAY_HANDLER_STATE";
    private final Context context;
    private HoneyState currentHoneyState;
    private int currentIndex;
    private final CoroutineDispatcher defaultDispatcher;
    private int defaultIndex;
    private final HoneyScreenManager honeyScreenManager;
    private boolean lastCurrentDefaultPage;
    private boolean lastShow;
    private boolean paused;
    private final CoroutineScope scope;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.SPayHandler$updateSpayHandler$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.SPayHandler$updateSpayHandler$1", f = "SPayHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ boolean $currentDefaultPage;
        final /* synthetic */ boolean $show;
        final /* synthetic */ Intent $spayIntent;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Intent intent, boolean z2, boolean z3, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$spayIntent = intent;
            this.$show = z2;
            this.$currentDefaultPage = z3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SPayHandler.this.new AnonymousClass1(this.$spayIntent, this.$show, this.$currentDefaultPage, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            SPayHandler.this.context.sendBroadcast(this.$spayIntent);
            LogTagBuildersKt.info(SPayHandler.this, "updateSpayHandler, show = " + this.$show + ", defaultPage = " + this.$currentDefaultPage);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public SPayHandler(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, HoneyScreenManager honeyScreenManager) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(honeyScreenManager, "honeyScreenManager");
        this.context = context;
        this.scope = coroutineScope;
        this.defaultDispatcher = coroutineDispatcher;
        this.honeyScreenManager = honeyScreenManager;
        this.tag = "SPayHandler";
        this.defaultIndex = -1;
        this.currentIndex = -1;
        this.currentHoneyState = HomeScreen.Normal.INSTANCE;
    }

    private final boolean isCurrentDefaultPage() {
        return this.currentIndex == this.defaultIndex;
    }

    private final boolean isNormalState() {
        return k.d(this.currentHoneyState, HomeScreen.Normal.INSTANCE);
    }

    public static /* synthetic */ void updateSpayHandler$default(SPayHandler sPayHandler, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z3 = false;
        }
        sPayHandler.updateSpayHandler(z2, z3);
    }

    public final HoneyState getCurrentHoneyState() {
        return this.currentHoneyState;
    }

    public final int getCurrentIndex() {
        return this.currentIndex;
    }

    public final int getDefaultIndex() {
        return this.defaultIndex;
    }

    public final boolean getPaused() {
        return this.paused;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setCurrentHoneyState(HoneyState honeyState) {
        k.m(honeyState, "<set-?>");
        this.currentHoneyState = honeyState;
    }

    public final void setCurrentIndex(int i6) {
        this.currentIndex = i6;
    }

    public final void setDefaultIndex(int i6) {
        this.defaultIndex = i6;
    }

    public final void setPaused(boolean z2) {
        this.paused = z2;
    }

    public final void updateSpayHandler() {
        updateSpayHandler(!this.paused && HoneyScreen.Name.HOME == this.honeyScreenManager.getCurrentHoneyScreen(), isCurrentDefaultPage(), false);
    }

    public final void updateSpayHandler(boolean z2, boolean z3) {
        updateSpayHandler(z2, isCurrentDefaultPage(), z3);
    }

    private final void updateSpayHandler(boolean z2, boolean z3, boolean z9) {
        if (this.paused && !z9) {
            LogTagBuildersKt.info(this, "updateSpayHandler launcher activity is paused " + z2);
            return;
        }
        if (z2 && !isNormalState()) {
            LogTagBuildersKt.info(this, "CurrentStage is not Home, can't show spayHandler");
            return;
        }
        if (this.lastShow == z2 && this.lastCurrentDefaultPage == z3) {
            LogTagBuildersKt.info(this, "same state show=" + z2 + " currentDefaultPage=" + z3);
            return;
        }
        this.lastShow = z2;
        this.lastCurrentDefaultPage = z3;
        LogTagBuildersKt.info(this, "currentIndex : " + this.currentIndex + ", defaultIndex : " + this.defaultIndex);
        Intent intent = new Intent();
        intent.setAction(ACTION_UPDATE_SPAY_HANDLER);
        intent.putExtra(EXTRA_UPDATE_SPAY_HANDLER, z2);
        intent.putExtra(EXTRA_DEFAULT_PAGE_SPAY_HANDLER, z3);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.defaultDispatcher, null, new AnonymousClass1(intent, z2, z3, null), 2, null);
    }
}
