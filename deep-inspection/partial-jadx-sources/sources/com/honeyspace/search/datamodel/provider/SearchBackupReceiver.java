package com.honeyspace.search.datamodel.provider;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.support.v4.media.e;
import android.util.Log;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class SearchBackupReceiver extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f6291a = "SearchBackupReceiver";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ComponentName f6292b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Uri f6293c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f6294d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6295e;

    public SearchBackupReceiver() {
        ComponentName componentNameCreateRelative = ComponentName.createRelative("com.samsung.android.app.galaxyfinder", "com.samsung.android.app.galaxyfinder.provider.FinderBackupProvider");
        k.l(componentNameCreateRelative, "createRelative(\n        …BackupProvider\"\n        )");
        this.f6292b = componentNameCreateRelative;
        this.f6293c = Uri.parse("content://com.samsung.android.app.galaxyfinder.provider.FinderBackupProvider");
        this.f6294d = "getFinderPreference";
        this.f6295e = "insertPreference";
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        ComponentName componentName = this.f6292b;
        String strQ = e.q("onReceiver - ", intent != null ? intent.getAction() : null);
        String str = this.f6291a;
        Log.i(str, strQ);
        if (intent == null || !k.d(intent.getAction(), "com.samsung.intent.action.LAZY_BOOT_COMPLETE") || context == null) {
            return;
        }
        PackageManager packageManager = context.getPackageManager();
        try {
            if (packageManager.getComponentEnabledSetting(componentName) != 0 && packageManager.getComponentEnabledSetting(componentName) != 1) {
                Log.i(str, "onReceiver - legacy finder is not enabled");
                context.getPackageManager().setComponentEnabledSetting(ComponentName.createRelative(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.honeyspace.search.datamodel.provider.SearchBackupReceiver"), 2, 1);
                return;
            }
            Log.i(str, "onReceiver - legacy finder is enabled");
            ContentResolver contentResolver = context.getContentResolver();
            Bundle bundleCall = contentResolver != null ? contentResolver.call(this.f6293c, this.f6294d, (String) null, new Bundle()) : null;
            ContentResolver contentResolver2 = context.getContentResolver();
            if (contentResolver2 != null) {
                contentResolver2.call("com.honeyspace.search.datamodel.provider.backup", this.f6295e, (String) null, bundleCall);
            }
        } catch (Exception e3) {
            Log.e(str, "exception : " + e3);
            context.getPackageManager().setComponentEnabledSetting(ComponentName.createRelative(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.honeyspace.search.datamodel.provider.SearchBackupReceiver"), 2, 1);
        }
    }
}
