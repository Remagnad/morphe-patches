package sl;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.SemSystemProperties;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.dump.EngineeringMode;
import f9.p1;
import gi.k;
import java.io.PrintWriter;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p1 f22621e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22622h = "DumpForGCIM";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22623i = "\t";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Uri f22624j = Uri.parse("content://com.google.settings/partner");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f22625k = FlagManager.EXTRA_NAME;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f22626l = "value";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f22627m = "search_client_id";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f22628n = "com.google.android.googlequicksearchbox";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f22629o = "com.baidu.searchbox";

    public b(p1 p1Var) {
        this.f22621e = p1Var;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:38:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:41:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:42:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:44:0x00e2  */
    /* JADX WARN: Instruction removed from duplicated block: B:41:0x00c7, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:44:0x00e2, please report this as an issue */
    public final void a(Context context, PrintWriter printWriter) {
        String strConcat;
        String strQ;
        String str;
        String strS;
        boolean zD;
        String str2;
        k.m(context, "context");
        k.m(printWriter, "writer");
        if (EngineeringMode.INSTANCE.isAllowed(context)) {
            printWriter.println("FINDER DUMP FOR SEARCH INFO ...");
            try {
                Cursor cursorQuery = context.getContentResolver().query(this.f22624j, null, this.f22625k + " = ? ", new String[]{this.f22627m}, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            strConcat = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(this.f22626l));
                            k9.c.l(cursorQuery, null);
                        }
                        if (strConcat != null || strConcat.length() == 0) {
                            strQ = null;
                        } else {
                            strQ = android.support.v4.media.e.q("client=", strConcat);
                        }
                        str = this.f22628n;
                        h0 h0Var = new h0(str, strQ);
                        String strU = h0Var.u();
                        strS = h0Var.s();
                        zD = k.d(strS, this.f22629o);
                        str2 = this.f22623i;
                        if (zD) {
                            if (k.d(strS, str)) {
                                printWriter.println(str2 + "Default search with Google");
                            }
                            printWriter.println();
                            z zVar = new z();
                            zVar.f16619e = "";
                            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new a(this, zVar, null), 3, null);
                            printWriter.println(str2 + "Search Provider List :");
                            printWriter.println((String) zVar.f16619e);
                        }
                        printWriter.println(str2 + "Default search with Baidu");
                        printWriter.println(str2 + "Search URL :");
                        printWriter.println(str2 + str2 + strU);
                        printWriter.println();
                        z zVar2 = new z();
                        zVar2.f16619e = "";
                        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new a(this, zVar2, null), 3, null);
                        printWriter.println(str2 + "Search Provider List :");
                        printWriter.println((String) zVar2.f16619e);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
                k9.c.l(cursorQuery, null);
            } catch (Exception e3) {
                LogTagBuildersKt.info(this, "fail to get cid: " + e3);
            }
            String str3 = SemSystemProperties.get("ro.com.google.clientidbase.ms");
            k.l(str3, "get(\"ro.com.google.clientidbase.ms\")");
            if (str3.length() > 0) {
                boolean z2 = ki.c.f16551a;
                strConcat = (ki.b.b() ? "tablet-" : "ms-").concat(str3);
            } else {
                strConcat = null;
            }
            if (strConcat != null || strConcat.length() == 0) {
                strQ = android.support.v4.media.e.q("client=", strConcat);
            } else {
                strQ = null;
            }
            str = this.f22628n;
            h0 h0Var2 = new h0(str, strQ);
            String strU2 = h0Var2.u();
            strS = h0Var2.s();
            zD = k.d(strS, this.f22629o);
            str2 = this.f22623i;
            if (zD) {
                if (k.d(strS, str)) {
                    printWriter.println(str2 + "Default search with Google");
                }
                printWriter.println();
                z zVar3 = new z();
                zVar3.f16619e = "";
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new a(this, zVar3, null), 3, null);
                printWriter.println(str2 + "Search Provider List :");
                printWriter.println((String) zVar3.f16619e);
            }
            printWriter.println(str2 + "Default search with Baidu");
            printWriter.println(str2 + "Search URL :");
            printWriter.println(str2 + str2 + strU2);
            printWriter.println();
            z zVar4 = new z();
            zVar4.f16619e = "";
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new a(this, zVar4, null), 3, null);
            printWriter.println(str2 + "Search Provider List :");
            printWriter.println((String) zVar4.f16619e);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22622h;
    }
}
