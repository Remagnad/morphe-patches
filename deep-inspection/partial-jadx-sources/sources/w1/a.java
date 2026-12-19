package w1;

import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import com.honeyspace.common.utils.BnrUtils;
import com.samsung.android.rubin.sdk.common.RunestoneBroadcastReceiver;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import gi.k;
import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class a {
    public static IntentFilter a(String str, String str2, String str3, String str4) {
        IntentFilter intentFilter = new IntentFilter(str);
        intentFilter.addDataScheme(str2);
        intentFilter.addDataAuthority(str3, str4);
        return intentFilter;
    }

    public static Cursor b(Uri uri, String str, GeneralQuery generalQuery, Uri uri2, String[] strArr, String str2, String[] strArr2, String str3) {
        k.l(uri, str);
        return InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri2, strArr, str2, strArr2, str3);
    }

    public static Cursor c(GeneralQuery generalQuery, Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, strArr, str, strArr2, str2);
    }

    public static Uri d(long j10, Uri uri, String str) {
        Uri uriWithAppendedPath = Uri.withAppendedPath(uri, String.valueOf(j10));
        k.l(uriWithAppendedPath, str);
        return uriWithAppendedPath;
    }

    public static RunestoneBroadcastReceiver e(um.a aVar, String str, um.a aVar2) {
        k.m(aVar, str);
        return new RunestoneBroadcastReceiver(aVar2);
    }

    public static /* synthetic */ void f(Serializable serializable) {
        if (serializable != null) {
            throw new ClassCastException();
        }
    }

    public static /* synthetic */ String g(int i6) {
        if (i6 == 1) {
            return "NONE";
        }
        if (i6 == 2) {
            return "DEFAULT";
        }
        return i6 == 3 ? BnrUtils.APPS_VIEW_TYPE_CUSTOM : "null";
    }
}
