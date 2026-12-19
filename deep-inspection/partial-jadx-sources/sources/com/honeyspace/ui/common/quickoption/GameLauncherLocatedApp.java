package com.honeyspace.ui.common.quickoption;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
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
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class GameLauncherLocatedApp extends GlobalOption {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory GAME_LAUNCHER_LOCATED_APP = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.GameLauncherLocatedApp$Companion$GAME_LAUNCHER_LOCATED_APP$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new GameLauncherLocatedApp(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            return popupAnchorInfo.isSearchAppItem() && popupAnchorInfo.isGameLauncherApp();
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

        public final GlobalOption.Factory getGAME_LAUNCHER_LOCATED_APP() {
            return GameLauncherLocatedApp.GAME_LAUNCHER_LOCATED_APP;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.GameLauncherLocatedApp$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.GameLauncherLocatedApp$onClick$1", f = "GameLauncherLocatedApp.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GameLauncherLocatedApp.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            if (HoneySharedDataKt.getEvent(GameLauncherLocatedApp.this.honeySharedData, "LocateApp") != null) {
                GameLauncherLocatedApp gameLauncherLocatedApp = GameLauncherLocatedApp.this;
                BaseItem itemInfo = gameLauncherLocatedApp.getItemInfo().getItemInfo();
                k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) itemInfo;
                Intent launchIntentForPackage = gameLauncherLocatedApp.getContext().getPackageManager().getLaunchIntentForPackage("com.samsung.android.game.gamehome");
                if (launchIntentForPackage != null) {
                    launchIntentForPackage.setComponent(new ComponentName("com.samsung.android.game.gamehome", "com.samsung.android.game.gamehome.main.MainActivity"));
                    launchIntentForPackage.addCategory("android.intent.category.LAUNCHER");
                    launchIntentForPackage.addFlags(268468224);
                    launchIntentForPackage.putExtra("GamePackageNameForGameHome", appItem.getComponent().getPackageName());
                    try {
                        gameLauncherLocatedApp.getContext().startActivity(launchIntentForPackage);
                    } catch (ActivityNotFoundException unused) {
                    }
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ GameLauncherLocatedApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        super.onClick(view);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(null), 3, null);
        getClose().mo181invoke();
    }

    private GameLauncherLocatedApp(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.quick_option_ic_located, R.string.quick_option_locate_app, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
    }
}
