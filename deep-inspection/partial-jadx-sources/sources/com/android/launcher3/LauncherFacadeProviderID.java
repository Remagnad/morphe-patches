package com.android.launcher3;

import android.appwidget.AppWidgetHost;
import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import android.text.TextUtils;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.ui.common.widget.WidgetConstant;
import dagger.hilt.EntryPoints;
import gi.k;
import gl.t;
import k3.i;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.j;
import t4.d;
import t4.e;
import t4.f;
import t4.g;
import u4.n;
import u4.o;
import v4.b;

/* JADX INFO: loaded from: classes.dex */
public final class LauncherFacadeProviderID extends ContentProvider implements LogTag {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Uri f4812n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f4813e = "LauncherFacadeProviderID";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f4814h = k.G(new d(this, 0));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f4815i = k.G(new e(this));

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f4816j = k.G(new d(this, 2));

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f4817k = k.G(new com.android.launcher3.a(this));

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f4818l = k.G(new d(this, 3));

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f4819m = k.G(new d(this, 1));

    public interface a {
    }

    static {
        Uri uri = Uri.parse("content://com.sec.android.app.launcher.settings.id/appWidgetUnbind");
        k.l(uri, "parse(\"content://$AUTHORITY/appWidgetUnbind\")");
        f4812n = uri;
    }

    public final HoneyDataSource a() {
        return (HoneyDataSource) this.f4815i.getValue();
    }

    public final b b() {
        return (b) this.f4819m.getValue();
    }

