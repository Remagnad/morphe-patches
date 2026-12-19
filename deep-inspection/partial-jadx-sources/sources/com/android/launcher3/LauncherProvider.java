package com.android.launcher3;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.dump.DBDumpHelper;
import com.honeyspace.ui.common.dump.SettingsDumpHelper;
import g1.y;
import gi.k;
import i4.e;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import mm.j;
import u4.n;

/* JADX INFO: loaded from: classes.dex */
public final class LauncherProvider extends ContentProvider implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f4820e = "LauncherProvider";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f4821h = k.G(new y(11, this));

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        PackageManager packageManager;
        k.m(str, "method");
        String nameForUid = null;
        if (getContext() == null) {
            return null;
        }
        int callingUid = Binder.getCallingUid();
        if (callingUid != Process.myUid()) {
            Context context = getContext();
            if (context != null && (packageManager = context.getPackageManager()) != null) {
                nameForUid = packageManager.getNameForUid(callingUid);
            }
            StringBuilder sbM = e.m("call - ", nameForUid, ", ", str, ", ");
            sbM.append(str2);
            LogTagBuildersKt.info(this, sbM.toString());
        }
        if (!(str.length() > 0)) {
            return super.call(str, str2, bundle);
        }
        n nVar = (n) this.f4821h.getValue();
        if (str2 == null) {
            str2 = "";
        }
        return (Bundle) nVar.a(str, str2, bundle).get();
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        Context context = getContext();
        if (context == null || printWriter == null) {
            return;
        }
        new SettingsDumpHelper(context).dump(printWriter);
        new DBDumpHelper(context).dump(printWriter, true);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4820e;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        return 0;
    }
}
