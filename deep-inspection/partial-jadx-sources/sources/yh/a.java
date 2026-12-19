package yh;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.UriMatcher;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import androidx.appcompat.widget.b3;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f26117e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public UriMatcher f26118h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Bundle f26119i = new Bundle();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f26120j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public UriMatcher f26121k;

    public final void a(Context context, ProviderInfo providerInfo) {
        this.f26117e = providerInfo.authority;
        UriMatcher uriMatcher = new UriMatcher(-1);
        this.f26118h = uriMatcher;
        uriMatcher.addURI(this.f26117e, "settings/indexables_xml_res", 1);
        this.f26118h.addURI(this.f26117e, "settings/indexables_raw", 2);
        this.f26118h.addURI(this.f26117e, "settings/non_indexables_key", 3);
        this.f26118h.addURI(this.f26117e, "settings/site_map_pairs", 4);
        this.f26118h.addURI(this.f26117e, "settings/slice_uri_pairs", 5);
        this.f26118h.addURI(this.f26117e, "settings/dynamic_indexables_raw", 6);
        if (!providerInfo.exported) {
            throw new SecurityException("Provider must be exported");
        }
        if (!providerInfo.grantUriPermissions) {
            throw new SecurityException("Provider must grantUriPermissions");
        }
        if (!"android.permission.READ_SEARCH_INDEXABLES".equals(providerInfo.readPermission)) {
            throw new SecurityException("Provider must be protected by READ_SEARCH_INDEXABLES");
        }
        super.attachInfo(context, providerInfo);
    }

    @Override // android.content.ContentProvider
    public final void attachInfo(Context context, ProviderInfo providerInfo) {
        a(context, providerInfo);
        if (TextUtils.isEmpty(j())) {
            throw new ClassCastException("secQueryGetFingerprint must implement");
        }
        this.f26120j = providerInfo.authority;
        UriMatcher uriMatcher = new UriMatcher(-1);
        this.f26121k = uriMatcher;
        uriMatcher.addURI(this.f26120j, "sec_settings/sec_variable_raw_data", 301);
        this.f26121k.addURI(this.f26120j, "sec_settings/sec_non_indexables_key", 300);
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final int delete(Uri uri, String str, String[] strArr) {
        throw new UnsupportedOperationException("Delete not supported");
    }

    public final String c(Uri uri) {
        int iMatch = this.f26118h.match(uri);
        if (iMatch == 1) {
            return "vnd.android.cursor.dir/indexables_xml_res";
        }
        if (iMatch == 2) {
            return "vnd.android.cursor.dir/indexables_raw";
        }
        if (iMatch == 3) {
            return "vnd.android.cursor.dir/non_indexables_key";
        }
        if (iMatch == 6) {
            return "vnd.android.cursor.dir/indexables_raw";
        }
        throw new IllegalArgumentException(b3.e("Unknown URI ", uri));
    }

    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        boolean z2;
        if (bundle != null) {
            this.f26119i.putInt("isDexMode", bundle.getInt("isDexMode", -1));
        }
        str.getClass();
        int i6 = 1;
        switch (str) {
            case "secGetVersion":
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putString("key_version", String.valueOf(1));
                return bundle;
            case "secGetAvailability":
                if (bundle == null) {
                    bundle = new Bundle();
                }
                String string = bundle.getString("preference_key", "");
                if (!TextUtils.isEmpty(string)) {
                    Cursor cursorK = bundle.containsKey("requiringConfigInfo") ? k(uh.a.f24100s, bundle) : f();
                    if (cursorK == null || cursorK.getCount() < 1) {
                        z2 = false;
                    } else {
                        while (true) {
                            if (!cursorK.moveToNext()) {
                                z2 = false;
                            } else if (string.equals(cursorK.getString(0))) {
                                z2 = true;
                            }
                        }
                    }
                    if (!z2) {
                        i6 = 0;
                    }
                }
                bundle.putInt("availability", i6);
                return bundle;
            case "secGetFingerprint":
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putString("key_fingerprint", j());
                return bundle;
            default:
                return super.call(str, str2, bundle);
        }
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final Uri insert(Uri uri, ContentValues contentValues) {
        throw new UnsupportedOperationException("Insert not supported");
    }

    public final Cursor e(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        try {
            switch (this.f26118h.match(uri)) {
                case 1:
                    return i();
                case 2:
                    return g();
                case 3:
                    return f();
                case 4:
                    return h();
                case 5:
                case 6:
                    return null;
                default:
                    throw new UnsupportedOperationException("Unknown Uri " + uri);
            }
        } catch (UnsupportedOperationException e3) {
            throw e3;
        } catch (Exception e10) {
            Log.e("IndexablesProvider", "Provider querying exception:", e10);
            return null;
        }
    }

    public abstract MatrixCursor f();

    public abstract Cursor g();

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        int iMatch = this.f26121k.match(uri);
        if (iMatch != 300) {
            return iMatch != 301 ? c(uri) : "vnd.android.cursor.dir/sec_variable_raw_data";
        }
        return "vnd.android.cursor.dir/sec_non_indexables_key";
    }

    public /* bridge */ /* synthetic */ Cursor h() {
        return null;
    }

    public abstract Cursor i();

    public abstract String j();

    public Cursor k(String[] strArr, Bundle bundle) {
        return f();
    }

    @Override // android.content.ContentProvider
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException("Update not supported");
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        Bundle bundle;
        Set<String> queryParameterNames;
        int i6;
        if (uri != null && (queryParameterNames = uri.getQueryParameterNames()) != null && !queryParameterNames.isEmpty()) {
            for (String str3 : queryParameterNames) {
                str3.getClass();
                if (str3.equals("isDexMode")) {
                    try {
                        i6 = Integer.parseInt(uri.getQueryParameter("isDexMode"));
                    } catch (NullPointerException | NumberFormatException e3) {
                        Log.e("SecSearchIndexablesProvider", "getValueAsInt() " + uri + " / " + e3);
                        i6 = -1;
                    }
                    this.f26119i.putInt("isDexMode", i6);
                }
            }
        }
        int iMatch = this.f26121k.match(uri);
        if (iMatch != 300) {
            if (iMatch != 301) {
                return e(uri, strArr, str, strArr2, str2);
            }
            return null;
        }
        Set<String> queryParameterNames2 = uri.getQueryParameterNames();
        if (queryParameterNames2 == null || queryParameterNames2.isEmpty()) {
            bundle = null;
        } else {
            bundle = new Bundle();
            for (String str4 : queryParameterNames2) {
                bundle.putString(str4, uri.getQueryParameter(str4));
            }
        }
        return k(null, bundle);
    }
}
