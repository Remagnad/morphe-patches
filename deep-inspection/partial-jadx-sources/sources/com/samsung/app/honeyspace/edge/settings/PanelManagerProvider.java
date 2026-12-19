package com.samsung.app.honeyspace.edge.settings;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import ie.c0;
import wk.i;
import yj.b;
import zn.a;

/* JADX INFO: loaded from: classes2.dex */
public class PanelManagerProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f8081e = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.panelmanagerprovider");

    /* JADX WARN: Code duplicated, block: B:31:0x0062  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        byte b3;
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            Context context = getContext();
            if (context == null) {
                return null;
            }
            if (!a.I(context)) {
                return null;
            }
            Bundle bundle2 = new Bundle();
            i iVarE = wk.a.e(context);
            if (iVarE == null) {
                return null;
            }
            bundle.setClassLoader(context.getClassLoader());
            switch (str.hashCode()) {
                case -1088118131:
                    if (!str.equals("notifyPanelSetChanged")) {
                        b3 = -1;
                    } else {
                        b3 = 0;
                    }
                    break;
                case -924015002:
                    if (!str.equals("updateSecurityPanelEnabled")) {
                        b3 = -1;
                    } else {
                        b3 = 3;
                    }
                    break;
                case 1991213127:
                    if (!str.equals("isSecurityPanelEnabled")) {
                        b3 = -1;
                    } else {
                        b3 = 2;
                    }
                    break;
                case 2141471738:
                    if (!str.equals("postShowPanelItem")) {
                        b3 = -1;
                    } else {
                        b3 = 1;
                    }
                    break;
                default:
                    b3 = -1;
                    break;
            }
            if (b3 == 0) {
                new Handler(Looper.getMainLooper()).post(new c0(10, iVarE, bundle));
            } else if (b3 == 1) {
                iVarE.f25099j = bundle.getInt("cocktailId");
            } else {
                if (b3 == 2) {
                    bundle2.putBoolean("isEnabled", uh.a.M(iVarE.f25090a, ((b) bundle.getParcelable("panelInfo")).f()));
                    return bundle2;
                }
                if (b3 == 3) {
                    iVarE.C(bundle.getParcelableArrayList("panelInfoList"));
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
