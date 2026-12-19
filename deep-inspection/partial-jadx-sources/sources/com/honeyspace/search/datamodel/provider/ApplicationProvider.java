package com.honeyspace.search.datamodel.provider;

import android.content.ContentProvider;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.UriMatcher;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.CancellationSignal;
import android.text.TextUtils;
import android.util.Log;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.data.SharedDataConstants;
import f9.l;
import f9.m;
import f9.o;
import g1.y;
import gi.k;
import j9.b;
import java.util.List;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import mm.j;
import uh.a;

/* JADX INFO: loaded from: classes.dex */
public final class ApplicationProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6277e = "ApplicationProvider";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6278h = "include_hidden_app";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f6279i = 1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f6280j = 2;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f6281k = 100;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String[] f6282l = {ParserConstants.ATTR_PACKAGE_NAME, ExternalMethodEvent.COMPONENT_NAME, "user", SharedDataConstants.STACKED_WIDGET_LABEL_KEY};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final UriMatcher f6283m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f6284n;

    public ApplicationProvider() {
        UriMatcher uriMatcher = new UriMatcher(-1);
        uriMatcher.addURI("com.samsung.android.app.galaxyfinder.applications", "search/*", 1);
        uriMatcher.addURI("com.samsung.android.app.galaxyfinder.applications", "search_finder/*", 2);
        this.f6283m = uriMatcher;
        this.f6284n = k.G(new y(28, this));
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:28:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:31:0x00df A[LOOP:0: B:29:0x00d9->B:31:0x00df, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:35:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(ApplicationProvider applicationProvider, String str, long j10, boolean z2, CancellationSignal cancellationSignal, Continuation continuation) {
        b bVar;
        List<c9.b> listA;
        MatrixCursor matrixCursor;
        applicationProvider.getClass();
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i6 = bVar.f15149l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                bVar.f15149l = i6 - Integer.MIN_VALUE;
            } else {
                bVar = new b(applicationProvider, continuation);
            }
        } else {
            bVar = new b(applicationProvider, continuation);
        }
        Object objA = bVar.f15147j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = bVar.f15149l;
        if (i10 == 0) {
            a.l0(objA);
            Context context = applicationProvider.getContext();
            if (context == null) {
                return null;
            }
            Locale locale = context.getResources().getConfiguration().getLocales().get(0);
            j jVar = o.f10662a;
            Context context2 = applicationProvider.getContext();
            k.j(context2);
            if (o.d(context2)) {
                ContentResolver contentResolver = context.getContentResolver();
                k.l(contentResolver, "it.contentResolver");
                k.l(locale, "primaryLocale");
                listA = new m(contentResolver, locale, cancellationSignal).a(str, j10, z2);
            } else {
                l lVar = new l((HoneySystemSource) applicationProvider.f6284n.getValue());
                bVar.f15144e = applicationProvider;
                bVar.f15145h = str;
                bVar.f15146i = j10;
                bVar.f15149l = 1;
                objA = lVar.a(str, j10, bVar);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            Log.i(applicationProvider.f6277e, "queryApplication: k=" + str.length() + " l=" + j10 + " s=" + (listA != null ? Boxing.boxInt(listA.size()) : null));
            matrixCursor = new MatrixCursor(applicationProvider.f6282l);
            if (listA != null) {
                return matrixCursor;
            }
            for (c9.b bVar2 : listA) {
                matrixCursor.addRow(new String[]{bVar2.f4176m, bVar2.f4177n, String.valueOf(bVar2.f4178o), bVar2.f4204a});
            }
            return matrixCursor;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        j10 = bVar.f15146i;
        str = bVar.f15145h;
        applicationProvider = bVar.f15144e;
        a.l0(objA);
        listA = (List) objA;
        if (listA != null) {
        }
        Log.i(applicationProvider.f6277e, "queryApplication: k=" + str.length() + " l=" + j10 + " s=" + (listA != null ? Boxing.boxInt(listA.size()) : null));
        matrixCursor = new MatrixCursor(applicationProvider.f6282l);
        if (listA != null) {
            return matrixCursor;
        }
        while (r7.hasNext()) {
            matrixCursor.addRow(new String[]{bVar2.f4176m, bVar2.f4177n, String.valueOf(bVar2.f4178o), bVar2.f4204a});
        }
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "p0");
        return -1;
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
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        return query(uri, strArr, str, strArr2, str2);
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "p0");
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001a  */
    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2, CancellationSignal cancellationSignal) {
        boolean z2;
        Long lF0;
        k.m(uri, "uri");
        if (!TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException(b3.e("selection not allowed for ", uri).toString());
        }
        if (strArr2 == null) {
            z2 = true;
        } else {
            if (strArr2.length == 0) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (!z2) {
            throw new IllegalArgumentException(b3.e("selectionArgs not allowed for ", uri).toString());
        }
        if (!TextUtils.isEmpty(str2)) {
            throw new IllegalArgumentException(b3.e("sortOrder not allowed for ", uri).toString());
        }
        String queryParameter = uri.getQueryParameter("limit");
        long jLongValue = (queryParameter == null || (lF0 = dn.l.f0(queryParameter)) == null) ? this.f6281k : lF0.longValue();
        String strDecode = Uri.decode(uri.getLastPathSegment());
        boolean booleanQueryParameter = uri.getBooleanQueryParameter(this.f6278h, false);
        int iMatch = this.f6283m.match(uri);
        if (iMatch == this.f6279i || iMatch == this.f6280j) {
            return (Cursor) BuildersKt__BuildersKt.runBlocking$default(null, new j9.a(this, strDecode, jLongValue, booleanQueryParameter, cancellationSignal, null), 1, null);
        }
        return null;
    }
}
