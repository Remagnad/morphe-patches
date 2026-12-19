package com.honeyspace.ui.common.quickoption;

import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.Toast;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.sec.android.app.launcher.R;
import eb.u1;
import gi.k;
import hb.y0;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6553e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f6554h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FrameLayout f6555i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f6556j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ LogTag f6557k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f6558l;

    public /* synthetic */ a(FrameLayout frameLayout, Object obj, LogTag logTag, boolean z2, Object obj2, int i6) {
        this.f6553e = i6;
        this.f6555i = frameLayout;
        this.f6556j = obj;
        this.f6557k = logTag;
        this.f6554h = z2;
        this.f6558l = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f6553e;
        Object obj = this.f6558l;
        LogTag logTag = this.f6557k;
        Object obj2 = this.f6556j;
        FrameLayout frameLayout = this.f6555i;
        switch (i6) {
            case 0:
                DeepShortcutView.applyShortcutInfo$lambda$0((DeepShortcutView) frameLayout, (HoneySharedData) obj2, (HoneyPot) logTag, this.f6554h, (ShortcutInfo) obj, view);
                break;
            default:
                u1 u1Var = (u1) frameLayout;
                FolderItem folderItem = (FolderItem) obj2;
                DisplayHelper displayHelper = (DisplayHelper) logTag;
                ImageView imageView = (ImageView) obj;
                int i10 = u1.f9574q;
                k.m(u1Var, "this$0");
                k.m(displayHelper, "$displayHelper");
                k.m(imageView, "$this_run");
                LogTagBuildersKt.info(u1Var, "click add apps button " + u1Var.getViewModel().d0());
                OpenFolderTitle title = u1Var.getTitle();
                if (title != null) {
                    title.onEditorAction(6);
                }
                if (!u1Var.getViewModel().E()) {
                    Toast.makeText(imageView.getContext(), R.string.cannot_add_apps_to_folder, 0).show();
                } else {
                    AppPickerUtils.INSTANCE.setFolderState(true, u1Var.getViewModel().f13069i, folderItem, u1Var.getViewModel().P0());
                    Intent intent = new Intent("android.intent.action.MAIN");
                    intent.setComponent(new ComponentName(u1Var.getContext(), "com.sec.android.app.launcher.apppicker.AppPickerActivity"));
                    intent.addFlags(268468224);
                    if (this.f6554h) {
                        ActivityOptions classicDexActivityOptions = displayHelper.getClassicDexActivityOptions();
                        u1Var.getContext().startActivity(intent, classicDexActivityOptions != null ? classicDexActivityOptions.toBundle() : null);
                    } else {
                        u1Var.getContext().startActivity(intent);
                    }
                    u1Var.getViewModel().F0(y0.ADD_APPS);
                }
                break;
        }
    }
}
