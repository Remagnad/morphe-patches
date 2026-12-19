package bh;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f3812c = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List f3813b = new ArrayList();

    public c() {
        this.f3814a.put("backupPrepare", new b(this, 0));
        this.f3814a.put("getKeyAndDate", new b(this, 1));
        this.f3814a.put("backup", new b(this, 2));
        this.f3814a.put("backupComplete", new b(this, 3));
        this.f3814a.put("restorePrepare", new b(this, 4));
        this.f3814a.put("restore", new b(this, 5));
        this.f3814a.put("downloadComplete", new b(this, 6));
        this.f3814a.put("restoreFile", new a(this, 1));
        this.f3814a.put("restoreComplete", new b(this, 7));
        this.f3814a.put("requestCancel", new a(this, 0));
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }
}
