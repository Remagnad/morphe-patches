package j8;

import android.appwidget.AppWidgetHost;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.SparseBooleanArray;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolderKt;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.GeneralSecurityException;
import java.util.HashMap;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14998e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14999h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final BnrUtils.BnrResult f15000i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public z0 f15001j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public t f15002k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h1 f15003l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public y f15004m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public g f15005n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public a f15006o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final SparseBooleanArray f15007p;

    public i0(Context context) {
        gi.k.m(context, "context");
        this.f14998e = context;
        this.f14999h = "RestoreManager";
        this.f15000i = new BnrUtils.BnrResult(0, 0, 0L, false, 8, null);
        this.f15007p = new SparseBooleanArray(2);
    }

    public static BnrUtils.BnrResult a(i0 i0Var, DisplayType displayType, String str, String str2, boolean z2, um.c cVar, int i6) {
        int i10;
        Closeable closeable;
        Throwable th2;
        InputStream inputStream;
        Closeable closeable2;
        int i11;
        String str3;
        DisplayType displayType2 = (i6 & 1) != 0 ? DisplayType.MAIN : displayType;
        boolean z3 = (i6 & 8) != 0 ? false : z2;
        BnrUtils.BnrResult bnrResult = i0Var.f15000i;
        gi.k.m(displayType2, "displayType");
        gi.k.m(str2, SALoggingUtils.SA_SOURCE);
        File file = new File(str.concat("/homescreen.exml"));
        boolean zD = gi.k.d(BnrUtils.AUTO_BACKUP_SOURCE, str2);
        Context context = i0Var.f14998e;
        if (zD) {
            SharedPreferences sharedPreferences = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
            gi.k.l(sharedPreferences, "context.getSharedPrefere…ODE_PRIVATE\n            )");
            if (displayType2 == DisplayType.COVER) {
                String str4 = "";
                String string = sharedPreferences.getString(BnrUtils.AUTO_BACKUP_FILE, "");
                if (string != null && (str3 = (String) dn.n.C0(0, string, String.valueOf('.'), false).get(0)) != null) {
                    str4 = str3;
                }
                file = new File(str + "/" + str4 + "_front.exml");
            } else {
                file = new File(com.honeyspace.ui.common.parser.a.k(str, "/", sharedPreferences.getString(BnrUtils.AUTO_BACKUP_FILE, null)));
            }
        } else if (displayType2 == DisplayType.COVER || (BnrUtils.INSTANCE.isFoldableToBarCoverRestore() && !z3)) {
            File file2 = new File(str.concat("/homescreen_front.exml"));
            if (file2.exists()) {
                file = file2;
            }
        }
        LogTagBuildersKt.info(i0Var, "execute with " + file);
        int i12 = 2;
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                Closeable closeable3 = (Closeable) cVar.invoke(fileInputStream);
                try {
                    InputStream inputStream2 = (InputStream) closeable3;
                    if (displayType2 != DisplayType.MAIN || z3) {
                        inputStream = inputStream2;
                        closeable2 = closeable3;
                    } else {
                        try {
                            new e0(context).q(str);
                            new e0(context).a();
                            inputStream = inputStream2;
                            closeable2 = closeable3;
                            try {
                                LogTagBuildersKt.infoToFile$default(i0Var, i0Var.f14998e, CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), "Clear WidgetHost before restore", null, 8, null);
                                new AppWidgetHost(context, 1024).deleteHost();
                                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                    new AppWidgetHost(context, HoneyAppWidgetHostHolderKt.COVER_HOST_ID).deleteHost();
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                i12 = 2;
                                i10 = i12;
                                closeable = closeable2;
                                th2 = th;
                                try {
                                    throw th2;
                                } catch (Throwable th4) {
                                    try {
                                        k9.c.l(closeable, th2);
                                        throw th4;
                                    } catch (Throwable th5) {
                                        th = th5;
                                        Throwable th6 = th;
                                        try {
                                            throw th6;
                                        } catch (Throwable th7) {
                                            try {
                                                k9.c.l(fileInputStream, th6);
                                                throw th7;
                                            } catch (Exception e3) {
                                                e = e3;
                                                i12 = i10;
                                                if (e instanceof RuntimeException ? true : e instanceof GeneralSecurityException ? true : e instanceof IOException) {
                                                    bnrResult.setResult(1);
                                                    bnrResult.setErrorCode(1);
                                                    LogTagBuildersKt.warn(i0Var, "Error occurred while generate XML " + e);
                                                } else {
                                                    bnrResult.setResult(1);
                                                    bnrResult.setErrorCode(i12);
                                                    LogTagBuildersKt.warn(i0Var, "Error occurred while generate XML " + e);
                                                }
                                                return bnrResult;
                                            }
                                        }
                                    }
                                }
                            }
                        } catch (Throwable th8) {
                            th = th8;
                            closeable2 = closeable3;
                            i10 = i12;
                            closeable = closeable2;
                            th2 = th;
                            throw th2;
                        }
                    }
                    if (inputStream != null) {
                        try {
                            XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                            xmlPullParserNewPullParser.setInput(inputStream, "utf-8");
                            mm.f[] fVarArr = new mm.f[3];
                            h0 h0Var = h0.ONE_UI;
                            Boolean bool = Boolean.FALSE;
                            fVarArr[0] = new mm.f(h0Var, bool);
                            fVarArr[1] = new mm.f(h0.HOME_ONLY, bool);
                            i11 = 2;
                            try {
                                fVarArr[2] = new mm.f(h0.EASY, bool);
                                i0Var.b(xmlPullParserNewPullParser, displayType2, nm.u.t0(fVarArr), z3);
                                i12 = 2;
                            } catch (Throwable th9) {
                                th = th9;
                                i12 = i11;
                                i10 = i12;
                                closeable = closeable2;
                                th2 = th;
                                throw th2;
                            }
                        } catch (Throwable th10) {
                            th = th10;
                            i12 = 2;
                            i10 = i12;
                            closeable = closeable2;
                            th2 = th;
                            throw th2;
                        }
                    } else {
                        i12 = 2;
                    }
                    try {
                        if (bnrResult.getResult() == 1) {
                            try {
                                bnrResult.setErrorCode(3);
                            } catch (Throwable th11) {
                                th = th11;
                                i11 = i12;
                                i12 = i11;
                                i10 = i12;
                                closeable = closeable2;
                                th2 = th;
                                throw th2;
                            }
                        }
                        k9.c.l(closeable2, null);
                        k9.c.l(fileInputStream, null);
                        return bnrResult;
                    } catch (Throwable th12) {
                        th = th12;
                        closeable = closeable2;
                        i10 = i12;
                        th2 = th;
                        throw th2;
                    }
                } catch (Throwable th13) {
                    th = th13;
                    closeable = closeable3;
                }
            } catch (Throwable th14) {
                th = th14;
                i10 = i12;
            }
        } catch (Exception e10) {
            e = e10;
        }
    }

    public static void c(String str, HashMap map) {
        if (dn.n.h0(str, "homeOnly", false)) {
            map.put(h0.HOME_ONLY, Boolean.TRUE);
        } else if (dn.n.h0(str, "easy", false)) {
            map.put(h0.EASY, Boolean.TRUE);
        } else {
            map.put(h0.ONE_UI, Boolean.TRUE);
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x009c  */
    public final void b(XmlPullParser xmlPullParser, DisplayType displayType, HashMap map, boolean z2) throws Throwable {
        boolean z3;
        Context context = this.f14998e;
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("com.sec.android.app.launcher.prefs.PostPosition", 0).edit();
        if (editorEdit != null) {
            editorEdit.clear();
            editorEdit.apply();
            LogTagBuildersKt.info(this, "postPosition sharedPref deleted successfully");
        }
        this.f15001j = new z0(context, displayType);
        this.f15002k = new t(context, displayType, map);
        this.f15005n = new g(context, displayType, map);
        this.f15003l = new h1(context, displayType, map);
        this.f15004m = new y(context, displayType, map);
        this.f15006o = new a(context, displayType, map);
        try {
            int depth = xmlPullParser.getDepth();
            while (true) {
                int next = xmlPullParser.next();
                if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                    return;
                }
                if (next == 2) {
                    String name = xmlPullParser.getName();
                    LogTagBuildersKt.info(this, "tag " + name);
                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                        gi.k.l(name, "tagName");
                        if (dn.n.h0(name, "_full_sync_backup", false)) {
                            name = dn.n.x0(name);
                            c(name, map);
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                    } else {
                        z3 = false;
                    }
                    gi.k.l(name, "tagName");
                    boolean zH0 = dn.n.h0(name, "from_iOS", false);
                    SharedPreferences.Editor editorEdit2 = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
                    editorEdit2.putBoolean(BnrUtils.RESTORED_FROM_IOS, zH0);
                    editorEdit2.apply();
                    z0 z0Var = this.f15001j;
                    if (z0Var == null) {
                        gi.k.Z("settingRestoreParser");
                        throw null;
                    }
                    z0Var.b(xmlPullParser, zH0);
                    if (!z2) {
                        t tVar = this.f15002k;
                        if (tVar == null) {
                            gi.k.Z("homeLayoutRestoreParser");
                            throw null;
                        }
                        tVar.b(name, xmlPullParser, z3);
                        g gVar = this.f15005n;
                        if (gVar == null) {
                            gi.k.Z("appsLayoutRestoreParser");
                            throw null;
                        }
                        gVar.a(name, xmlPullParser, z3);
                        boolean zD = gi.k.d("home", name);
                        h0 h0Var = h0.ONE_UI;
                        SparseBooleanArray sparseBooleanArray = this.f15007p;
                        if (zD) {
                            sparseBooleanArray.put(0, true);
                            h1 h1Var = this.f15003l;
                            if (h1Var == null) {
                                gi.k.Z("workspaceItemRestoreParser");
                                throw null;
                            }
                            t tVar2 = this.f15002k;
                            if (tVar2 == null) {
                                gi.k.Z("homeLayoutRestoreParser");
                                throw null;
                            }
                            h1Var.E(xmlPullParser, tVar2.a(h0Var), h0Var, z3);
                        } else if (gi.k.d(ParserConstants.TAG_HOTSEAT, name)) {
                            if (!sparseBooleanArray.get(0)) {
                                sparseBooleanArray.put(0, true);
                                h1 h1Var2 = this.f15003l;
                                if (h1Var2 == null) {
                                    gi.k.Z("workspaceItemRestoreParser");
                                    throw null;
                                }
                                t tVar3 = this.f15002k;
                                if (tVar3 == null) {
                                    gi.k.Z("homeLayoutRestoreParser");
                                    throw null;
                                }
                                h1Var2.v(h0Var, tVar3.a(h0Var));
                            }
                            y yVar = this.f15004m;
                            if (yVar == null) {
                                gi.k.Z("hotseatItemRestoreParser");
                                throw null;
                            }
                            yVar.B(xmlPullParser, h0Var, z3);
                        } else if (gi.k.d(ParserConstants.APPS_PARSER_ROOT_TAG, name)) {
                            if (!sparseBooleanArray.get(0)) {
                                h1 h1Var3 = this.f15003l;
                                if (h1Var3 == null) {
                                    gi.k.Z("workspaceItemRestoreParser");
                                    throw null;
                                }
                                t tVar4 = this.f15002k;
                                if (tVar4 == null) {
                                    gi.k.Z("homeLayoutRestoreParser");
                                    throw null;
                                }
                                h1Var3.v(h0Var, tVar4.a(h0Var));
                            }
                            a aVar = this.f15006o;
                            if (aVar == null) {
                                gi.k.Z("applistItemRestoreParser");
                                throw null;
                            }
                            aVar.x(xmlPullParser, h0Var, z3);
                        }
                        boolean zD2 = gi.k.d("homeOnly", name);
                        h0 h0Var2 = h0.HOME_ONLY;
                        if (zD2) {
                            h1 h1Var4 = this.f15003l;
                            if (h1Var4 == null) {
                                gi.k.Z("workspaceItemRestoreParser");
                                throw null;
                            }
                            t tVar5 = this.f15002k;
                            if (tVar5 == null) {
                                gi.k.Z("homeLayoutRestoreParser");
                                throw null;
                            }
                            h1Var4.E(xmlPullParser, tVar5.a(h0Var2), h0Var2, z3);
                        } else if (gi.k.d("hotseat_homeOnly", name)) {
                            y yVar2 = this.f15004m;
                            if (yVar2 == null) {
                                gi.k.Z("hotseatItemRestoreParser");
                                throw null;
                            }
                            yVar2.B(xmlPullParser, h0Var2, z3);
                        }
                        boolean zD3 = gi.k.d("home_easy", name);
                        h0 h0Var3 = h0.EASY;
                        if (zD3) {
                            sparseBooleanArray.put(2, true);
                            h1 h1Var5 = this.f15003l;
                            if (h1Var5 == null) {
                                gi.k.Z("workspaceItemRestoreParser");
                                throw null;
                            }
                            t tVar6 = this.f15002k;
                            if (tVar6 == null) {
                                gi.k.Z("homeLayoutRestoreParser");
                                throw null;
                            }
                            h1Var5.E(xmlPullParser, tVar6.a(h0Var3), h0Var3, z3);
                        } else if (gi.k.d("hotseat_easy", name)) {
                            if (!sparseBooleanArray.get(2)) {
                                sparseBooleanArray.put(2, true);
                                h1 h1Var6 = this.f15003l;
                                if (h1Var6 == null) {
                                    gi.k.Z("workspaceItemRestoreParser");
                                    throw null;
                                }
                                t tVar7 = this.f15002k;
                                if (tVar7 == null) {
                                    gi.k.Z("homeLayoutRestoreParser");
                                    throw null;
                                }
                                h1Var6.v(h0Var3, tVar7.a(h0Var3));
                            }
                            y yVar3 = this.f15004m;
                            if (yVar3 == null) {
                                gi.k.Z("hotseatItemRestoreParser");
                                throw null;
                            }
                            yVar3.B(xmlPullParser, h0Var3, z3);
                        } else if (gi.k.d("appOrder_easy", name)) {
                            if (!sparseBooleanArray.get(2)) {
                                h1 h1Var7 = this.f15003l;
                                if (h1Var7 == null) {
                                    gi.k.Z("workspaceItemRestoreParser");
                                    throw null;
                                }
                                t tVar8 = this.f15002k;
                                if (tVar8 == null) {
                                    gi.k.Z("homeLayoutRestoreParser");
                                    throw null;
                                }
                                h1Var7.v(h0Var3, tVar8.a(h0Var3));
                            }
                            a aVar2 = this.f15006o;
                            if (aVar2 == null) {
                                gi.k.Z("applistItemRestoreParser");
                                throw null;
                            }
                            aVar2.x(xmlPullParser, h0Var3, z3);
                        } else {
                            continue;
                        }
                    } else if (gi.k.d(name, "viewType_appOrder")) {
                        g gVar2 = this.f15005n;
                        if (gVar2 == null) {
                            gi.k.Z("appsLayoutRestoreParser");
                            throw null;
                        }
                        gVar2.a(name, xmlPullParser, z3);
                    } else {
                        continue;
                    }
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e3);
        } catch (XmlPullParserException e10) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e10);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14999h;
    }
}
