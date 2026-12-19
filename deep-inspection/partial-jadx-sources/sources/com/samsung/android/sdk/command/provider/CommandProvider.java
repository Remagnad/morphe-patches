package com.samsung.android.sdk.command.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import bf.c;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import java.util.Arrays;
import rh.b;

/* JADX INFO: loaded from: classes2.dex */
public class CommandProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String[] f7665e = {"com.android.settings.intelligence", "com.android.settings", "com.samsung.android.app.routines", "com.samsung.android.app.settings.bixby", "com.samsung.accessibility", "com.samsung.android.app.galaxyfinder", "com.samsung.android.app.galaxyregistry", WidgetSearchProvider.LAUNCHER_PACKAGE};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String[] f7666h = {"com.android.settings.intelligence", "com.samsung.android.app.galaxyfinder", "com.samsung.android.app.galaxyregistry", WidgetSearchProvider.LAUNCHER_PACKAGE};

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        Bundle bundle2 = new Bundle();
        bundle2.putString("version", "2.0.7");
        String callingPackage = getCallingPackage();
        boolean z2 = false;
        if (!TextUtils.isEmpty(callingPackage)) {
            String[] strArr = f7665e;
            for (int i6 = 0; i6 < 8; i6++) {
                if (callingPackage.equalsIgnoreCase(strArr[i6])) {
                    z2 = true;
                    break;
                }
            }
        }
        if (!z2) {
            bundle2.putInt("response_code", 2);
            bundle2.putString("response_message", "invalid_calling_package");
            Log.e("[CmdL-2.0.7]CommandProvider", "called from unauthorized package : " + getCallingPackage());
            return bundle2;
        }
        Log.i("[CmdL-2.0.7]CommandProvider", "call() version : 2.0.7, caller : " + getCallingPackage() + ", package : " + getContext().getPackageName() + ", method : " + str + ", id : " + str2);
        ContentProvider.CallingIdentity callingIdentityClearCallingIdentity = Arrays.stream(f7666h).anyMatch(new c(7, this)) ? clearCallingIdentity() : null;
        Object obj = rh.c.f21778a;
        b.f21777a.getClass();
        Object obj2 = rh.c.f21778a;
        synchronized (obj2) {
            try {
                Log.w("[CmdL-2.0.7]".concat("c"), "wait until the handler is set (timeout 3 seconds)");
                obj2.wait(3000L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
        }
        bundle2.putInt("response_code", 2);
        bundle2.putString("response_message", "handler_timeout");
        Log.e("[CmdL-2.0.7]CommandProvider", "command action handler is not set");
        if (callingIdentityClearCallingIdentity != null) {
            restoreCallingIdentity(callingIdentityClearCallingIdentity);
        }
        Log.i("[CmdL-2.0.7]CommandProvider", "call() took time : " + (System.currentTimeMillis() - jCurrentTimeMillis));
        return bundle2;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
