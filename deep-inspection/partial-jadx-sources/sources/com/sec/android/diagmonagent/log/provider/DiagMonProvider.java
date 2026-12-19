package com.sec.android.diagmonagent.log.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.text.TextUtils;
import android.util.Log;
import bm.a;
import com.samsung.context.sdk.samsunganalytics.BuildConfig;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public class DiagMonProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Bundle f8202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f8203h;

    public static Bundle e(String str, boolean z2) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(str, z2);
        return bundle;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Bundle call(String str, String str2, Bundle bundle) {
        if ("service_registration".equals(str)) {
            String str3 = "";
            String string = bundle.getString("serviceId", "");
            this.f8203h = string;
            ArrayList<String> arrayList = new ArrayList();
            arrayList.add(string);
            Bundle bundle2 = this.f8202e;
            Bundle bundle3 = new Bundle();
            for (String str4 : arrayList) {
                bundle3.putString(str4, str4);
            }
            bundle2.putBundle("authorityList", bundle3);
            String string2 = bundle.getString(Preferences.PREFS_KEY_DID, "");
            if (TextUtils.isEmpty(string2)) {
                Log.d(a.f3905a, "setDeviceId : ");
            } else {
                str3 = string2;
            }
            Bundle bundle4 = this.f8202e;
            Bundle bundle5 = new Bundle();
            bundle5.putString(Preferences.PREFS_KEY_DID, str3);
            bundle4.putBundle(Preferences.PREFS_KEY_DID, bundle5);
            this.f8202e.putBundle("agreed", e("agreed", bundle.getBoolean("serviceAgreeType", false)));
            return Bundle.EMPTY;
        }
        if ("update_path".equals(str)) {
            ArrayList arrayList2 = new ArrayList();
            try {
                File[] fileArrListFiles = new File(str2).listFiles();
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        arrayList2.add(file.getPath());
                        s.j0("found file : " + file.getPath());
                    }
                }
            } catch (Exception unused) {
            }
            this.f8202e.putBundle("logList", f(arrayList2));
            return Bundle.EMPTY;
        }
        if ("clear".equals(str)) {
            SharedPreferences.Editor editorEdit = getContext().getSharedPreferences("diagmon_preferences", 0).edit();
            editorEdit.clear();
            editorEdit.apply();
            return Bundle.EMPTY;
        }
        if ("set".equals(str)) {
            SharedPreferences.Editor editorEdit2 = getContext().getSharedPreferences("diagmon_preferences", 0).edit();
            Object obj = bundle.get(str2);
            if (obj instanceof Boolean) {
                editorEdit2.putBoolean(str2, ((Boolean) obj).booleanValue());
            }
            if (obj instanceof Float) {
                editorEdit2.putFloat(str2, ((Float) obj).floatValue());
            }
            if (obj instanceof Integer) {
                editorEdit2.putInt(str2, ((Integer) obj).intValue());
            }
            if (obj instanceof Long) {
                editorEdit2.putLong(str2, ((Long) obj).longValue());
            }
            if (obj instanceof String) {
                editorEdit2.putString(str2, (String) obj);
            }
            editorEdit2.apply();
            return Bundle.EMPTY;
        }
        if ("get".equals(str) && !getContext().getSharedPreferences("diagmon_preferences", 0).contains(str2) && this.f8202e.getBundle(str2) != null) {
            return this.f8202e.getBundle(str2);
        }
        if (!"get".equals(str)) {
            return super.call(str, str2, bundle);
        }
        SharedPreferences sharedPreferences = getContext().getSharedPreferences("diagmon_preferences", 0);
        Bundle bundle6 = new Bundle();
        try {
            bundle6.putBoolean(str2, sharedPreferences.getBoolean(str2, false));
        } catch (ClassCastException unused2) {
        }
        try {
            bundle6.putFloat(str2, sharedPreferences.getFloat(str2, 0.0f));
        } catch (ClassCastException unused3) {
        }
        try {
            bundle6.putInt(str2, sharedPreferences.getInt(str2, 0));
        } catch (ClassCastException unused4) {
        }
        try {
            bundle6.putLong(str2, sharedPreferences.getLong(str2, 0L));
        } catch (ClassCastException unused5) {
        }
        try {
            bundle6.putString(str2, sharedPreferences.getString(str2, null));
        } catch (ClassCastException unused6) {
        }
        return bundle6;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final int delete(Uri uri, String str, String[] strArr) {
        throw new RuntimeException("Operation not supported");
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public final String getType(Uri uri) {
        return "text/plain";
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final Uri insert(Uri uri, ContentValues contentValues) {
        throw new RuntimeException("Operation not supported");
    }

    public final Bundle f(ArrayList arrayList) {
        Bundle bundle = new Bundle();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            String canonicalPath = (String) it.next();
            try {
                canonicalPath = new File(canonicalPath).getCanonicalPath();
            } catch (IOException unused) {
            }
            bundle.putParcelable(canonicalPath, new Uri.Builder().scheme("content").authority(this.f8203h).path(canonicalPath).build());
        }
        return bundle;
    }

    public final boolean g() {
        this.f8203h = "";
        Bundle bundle = new Bundle();
        this.f8202e = bundle;
        Bundle bundle2 = new Bundle();
        try {
            Object obj = BuildConfig.class.getDeclaredField("VERSION_NAME").get(null);
            if (obj instanceof String) {
                bundle2.putString("diagmonSupportV1VersionName", (String) String.class.cast(obj));
            }
        } catch (IllegalAccessException | IllegalArgumentException | NoSuchFieldException unused) {
        }
        bundle.putBundle("diagmonSupportV1VersionName", bundle2);
        Bundle bundle3 = this.f8202e;
        Bundle bundle4 = new Bundle();
        try {
            bundle4.putInt("diagmonSupportV1VersionCode", BuildConfig.class.getDeclaredField("VERSION_CODE").getInt(null));
        } catch (IllegalAccessException | IllegalArgumentException | NoSuchFieldException unused2) {
        }
        bundle3.putBundle("diagmonSupportV1VersionCode", bundle4);
        this.f8202e.putBundle("registered", e("registered", false));
        this.f8202e.putBundle("pushRegistered", e("pushRegistered", false));
        this.f8202e.putBundle("tryRegistering", e("tryRegistering", true));
        Bundle bundle5 = this.f8202e;
        Bundle bundle6 = new Bundle();
        bundle6.putString("nonce", "");
        bundle5.putBundle("nonce", bundle6);
        this.f8202e.putBundle("uploadWifionly", e("uploadWifionly", true));
        this.f8202e.putBundle("supportPush", e("supportPush", true));
        Bundle bundle7 = this.f8202e;
        Context context = getContext();
        Bundle bundle8 = new Bundle();
        try {
            bundle8.putBundle("deviceInfo", new Bundle());
        } catch (Exception unused3) {
        }
        try {
            Bundle bundle9 = bundle8.getBundle("deviceInfo");
            String strO = k9.a.O(context);
            if (TextUtils.isEmpty(strO)) {
                strO = "unknown";
            }
            bundle9.putString("serviceClientVer", strO);
        } catch (Exception unused4) {
        }
        bundle7.putBundle("deviceInfo", bundle8);
        Bundle bundle10 = this.f8202e;
        Bundle bundle11 = new Bundle();
        bundle11.putString("serviceName", "Samsung Software");
        bundle10.putBundle("serviceName", bundle11);
        Bundle bundle12 = this.f8202e;
        ArrayList<String> arrayList = new ArrayList();
        Bundle bundle13 = new Bundle();
        for (String str : arrayList) {
            bundle13.putString(str, str);
        }
        bundle12.putBundle("authorityList", bundle13);
        Bundle bundle14 = this.f8202e;
        Log.d(a.f3905a, "setDeviceId : ");
        Bundle bundle15 = new Bundle();
        bundle15.putString(Preferences.PREFS_KEY_DID, "");
        bundle14.putBundle(Preferences.PREFS_KEY_DID, bundle15);
        this.f8202e.putBundle("logList", f(new ArrayList()));
        this.f8202e.putBundle("plainLogList", f(new ArrayList()));
        return true;
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public final ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        String path = uri.getPath();
        if (this.f8202e.getBundle("logList") == null || this.f8202e.getBundle("plainLogList") == null) {
            throw new RuntimeException("Data is corrupted");
        }
        if (this.f8202e.getBundle("logList").containsKey(path) || this.f8202e.getBundle("plainLogList").containsKey(path)) {
            return ParcelFileDescriptor.open(new File(path), 268435456);
        }
        throw new FileNotFoundException();
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        throw new RuntimeException("Operation not supported");
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new RuntimeException("Operation not supported");
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return g();
    }
}
