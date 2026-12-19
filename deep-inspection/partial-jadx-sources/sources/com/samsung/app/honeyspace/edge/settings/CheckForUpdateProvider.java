package com.samsung.app.honeyspace.edge.settings;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public class CheckForUpdateProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f8062e = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.checkforupdateprovider");

    /* JADX WARN: Code duplicated, block: B:45:0x00ab  */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            SharedPreferences sharedPreferences = getContext().getSharedPreferences("update_preference_cocktail", 0);
            Bundle bundle2 = new Bundle();
            switch (str) {
                case "updateTime":
                    sharedPreferences.edit().putLong("update_time", bundle.getLong("time")).apply();
                    break;
                case "clearUpTime":
                    sharedPreferences.edit().remove("update_time").apply();
                    break;
                case "getTime":
                    bundle2.putLong("time", sharedPreferences.getLong("update_time", -1L));
                    return bundle2;
                case "setUpdateAvailability":
                    sharedPreferences.edit().putBoolean("update_available", bundle.getBoolean("availability")).apply();
                    break;
                case "isUpdateAvailable":
                    bundle2.putBoolean("availability", sharedPreferences.getBoolean("update_available", false));
                    return bundle2;
                case "setUpdatePopupShowState":
                    sharedPreferences.edit().putBoolean("update_popup_show", bundle.getBoolean("isShow")).apply();
                    break;
                case "isShowUpdatePopup":
                    bundle2.putBoolean("isShow", sharedPreferences.getBoolean("update_popup_show", false));
                    return bundle2;
                case "setCurrentVersionCode":
                    sharedPreferences.edit().putInt("version_code", bundle.getInt("version")).apply();
                    break;
                case "getRestoredVersionCode":
                    bundle2.putInt("version", sharedPreferences.getInt("version_code", 0));
                    return bundle2;
                case "setDataTransConfirmed":
                    sharedPreferences.edit().putBoolean("data_trans_confirmed", bundle.getBoolean("confirmed")).apply();
                    break;
                case "getDataTransConfirmed":
                    bundle2.putBoolean("confirmed", sharedPreferences.getBoolean("data_trans_confirmed", false));
                    return bundle2;
                case "setNetworkConnConfirmed":
                    sharedPreferences.edit().putBoolean("net_conn_confirmed", bundle.getBoolean("confirmed")).apply();
                    break;
                case "getNetworkConnConfirmed":
                    bundle2.putBoolean("confirmed", sharedPreferences.getBoolean("net_conn_confirmed", false));
                    return bundle2;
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
