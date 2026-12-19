package com.honeyspace.ui.common.quickoption;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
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
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LocatedApp extends GlobalOption {
    private static final String APP_PICKER_ACTIVITY_NAME = "com.sec.android.app.launcher.apppicker.AppPickerActivity";
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory LOCATED_APP = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.LocatedApp$Companion$LOCATED_APP$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new LocatedApp(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            return (popupAnchorInfo.isSearchAppItem() && popupAnchorInfo.isMainLauncherApp()) || (popupAnchorInfo.isHiddenApp() && !popupAnchorInfo.isGameLauncherApp());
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

        public final GlobalOption.Factory getLOCATED_APP() {
            return LocatedApp.LOCATED_APP;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.LocatedApp$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.LocatedApp$onClick$1", f = "LocatedApp.kt", i = {}, l = {46, 53}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LocatedApp.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            long j10;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return nVar;
            }
            uh.a.l0(obj);
            if (!(LocatedApp.this.getItemInfo().getItemInfo() instanceof AppItem)) {
                return nVar;
            }
            if (LocatedApp.this.getItemInfo().isHiddenApp()) {
                LocatedApp.this.showAppPicker();
                j10 = 700;
            } else {
                j10 = 0;
            }
            this.label = 1;
            if (DelayKt.delay(j10, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            BaseItem itemInfo = LocatedApp.this.getItemInfo().getItemInfo();
            k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) itemInfo;
            LocateAppEventData locateAppEventData = new LocateAppEventData(appItem.getComponent().getComponentName(), appItem.getComponent().getUser());
            MutableSharedFlow event = HoneySharedDataKt.getEvent(LocatedApp.this.honeySharedData, "LocateApp");
            if (event != null) {
                this.label = 2;
                if (event.emit(locateAppEventData, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ LocatedApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAppPicker() {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.setComponent(new ComponentName(getContext(), APP_PICKER_ACTIVITY_NAME));
        intent.addFlags(268468224);
        AppPickerUtils.setFolderState$default(AppPickerUtils.INSTANCE, false, 0, null, false, 14, null);
        getContext().startActivity(intent);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        super.onClick(view);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(null), 3, null);
        getClose().mo181invoke();
    }

    private LocatedApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.quick_option_ic_located, R.string.quick_option_locate_app, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
    }
}
