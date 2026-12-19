package com.honeyspace.ui.honeypots.homescreen.pageedit;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.UserHandle;
import android.util.AttributeSet;
import android.view.View;
import ca.y;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.homescreen.pageedit.ThemeButton;
import com.samsung.android.knox.SemPersonaManager;
import com.sec.android.app.launcher.R;
import gi.k;
import o9.a;
import wb.c;

/* JADX INFO: loaded from: classes2.dex */
public class ThemeButton extends c {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f6894o = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6895j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f6896k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Intent f6897l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Intent f6898m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public AlertDialog.Builder f6899n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ThemeButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6895j = "ThemeButton";
        this.f6896k = SALogging.Constants.Event.EDIT_ENTER_THEMES;
        Intent intent = new Intent();
        intent.setData(Uri.parse("themestore://MainPage?contentsType=THEMES&from=homeScreen"));
        intent.setFlags(268468256);
        intent.putExtra("UpButton", false);
        intent.putExtra("prevPackage", "homeScreen");
        this.f6897l = intent;
        Intent intent2 = new Intent("android.intent.action.VIEW");
        intent2.setData(Uri.parse("samsungapps://ProductDetail/com.samsung.android.themestore?simpleMode=true&signId=50-1061-26"));
        intent2.setFlags(335544352);
        this.f6898m = intent2;
    }

    private final boolean getValidVersionCode() {
        PackageUtils packageUtils = PackageUtils.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        return packageUtils.getVersionCode(context, "com.samsung.android.themestore") >= 20000;
    }

    @Override // wb.c
    public String getClickEventId() {
        return this.f6896k;
    }

    @Override // wb.c, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6895j;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x00a5  */
    @Override // wb.c
    public final void onClick(View view) {
        boolean z2;
        k.m(view, "v");
        if ((UserHandle.semGetCallingUserId() != 0) || SemPersonaManager.isKnoxId(UserHandle.semGetMyUserId())) {
            return;
        }
        if (getValidVersionCode()) {
            PackageUtils packageUtils = PackageUtils.INSTANCE;
            Context context = getContext();
            k.l(context, "context");
            if (!packageUtils.isAppEnabled(context, "com.samsung.android.themestore")) {
                Context context2 = getContext();
                k.l(context2, "context");
                z2 = packageUtils.isPackageUPSMode(context2, "com.samsung.android.themestore") ? false : true;
            }
            if (z2) {
                LogTagBuildersKt.errorInfo(this, "ThemeStore is disabled");
                return;
            } else {
                getContext().startActivity(this.f6897l);
                return;
            }
        }
        if (this.f6899n == null) {
            AlertDialog.Builder builder = new AlertDialog.Builder(getContext());
            String string = getResources().getString(R.string.samsung_theme);
            k.l(string, "resources.getString(R.string.samsung_theme)");
            builder.setTitle(getResources().getString(R.string.download_title, string));
            builder.setMessage(R.string.theme_download_text);
            builder.setPositiveButton(R.string.download, new y(1, this));
            builder.setNegativeButton(R.string.cancel, new a(2));
            builder.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: wb.e
                @Override // android.content.DialogInterface.OnCancelListener
                public final void onCancel(DialogInterface dialogInterface) {
                    int i6 = ThemeButton.f6894o;
                    dialogInterface.dismiss();
                }
            });
            builder.create();
            this.f6899n = builder;
        }
        AlertDialog.Builder builder2 = this.f6899n;
        k.j(builder2);
        builder2.show();
    }
}
