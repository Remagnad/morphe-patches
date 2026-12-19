package com.samsung.android.lib.galaxyfinder.search.api;

import android.R;
import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.UriMatcher;
import android.content.pm.ProviderInfo;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Parcel;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.data.SharedDataConstants;
import hi.a;
import java.util.Arrays;
import kg.b;
import v0.c;

/* JADX INFO: loaded from: classes2.dex */
public abstract class SamsungSearchProvider extends ContentProvider {
    private static final String API_VERSION = "2.0.2";
    private static final int MATCH_SEARCH_CODE = 1;
    private static final String TAG = "SamsungSearchProvider";
    private ProviderInfo mInfo;
    private UriMatcher mMatcher;
    private String mProviderKey;

    private final String getApiVersion() {
        return API_VERSION;
    }

    private final Icon getModuleIconInternal() {
        Icon moduleIcon = getModuleIcon();
        if (moduleIcon != null) {
            return moduleIcon;
        }
        if (this.mInfo.icon != 0) {
            return Icon.createWithResource(getContext(), this.mInfo.icon);
        }
        Intent intentMakeAppLaunchIntent = makeAppLaunchIntent();
        if (intentMakeAppLaunchIntent != null) {
            try {
                ResolveInfo resolveInfoResolveActivity = getContext().getPackageManager().resolveActivity(intentMakeAppLaunchIntent, 0);
                if (resolveInfoResolveActivity != null) {
                    return Icon.createWithResource(getContext(), resolveInfoResolveActivity.getIconResource());
                }
            } catch (Exception e3) {
                a.i("Fail to get Icon from AppLaunchIntent", e3);
            }
        }
        return this.mInfo.getIconResource() != 0 ? Icon.createWithResource(getContext(), this.mInfo.getIconResource()) : Icon.createWithResource("android", R.drawable.sym_def_app_icon);
    }

    private final String getModuleLabelInternal() {
        String moduleLabel = getModuleLabel();
        if (!TextUtils.isEmpty(moduleLabel)) {
            return moduleLabel;
        }
        ProviderInfo providerInfo = this.mInfo;
        if (providerInfo.labelRes != 0) {
            return (String) providerInfo.loadLabel(getContext().getPackageManager());
        }
        Intent intentMakeAppLaunchIntent = makeAppLaunchIntent();
        if (intentMakeAppLaunchIntent != null) {
            try {
                ResolveInfo resolveInfoResolveActivity = getContext().getPackageManager().resolveActivity(intentMakeAppLaunchIntent, 0);
                if (resolveInfoResolveActivity != null) {
                    return (String) resolveInfoResolveActivity.loadLabel(getContext().getPackageManager());
                }
            } catch (Exception e3) {
                a.i("Fail to get Label from AppLaunchIntent", e3);
            }
        }
        return (String) this.mInfo.loadLabel(getContext().getPackageManager());
    }

