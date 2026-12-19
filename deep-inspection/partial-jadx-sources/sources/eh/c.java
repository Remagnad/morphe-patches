package eh;

import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends hh.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f9837c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f9838a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f9839b;

    public c() {
        HashMap map = new HashMap();
        this.f9838a = map;
        this.f9839b = new ArrayList();
        new ArrayList();
        map.put("backupPrepare", new b(this, 7));
        map.put("getFileMeta", new b(this, 8));
        map.put("backupComplete", new b(this, 9));
        map.put("restorePrepare", new b(this, 10));
        map.put("transactionBegin", new b(this, 11));
        map.put("getFileList", new b(this, 12));
        map.put("getLargeFileList", new b(this, 13));
        map.put("getLargeHashList", new b(this, 14));
        map.put("restoreFile", new b(this, 15));
        map.put("transactionEnd", new b(this, 0));
        map.put("restoreComplete", new b(this, 1));
        map.put("deleteRestoreFile", new b(this, 2));
        map.put("checkAndUpdateReuseDB", new b(this, 3));
        map.put("completeFile", new b(this, 4));
        map.put("clearReuseFileDB", new b(this, 5));
        map.put("requestCancel", new b(this, 6));
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) this.f9838a.get(str);
    }
}
