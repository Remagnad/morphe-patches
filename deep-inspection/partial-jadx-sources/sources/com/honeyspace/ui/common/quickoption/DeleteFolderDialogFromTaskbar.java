package com.honeyspace.ui.common.quickoption;

import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.honeyspace.common.Rune;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DeleteFolderDialogFromTaskbar extends LinearLayout implements View.OnClickListener {
    private ConfigChecker configChecker;
    private final Context context;
    private final View deleteFolderPopUp;
    private final HoneyPot honeyPot;
    private final HoneySharedData honeySharedData;
    private final PopupAnchorInfo itemInfo;
    private final DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1 panelWindowConfigCallback;
    private final CoroutineScope scope;
    private final WindowManager windowManager;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.DeleteFolderDialogFromTaskbar$deleteFolderFromTaskbar$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.DeleteFolderDialogFromTaskbar$deleteFolderFromTaskbar$1", f = "DeleteFolderDialogFromTaskbar.kt", i = {}, l = {100}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DeleteFolderDialogFromTaskbar.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(DeleteFolderDialogFromTaskbar.this.honeySharedData, "RemoveFolder");
                if (event != null) {
                    BaseItem itemInfo = DeleteFolderDialogFromTaskbar.this.itemInfo.getItemInfo();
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

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r2v1, types: [com.honeyspace.ui.common.quickoption.DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1] */
    public DeleteFolderDialogFromTaskbar(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, View view, WindowManager windowManager) {
        super(context);
        k.m(context, "context");
        k.m(popupAnchorInfo, "itemInfo");
        k.m(honeyPot, "honeyPot");
        k.m(honeySharedData, "honeySharedData");
        k.m(coroutineScope, "scope");
        k.m(windowManager, "windowManager");
        this.context = context;
        this.itemInfo = popupAnchorInfo;
        this.honeyPot = honeyPot;
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
        this.deleteFolderPopUp = view;
        this.windowManager = windowManager;
        this.panelWindowConfigCallback = new ComponentCallbacks() { // from class: com.honeyspace.ui.common.quickoption.DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1
            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                k.m(configuration, "newConfig");
                ConfigChecker configChecker = this.this$0.configChecker;
                if (configChecker == null) {
                    k.Z("configChecker");
                    throw null;
                }
                if (configChecker.isDarkModeChanged(configuration)) {
                    this.this$0.closePopup();
                }
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closePopup() {
        View view = this.deleteFolderPopUp;
        if ((view != null ? view.getWindowToken() : null) != null) {
            this.windowManager.removeView(this.deleteFolderPopUp);
            this.context.unregisterComponentCallbacks(this.panelWindowConfigCallback);
        }
    }

    private final void deleteFolderFromTaskbar() {
        FolderItem.FolderEvent folderEvent;
        um.a removeLockedFolder;
        boolean zIsHomeOnlySpace = this.honeyPot.getHoneySpaceInfo().isHomeOnlySpace();
        if (this.itemInfo.isAppListItem() || zIsHomeOnlySpace) {
            if (!Rune.Companion.getSUPPORT_FOLDER_LOCK() || !this.itemInfo.isLocked()) {
                BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(null), 3, null);
                return;
            }
            BaseItem itemInfo = this.itemInfo.getItemInfo();
            FolderItem folderItem = itemInfo instanceof FolderItem ? (FolderItem) itemInfo : null;
            if (folderItem == null || (folderEvent = folderItem.getFolderEvent()) == null || (removeLockedFolder = folderEvent.getRemoveLockedFolder()) == null) {
                return;
            }
            removeLockedFolder.mo181invoke();
        }
    }

    private final void setBodyText(View view) {
        View viewFindViewById = view.findViewById(R.id.delete_folder_dialog_body_text);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView == null) {
            return;
        }
        textView.setText(this.context.getString(R.string.quick_option_delete_folder_home_only_alert));
    }

    private final void setButtonView(View view) {
        View viewFindViewById = view.findViewById(R.id.delete_folder_dialog_negative_button);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView != null) {
            textView.setOnClickListener(this);
        }
        View viewFindViewById2 = view.findViewById(R.id.delete_folder_dialog_positive_button);
        TextView textView2 = viewFindViewById2 instanceof TextView ? (TextView) viewFindViewById2 : null;
        if (textView2 != null) {
            textView2.setTextColor(textView2.getContext().getColor(R.color.dialog_functional_confirm_text_color));
            textView2.setOnClickListener(this);
        }
    }

    private final void setUpTitleView(View view) {
        View viewFindViewById = view.findViewById(R.id.delete_folder_dialog_title);
        TextView textView = viewFindViewById instanceof TextView ? (TextView) viewFindViewById : null;
        if (textView == null) {
            return;
        }
        textView.setText(this.context.getString(R.string.quick_option_delete_folder_alert_title));
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Integer numValueOf = view != null ? Integer.valueOf(view.getId()) : null;
        int i6 = R.id.delete_folder_dialog_negative_button;
        if (numValueOf != null && numValueOf.intValue() == i6) {
            closePopup();
            return;
        }
        int i10 = R.id.delete_folder_dialog_positive_button;
        if (numValueOf != null && numValueOf.intValue() == i10) {
            closePopup();
            deleteFolderFromTaskbar();
        }
    }

    public final void setUpViews(View view) {
        k.m(view, "view");
        setUpTitleView(view);
        setBodyText(view);
        setButtonView(view);
        Configuration configuration = getResources().getConfiguration();
        k.l(configuration, "resources.configuration");
        this.configChecker = new ConfigChecker(configuration);
        this.context.registerComponentCallbacks(this.panelWindowConfigCallback);
    }
}
