package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.folderlock.FolderLockUtil;
import com.honeyspace.ui.common.folderlock.Lockable;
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
public final class FolderUnlock extends GlobalOption {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory FOLDER_UNLOCK = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.FolderUnlock$Companion$FOLDER_UNLOCK$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new FolderUnlock(context, popupAnchorInfo, honeyPot, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (!popupAnchorInfo.isFolderItem() || !FolderLockUtil.INSTANCE.isEnabled(context) || !popupAnchorInfo.isLocked()) {
                return false;
            }
            if (!popupAnchorInfo.isAppListItem()) {
                if (!(honeySpaceInfo != null && honeySpaceInfo.isHomeOnlySpace())) {
                    return false;
                }
            }
            return true;
        }
    };
    private static final String SA_LOGGING_DETAIL_VALUE = "10";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getFOLDER_UNLOCK() {
            return FolderUnlock.FOLDER_UNLOCK;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.FolderUnlock$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.FolderUnlock$onClick$1", f = "FolderUnlock.kt", i = {}, l = {33}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return FolderUnlock.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                PopupAnchorInfo itemInfo = FolderUnlock.this.getItemInfo();
                Lockable lockable = itemInfo instanceof Lockable ? (Lockable) itemInfo : null;
                if (lockable != null) {
                    this.label = 1;
                    if (lockable.unLock(this) == coroutine_suspended) {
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

    public /* synthetic */ FolderUnlock(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, f fVar) {
        this(context, popupAnchorInfo, honeyPot);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail(SA_LOGGING_DETAIL_VALUE);
        super.onClick(view);
        getClose().mo181invoke();
        BuildersKt__Builders_commonKt.launch$default(getHoneyPot().getHoneyPotScope(), null, null, new AnonymousClass1(null), 3, null);
    }

    private FolderUnlock(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot) {
        super(R.drawable.quick_ic_unlock, R.string.unlock, popupAnchorInfo, context, honeyPot);
    }
}
