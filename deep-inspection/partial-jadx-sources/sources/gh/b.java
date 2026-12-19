package gh;

import android.support.v4.media.e;
import com.honeyspace.common.log.LoggingConstants;
import gi.k;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends hh.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ int f12214f = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f12215a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f12216b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f12217c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f12218d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f12219e;

    public b() {
        HashMap map = new HashMap();
        this.f12215a = map;
        this.f12216b = new ArrayList();
        this.f12217c = new ArrayList();
        this.f12218d = new ArrayList();
        this.f12219e = "";
        map.put("getClientInfo", new a(this, 2));
        map.put("backupPrepare", new a(this, 3));
        map.put("getItemKey", new a(this, 4));
        map.put("getFileMeta", new a(this, 5));
        map.put("backupItem", new a(this, 6));
        map.put("getFilePath", new a(this, 7));
        map.put("backupComplete", new a(this, 8));
        map.put("restorePrepare", new a(this, 9));
        map.put("restoreItem", new a(this, 10));
        map.put("restoreFile", new a(this, 0));
        map.put("restoreComplete", new a(this, 1));
    }

    public static void d(b bVar, Object obj) throws Throwable {
        ArrayList arrayList = bVar.f12216b;
        if (arrayList.size() > 0) {
            ch.c.c(LoggingConstants.VALUE_B, "remove restored data in previous failed restoring.. - " + arrayList.size());
            e.w(obj);
            throw null;
        }
        ArrayList<String> arrayList2 = bVar.f12217c;
        if (arrayList2.size() > 0) {
            ch.c.c(LoggingConstants.VALUE_B, "remove restored files in previous failed restoring.. - " + arrayList2.size());
            for (String str : arrayList2) {
                k.x(str + "_scloud_origin", str);
            }
            arrayList2.clear();
        }
        ArrayList<String> arrayList3 = bVar.f12218d;
        if (arrayList3.size() > 0) {
            for (String str2 : arrayList3) {
                File file = new File(str2);
                if (file.exists()) {
                    StringBuilder sbT = e.t("clearPreRestoredData() delete, name : ", str2, ", deleted : ");
                    sbT.append(file.delete());
                    ch.c.c(LoggingConstants.VALUE_B, sbT.toString());
                }
            }
            arrayList3.clear();
        }
    }

    public static void e(b bVar, int i6, String str) {
        if (i6 == 0) {
            bVar.f12216b.add(str);
            return;
        }
        if (i6 == 1) {
            bVar.f12218d.add(str);
        } else if (i6 != 2) {
            bVar.getClass();
        } else {
            bVar.f12217c.add(str);
        }
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) this.f12215a.get(str);
    }
}