    private boolean isSupportSearch() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final void attachInfo(Context context, ProviderInfo providerInfo) {
        this.mInfo = providerInfo;
        UriMatcher uriMatcher = new UriMatcher(-1);
        this.mMatcher = uriMatcher;
        uriMatcher.addURI(this.mInfo.authority, "v1/search", 1);
        this.mMatcher.addURI(this.mInfo.authority, null, 1);
        if (!providerInfo.exported) {
            throw new SecurityException("Provider must be exported");
        }
        if (!providerInfo.grantUriPermissions) {
            throw new SecurityException("Provider must grantUriPermissions");
        }
        if (!"com.samsung.android.provider.indexing.permission.ACCESS_PROVIDER".equals(providerInfo.readPermission)) {
            throw new SecurityException("Provider must be protected by READ_SEARCH_INDEXABLES");
        }
        if (TextUtils.isEmpty(getModuleKey())) {
            throw new IllegalArgumentException("This key should be set.");
        }
        this.mProviderKey = getModuleKey();
        if (!isSupportSearch()) {
            throw new IllegalStateException("One or more features must be supported.");
        }
        super.attachInfo(context, providerInfo);
    }

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        a.h(TAG, "call method: " + str);
        if (bundle == null) {
            bundle = new Bundle();
        }
        str.getClass();
        if (!str.equals("getInfo")) {
            return null;
        }
        bundle.putString("module_key", this.mProviderKey);
        bundle.putString("api_version", getApiVersion());
        bundle.putString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY, getModuleLabelInternal());
        bundle.putParcelable(ParserConstants.ATTR_ICON, getModuleIconInternal());
        bundle.putParcelable("launchIntent", makeAppLaunchIntent());
        bundle.putParcelable("legacySearchActivity", getLegacySearchActivity());
        bundle.putParcelable("inAppSearchActivity", makeInAppSearchIntent());
        return bundle;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        throw new UnsupportedOperationException("Delete not supported");
    }

    public ComponentName getLegacySearchActivity() {
        return null;
    }

    public Icon getModuleIcon() {
        return null;
    }

    public String getModuleKey() {
        return this.mInfo.packageName;
    }

    public String getModuleLabel() {
        return null;
    }

    public abstract kg.a getSearchResult(String str, int i6, CancellationSignal cancellationSignal);

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        if (this.mMatcher.match(uri) == 1) {
            return "vnd.android.cursor.dir/vnd.search";
        }
        throw new IllegalArgumentException(b3.e("Unknown URI ", uri));
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        throw new UnsupportedOperationException("Insert not supported");
    }

    public abstract Intent makeAppLaunchIntent();

    public abstract Intent makeInAppSearchIntent();

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return query(uri, strArr, str, strArr2, str2, null);
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException("Update not supported");
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2, CancellationSignal cancellationSignal) {
        String strDecode;
        int i6;
        String string;
        String strEncodeToString;
        if (this.mMatcher.match(uri) != 1) {
            throw new UnsupportedOperationException(b3.e("Unknown Uri ", uri));
        }
        if (!isSupportSearch()) {
            throw new UnsupportedOperationException(b3.e("Unsupported Uri ", uri));
        }
        try {
            strDecode = Uri.decode(uri.getQueryParameter("query"));
        } catch (Exception unused) {
            strDecode = null;
        }
        String queryParameter = uri.getQueryParameter("requestId");
        try {
            i6 = Integer.parseInt(uri.getQueryParameter("limit"));
        } catch (Exception unused2) {
            i6 = -1;
        }
        if (!TextUtils.isEmpty(strDecode) && !TextUtils.isEmpty(queryParameter)) {
            try {
                kg.a searchResult = getSearchResult(strDecode, i6, cancellationSignal);
                if (searchResult == null) {
                    try {
                        Log.d("SamSearch_SamsungSearchProvider", "SearchResult is NULL");
                    } catch (Exception unused3) {
                    }
                    searchResult = new b(strDecode);
                }
                String[] strArr3 = {"key", ParserConstants.ATTR_ICON, "text", "text2", "group", "view_payload", "action1_label", "action1_payload", "action2_label", "action2_payload", "action3_label", "action3_payload"};
                String[] strArrA = searchResult.a();
                Object[] objArrCopyOf = Arrays.copyOf(strArr3, strArrA.length + 12);
                System.arraycopy(strArrA, 0, objArrCopyOf, 12, strArrA.length);
                String[] strArr4 = (String[]) objArrCopyOf;
                searchResult.c();
                char c3 = 3;
                char c7 = 4;
                String[] strArr5 = (String[]) Arrays.copyOf(new String[]{API_VERSION, searchResult.f16535a, searchResult.b(), "1", String.valueOf(-1)}, strArr4.length);
                MatrixCursor matrixCursor = new MatrixCursor(strArr4);
                matrixCursor.addRow(strArr5);
                for (lg.a aVar : searchResult.f16537c) {
                    String[] strArr6 = new String[12];
                    strArr6[0] = aVar.f17088a;
                    Uri uri2 = aVar.f17091d;
                    strArr6[1] = uri2 != null ? uri2.toString() : null;
                    strArr6[2] = aVar.f17089b;
                    strArr6[c3] = aVar.f17090c;
                    strArr6[c7] = null;
                    c cVar = aVar.f17092e;
                    if (cVar != null) {
                        StringBuilder sb2 = new StringBuilder("intent://");
                        Intent intent = (Intent) cVar.f24167g;
                        if (intent != null) {
                            Parcel parcelObtain = Parcel.obtain();
                            intent.writeToParcel(parcelObtain, 0);
                            parcelObtain.setDataPosition(0);
                            byte[] bArrMarshall = parcelObtain.marshall();
                            parcelObtain.recycle();
                            strEncodeToString = Base64.encodeToString(bArrMarshall, 0);
                        } else {
                            Intent intentAddFlags = new Intent((String) cVar.f24163c).setClassName((String) cVar.f24164d, (String) cVar.f24165e).setData(Uri.parse((String) cVar.f24166f)).addFlags(cVar.f24162b);
                            Parcel parcelObtain2 = Parcel.obtain();
                            intentAddFlags.writeToParcel(parcelObtain2, 0);
                            parcelObtain2.setDataPosition(0);
                            byte[] bArrMarshall2 = parcelObtain2.marshall();
                            parcelObtain2.recycle();
                            strEncodeToString = Base64.encodeToString(bArrMarshall2, 0);
                        }
                        sb2.append(strEncodeToString);
                        string = sb2.toString();
                    } else {
                        string = null;
                    }
                    strArr6[5] = string;
                    aVar.a(0);
                    strArr6[6] = null;
                    aVar.b(0);
                    strArr6[7] = null;
                    aVar.a(1);
                    strArr6[8] = null;
                    aVar.b(1);
                    strArr6[9] = null;
                    aVar.a(2);
                    strArr6[10] = null;
                    aVar.b(2);
                    strArr6[11] = null;
                    Object[] objArrD = searchResult.d(aVar);
                    Object[] objArrCopyOf2 = Arrays.copyOf(strArr6, objArrD.length + 12);
                    System.arraycopy(objArrD, 0, objArrCopyOf2, 12, objArrD.length);
                    matrixCursor.addRow(objArrCopyOf2);
                    c3 = 3;
                    c7 = 4;
                }
                return matrixCursor;
            } catch (Exception e3) {
                try {
                    Log.d("SamSearch_SamsungSearchProvider", "SearchResult is fail", e3);
                } catch (Exception unused4) {
                }
            }
        }
        return null;
    }
}
