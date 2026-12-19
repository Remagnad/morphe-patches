package com.samsung.android.rubin.sdk.module.inferenceengine.common;

import android.net.Uri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import mm.d;
import mm.f;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralQuery {
    public static final GeneralQuery INSTANCE = new GeneralQuery();
    private static final d ctx$delegate;
    private static final d logger$delegate;

    public static final class SelectionBuilder {
        private final boolean isEmpty;
        private final String selection;
        private final ArrayList<String> selectionArgsArrayList;

        public SelectionBuilder(List<f> list) {
            k.m(list, "selectionPair");
            this.selectionArgsArrayList = new ArrayList<>();
            StringBuilder sb2 = new StringBuilder();
            for (f fVar : list) {
                String str = (String) fVar.f17966e;
                String str2 = (String) fVar.f17967h;
                if (str != null) {
                    GeneralQuery.INSTANCE.appendSelection(sb2, str2 + " = ?");
                    this.selectionArgsArrayList.add(str);
                }
            }
            String string = sb2.toString();
            k.l(string, "StringBuilder().apply(builderAction).toString()");
            this.selection = string;
            boolean z2 = false;
            if (this.selectionArgsArrayList.isEmpty()) {
                if (string.length() == 0) {
                    z2 = true;
                }
            }
            this.isEmpty = z2;
        }

        public final String getSelection() {
            return this.selection;
        }

        public final String[] getSelectionArgs() {
            return (String[]) this.selectionArgsArrayList.toArray(new String[0]);
        }

        public final boolean isEmpty() {
            return this.isEmpty;
        }
    }

    static {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        ctx$delegate = k.F(GeneralQuery$special$$inlined$inject$1.INSTANCE);
        logger$delegate = k.F(GeneralQuery$special$$inlined$inject$2.INSTANCE);
    }

    private GeneralQuery() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void appendSelection(StringBuilder sb2, String str) {
        if (!(sb2.length() > 0)) {
            sb2.append(str);
            return;
        }
        sb2.append(" AND " + str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final a getCtx() {
        return (a) ctx$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final a getLogger() {
        return (a) logger$delegate.getValue();
    }

    public static ApiResult readLastRecord$default(GeneralQuery generalQuery, Uri uri, String str, String str2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            str = "_id";
        }
        if ((i6 & 4) != 0) {
            str2 = "DESC";
        }
        k.m(uri, "uri");
        k.m(str, "sortColumn");
        k.m(str2, "order");
        InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, null, null, str + ' ' + str2 + " LIMIT 1");
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public static ApiResult readRecordsBySelection$default(GeneralQuery generalQuery, Uri uri, String str, String[] strArr, String str2, String str3, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            str2 = "_id";
        }
        if ((i6 & 16) != 0) {
            str3 = "ASC";
        }
        k.m(uri, "uri");
        k.m(str, "selection");
        k.m(strArr, "selectionArgs");
        k.m(str2, "sortColumn");
        k.m(str3, "order");
        InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, str, strArr, str2 + ' ' + str3);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public static ApiResult readSingleRecordBySelection$default(GeneralQuery generalQuery, Uri uri, String str, String[] strArr, String str2, String str3, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            str2 = "_id";
        }
        if ((i6 & 16) != 0) {
            str3 = "DESC";
        }
        k.m(uri, "uri");
        k.m(str, "selection");
        k.m(strArr, "selectionArgs");
        k.m(str2, "sortColumn");
        k.m(str3, "order");
        InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, str, strArr, str2 + ' ' + str3);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public final <T> ApiResult<T, CommonCode> readLastRecord(Uri uri, String str, String str2) {
        k.m(uri, "uri");
        k.m(str, "sortColumn");
        k.m(str2, "order");
        InjectorKt.getContentResolver(getCtx()).query(uri, null, null, null, str + ' ' + str2 + " LIMIT 1");
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public final <T> ApiResult<List<T>, CommonCode> readRecords(Uri uri) {
        k.m(uri, "uri");
        InjectorKt.getContentResolver(getCtx()).query(uri, null, null, null, null);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public final <T> ApiResult<List<T>, CommonCode> readRecordsBySelection(Uri uri, String str, String[] strArr, String str2, String str3) {
        k.m(uri, "uri");
        k.m(str, "selection");
        k.m(strArr, "selectionArgs");
        k.m(str2, "sortColumn");
        k.m(str3, "order");
        InjectorKt.getContentResolver(getCtx()).query(uri, null, str, strArr, str2 + ' ' + str3);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public final <T> ApiResult<T, CommonCode> readSingleRecord(Uri uri) {
        k.m(uri, "uri");
        InjectorKt.getContentResolver(getCtx()).query(uri, null, null, null, null);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }

    public final <T> ApiResult<T, CommonCode> readSingleRecordBySelection(Uri uri, String str, String[] strArr, String str2, String str3) {
        k.m(uri, "uri");
        k.m(str, "selection");
        k.m(strArr, "selectionArgs");
        k.m(str2, "sortColumn");
        k.m(str3, "order");
        InjectorKt.getContentResolver(getCtx()).query(uri, null, str, strArr, str2 + ' ' + str3);
        CommonCode.Companion companion = CommonCode.Companion;
        new ArrayList();
        k.Y();
        throw null;
    }
}
