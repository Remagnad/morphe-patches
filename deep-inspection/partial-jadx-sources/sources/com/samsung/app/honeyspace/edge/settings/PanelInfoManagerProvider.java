package com.samsung.app.honeyspace.edge.settings;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import com.honeyspace.common.log.SALogging;
import wk.a;
import wk.g;

/* JADX INFO: loaded from: classes2.dex */
public class PanelInfoManagerProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f8080e = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.panelinfomanagerprovider");

    /* JADX WARN: Code duplicated, block: B:25:0x004d  */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        byte b3;
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            Context context = getContext();
            if (context != null) {
                g gVarD = a.d(context);
                Bundle bundle2 = new Bundle();
                if (gVarD == null) {
                    return bundle2;
                }
                int iHashCode = str.hashCode();
                if (iHashCode != -1492405732) {
                    if (iHashCode != -277284343) {
                        if (iHashCode == 1085444827 && str.equals("refresh")) {
                            b3 = 0;
                        } else {
                            b3 = -1;
                        }
                    } else if (str.equals("updatePanelInfo")) {
                        b3 = 2;
                    } else {
                        b3 = -1;
                    }
                } else if (str.equals("getPanelInfo")) {
                    b3 = 1;
                } else {
                    b3 = -1;
                }
                if (b3 == 0) {
                    gVarD.f();
                } else {
                    if (b3 == 1) {
                        bundle2.putParcelableArrayList("panelInfoList", gVarD.c(bundle.getInt(SALogging.Constants.Detail.KEY_TYPE)));
                        return bundle2;
                    }
                    if (b3 == 2) {
                        bundle.setClassLoader(context.getClassLoader());
                        gVarD.n(bundle.getInt(SALogging.Constants.Detail.KEY_TYPE), true, bundle.getParcelableArrayList("panelInfoList"));
                    }
                }
            }
            return super.call(str, str2, bundle);
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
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
        return true;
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
