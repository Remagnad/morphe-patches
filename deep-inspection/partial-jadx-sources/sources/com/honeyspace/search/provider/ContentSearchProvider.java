package com.honeyspace.search.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import gi.k;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import n9.b;

/* JADX INFO: loaded from: classes.dex */
public final class ContentSearchProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6314e = "ContentSearchProvider";

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) throws InterruptedException {
        k.m(str, "method");
        z zVar = new z();
        zVar.f16619e = new Bundle();
        boolean z2 = true;
        CountDownLatch countDownLatch = new CountDownLatch(1);
        if (bundle != null) {
            String string = bundle.getString("cp_name");
            String string2 = bundle.getString("query");
            Log.i(this.f6314e, "cp_name : " + string + ", query : " + string2);
            if (!(string == null || string.length() == 0)) {
                if (string2 != null && string2.length() != 0) {
                    z2 = false;
                }
                if (!z2) {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new b(string, string2, this, countDownLatch, zVar, null), 3, null);
                }
            }
        }
        countDownLatch.await(5L, TimeUnit.SECONDS);
        return (Bundle) zVar.f16619e;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "p0");
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "p0");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "p0");
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "p0");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "p0");
        return 0;
    }
}