    public final void c() {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new f(this, null), 3, null);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:56:0x0176  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Instruction removed from duplicated block: B:56:0x0176, please report this as an issue */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        PackageManager packageManager;
        k.m(str, "method");
        String nameForUid = null;
        if (getContext() == null) {
            return null;
        }
        int callingUid = Binder.getCallingUid();
        if (callingUid == Process.myUid()) {
            return super.call(str, str2, bundle);
        }
        Context context = getContext();
        k.j(context);
        n nVar = (n) ((t) ((o) EntryPoints.get(context.getApplicationContext(), o.class))).Y.get();
        Context context2 = getContext();
        if (context2 != null && (packageManager = context2.getPackageManager()) != null) {
            nameForUid = packageManager.getNameForUid(callingUid);
        }
        StringBuilder sbM = i4.e.m("call - ", nameForUid, ", ", str, ", ");
        sbM.append(str2);
        LogTagBuildersKt.info(this, sbM.toString());
        Bundle bundle2 = new Bundle(1);
        switch (str.hashCode()) {
            case -1166462073:
                if (str.equals("checkPrefExists")) {
                    c();
                    bundle2.putBoolean("checkPrefExists", true);
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            case -876587231:
                if (!str.equals("numScreens")) {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                } else if (bundle != null) {
                    int i6 = bundle.getInt("numScreens");
                    SharedPreferences.Editor editorEdit = b().f24216a.edit();
                    editorEdit.putInt("numScreens_HomeApps", i6);
                    editorEdit.apply();
                } else {
                    bundle2.putInt("numScreens", b().f24216a.getInt("numScreens_HomeApps", -1));
                }
                return bundle2;
            case -499294171:
                if (str.equals("isFoldable")) {
                    bundle2.putBoolean("isFoldable", Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME());
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            case -93350990:
                if (str.equals("launcherStatus")) {
                    boolean zIsEmpty = a().getAllHoneyGroupData().isEmpty();
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID [SPRINT]LauncherStatus, needed = " + zIsEmpty);
                    bundle2.putInt("launcherStatus", !zIsEmpty ? 1 : 0);
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            case 268333907:
                if (str.equals("initPref")) {
                    c();
                    bundle2.putBoolean("initPref", true);
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            case 318032999:
                if (str.equals("gridSize")) {
                    int[] iArr = new int[2];
                    if (str2 == null) {
                        str2 = "";
                    }
                    Object obj = nVar.a("get_home_cell_dimension", str2, bundle).get();
                    k.l(obj, "externalMethodFactory.cr…                  ).get()");
                    Bundle bundle3 = (Bundle) obj;
                    int i10 = bundle3.getInt("cols", 0);
                    int i11 = bundle3.getInt("rows", 0);
                    iArr[0] = i10;
                    iArr[1] = i11;
                    bundle2.putIntArray("gridSize", iArr);
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            case 958074381:
                if (!str.equals("defaultScreen")) {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                } else if (bundle != null) {
                    int i12 = bundle.getInt("defaultScreen");
                    SharedPreferences.Editor editorEdit2 = b().f24216a.edit();
                    editorEdit2.putInt("defaultScreen_HomeApps", i12);
                    editorEdit2.apply();
                } else {
                    bundle2.putInt("defaultScreen", b().f24216a.getInt("defaultScreen_HomeApps", -1));
                }
                return bundle2;
            case 1369102655:
                if (str.equals("createPref")) {
                    c();
                    bundle2.putBoolean("createPref", true);
                } else {
                    LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                }
                return bundle2;
            default:
                LogTagBuildersKt.info(this, "LauncherFacadeProviderID  else = " + bundle2 + "  method = " + str);
                return bundle2;
        }
    }

    public final void d(Uri uri) {
        String queryParameter = uri.getQueryParameter("notify");
        if (queryParameter == null || k.d(ParserConstants.VALUE_TRUE, queryParameter)) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new g(this, null), 3, null);
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        String str2;
        k.m(uri, "uri");
        if (!k.d(f4812n, uri)) {
            String str3 = uri.getPathSegments().get(0);
            k3.b writableDatabase = ((SpaceDB) this.f4816j.getValue()).h().getWritableDatabase();
            k.l(str3, "table");
            int iC = writableDatabase.c(str3, str, strArr);
            if (iC > 0) {
                d(uri);
            }
            return iC;
        }
        AppWidgetHost appWidgetHost = new AppWidgetHost(requireContext(), 1024);
        if (strArr == null || (str2 = strArr[0]) == null) {
            str2 = "0";
        }
        Integer numValueOf = Integer.valueOf(str2);
        k.l(numValueOf, "valueOf(selectionArgs?.get(0) ?: \"0\")");
        appWidgetHost.deleteAppWidgetId(numValueOf.intValue());
        return 1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4813e;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        String str;
        String strH;
        k.m(uri, "uri");
        if (uri.getPathSegments().size() == 1) {
            String str2 = uri.getPathSegments().get(0);
            k.l(str2, "uri.pathSegments[0]");
            str = str2;
            strH = "";
        } else {
            String str3 = uri.getPathSegments().get(0);
            k.l(str3, "uri.pathSegments[0]");
            str = str3;
            strH = i4.e.h("id=", ContentUris.parseId(uri));
        }
        return TextUtils.isEmpty(strH) ? "vnd.android.cursor.dir/".concat(str) : "vnd.android.cursor.item/".concat(str);
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        String asString;
        Integer asInteger;
        Integer asInteger2;
        k.m(uri, "uri");
        if (contentValues == null) {
            return null;
        }
        String queryParameter = uri.getQueryParameter("initId");
        if (queryParameter != null && k.d(queryParameter, ParserConstants.VALUE_TRUE) && ((asInteger2 = contentValues.getAsInteger("id")) == null || asInteger2.intValue() == 0)) {
            String str = uri.getPathSegments().get(0);
            if (k.d(str, ParserConstants.TAG_ITEM)) {
                contentValues.put("id", Integer.valueOf(a().getNewHoneyId()));
            } else if (k.d(str, "item_group")) {
                contentValues.put("id", Integer.valueOf(a().getNewHoneyGroupId()));
            }
        }
        if (contentValues.getAsString(SALogging.Constants.Detail.KEY_TYPE) != null && (asString = contentValues.getAsString(SALogging.Constants.Detail.KEY_TYPE)) != null && k.d(asString, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME) && contentValues.containsKey("app_widget_id") && contentValues.getAsInteger("app_widget_id") != null && (asInteger = contentValues.getAsInteger("app_widget_id")) != null && asInteger.intValue() == -1) {
            if (!contentValues.containsKey("component") && contentValues.containsKey("widgetPkgName")) {
                String strFlattenToShortString = new ComponentName(contentValues.getAsString("widgetPkgName"), contentValues.getAsString("widgetClsName")).flattenToShortString();
                k.l(strFlattenToShortString, "ComponentName(\n         … ).flattenToShortString()");
                contentValues.put("component", strFlattenToShortString);
            }
            contentValues.remove("app_widget_id");
        }
        if (contentValues.containsKey("widgetPkgName")) {
            contentValues.remove("widgetPkgName");
        }
        if (contentValues.containsKey("widgetClsName")) {
            contentValues.remove("widgetClsName");
        }
        Integer asInteger3 = contentValues.getAsInteger("id");
        k.l(asInteger3, "initialValues.getAsInteger(\"id\")");
        if (asInteger3.intValue() < 0) {
            return null;
        }
        String str2 = uri.getPathSegments().get(0);
        k3.b writableDatabase = ((SpaceDB) this.f4816j.getValue()).h().getWritableDatabase();
        k.l(str2, "table");
        long jF = writableDatabase.F(str2, 5, contentValues);
        if (jF < 0) {
            return null;
        }
        Uri uriWithAppendedId = ContentUris.withAppendedId(uri, jF);
        k.l(uriWithAppendedId, "withAppendedId(uri, rowId)");
        d(uriWithAppendedId);
        return uriWithAppendedId;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        String str3 = uri.getPathSegments().get(0);
        int i6 = i.f16054f;
        k.l(str3, "table");
        i iVar = new i(str3);
        iVar.f16056b = strArr;
        iVar.f16057c = str;
        iVar.f16058d = strArr2;
        iVar.f16059e = str2;
        k3.b readableDatabase = ((SpaceDB) this.f4816j.getValue()).h().getReadableDatabase();
        StringBuilder sb2 = new StringBuilder(120);
        sb2.append("SELECT ");
        String[] strArr3 = iVar.f16056b;
        boolean z2 = true;
        if (strArr3 != null) {
            if (!(strArr3.length == 0)) {
                z2 = false;
            }
        }
        if (z2) {
            sb2.append("* ");
        } else {
            k.j(strArr3);
            int length = strArr3.length;
            for (int i10 = 0; i10 < length; i10++) {
                String str4 = strArr3[i10];
                if (i10 > 0) {
                    sb2.append(", ");
                }
                sb2.append(str4);
            }
            sb2.append(' ');
        }
        sb2.append("FROM ");
        sb2.append(iVar.f16055a);
        i.a(sb2, " WHERE ", iVar.f16057c);
        i.a(sb2, " GROUP BY ", null);
        i.a(sb2, " HAVING ", null);
        i.a(sb2, " ORDER BY ", iVar.f16059e);
        i.a(sb2, " LIMIT ", null);
        String string = sb2.toString();
        k.l(string, "StringBuilder(capacity).…builderAction).toString()");
        return readableDatabase.v(new k3.a(string, iVar.f16058d));
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        int iA = 0;
        String str2 = uri.getPathSegments().get(0);
        if (contentValues != null) {
            k3.b writableDatabase = ((SpaceDB) this.f4816j.getValue()).h().getWritableDatabase();
            k.l(str2, "table");
            iA = writableDatabase.A(str2, 5, contentValues, str, strArr);
        }
        if (iA > 0) {
            d(uri);
        }
        return iA;
    }
}
