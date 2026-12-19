package com.honeyspace.ui.honeypots.tasklist.data.db;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import be.b;
import be.c;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import gi.k;
import gl.t;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.g;
import mm.h;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class InternalTaskLockProvider extends ContentProvider implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TaskLockDB f7271h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7270e = "InternalTaskLockProvider";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f7272i = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault());

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        Object objN;
        k.m(uri, "uri");
        LogTagBuildersKt.info(this, "request delete by provider");
        try {
            BuildersKt__Builders_commonKt.launch$default(this.f7272i, null, null, new b(strArr, this, null), 3, null);
            objN = 0;
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        Throwable thA = h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.warn(this, "fail to delete : " + thA.getMessage() + ", " + thA.getCause());
            objN = 0;
        }
        return ((Number) objN).intValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7270e;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        g gVarN;
        k.m(uri, "uri");
        LogTagBuildersKt.info(this, "request insert by provider");
        Object obj = null;
        try {
            BuildersKt__Builders_commonKt.launch$default(this.f7272i, null, null, new c(contentValues, this, null), 3, null);
            gVarN = null;
        } catch (Throwable th2) {
            gVarN = a.n(th2);
        }
        Throwable thA = h.a(gVarN);
        if (thA == null) {
            obj = gVarN;
        } else {
            LogTagBuildersKt.warn(this, "fail to insert : " + thA.getMessage() + ", " + thA.getCause());
        }
        return (Uri) obj;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        Context context = getContext();
        this.f7271h = context != null ? (TaskLockDB) ((t) ((be.a) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), be.a.class))).Q0.get() : null;
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        Object objN;
        k.m(uri, "uri");
        LogTagBuildersKt.info(this, "request query");
        Object obj = null;
        try {
            TaskLockDB taskLockDB = this.f7271h;
            objN = taskLockDB != null ? taskLockDB.h().getWritableDatabase().v(new k3.a("SELECT * FROM tasklock", null)) : null;
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        Throwable thA = h.a(objN);
        if (thA == null) {
            obj = objN;
        } else {
            LogTagBuildersKt.warn(this, "fail to query : " + thA.getMessage() + ", " + thA.getCause());
        }
        return (Cursor) obj;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        return 0;
    }
}
