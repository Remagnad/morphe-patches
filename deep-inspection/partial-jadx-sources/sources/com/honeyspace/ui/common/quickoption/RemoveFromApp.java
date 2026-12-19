package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class RemoveFromApp extends GlobalOption {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory REMOVE_FROM_APP = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.RemoveFromApp$Companion$REMOVE_FROM_APP$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new RemoveFromApp(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (popupAnchorInfo.isAppListItem() && popupAnchorInfo.isApplicationItem()) {
                BaseItem itemInfo = popupAnchorInfo.getItemInfo();
                k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                IconState value = ((AppItem) itemInfo).getIconState().getValue();
                if (value == IconState.SMARTSWITCH_RESTORED || value == IconState.SCLOUD_RESTORED || IconState.Companion.isDenyIconState(value)) {
                    return true;
                }
            }
            return false;
        }
    };
    private final HoneySharedData honeySharedData;
    private final CoroutineScope scope;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getREMOVE_FROM_APP() {
            return RemoveFromApp.REMOVE_FROM_APP;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.RemoveFromApp$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.RemoveFromApp$onClick$1", f = "RemoveFromApp.kt", i = {}, l = {36}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RemoveFromApp.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                RemoveFromApp.this.getClose().mo181invoke();
                MutableSharedFlow event = HoneySharedDataKt.getEvent(RemoveFromApp.this.honeySharedData, "RemoveFromApp");
                if (event != null) {
                    BaseItem itemInfo = RemoveFromApp.this.getItemInfo().getItemInfo();
                    this.label = 1;
                    if (event.emit(itemInfo, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ RemoveFromApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        super.onClick(view);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(null), 3, null);
    }

    private RemoveFromApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.quick_option_ic_remove, R.string.quick_option_remove_denylist_shortcut, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
    }
}
