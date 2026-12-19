package y3;

import android.content.Context;
import g1.y;
import java.util.HashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes.dex */
public final class m implements f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile m f25934e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final ReentrantLock f25935f = new ReentrantLock();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f25936b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f25937c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CopyOnWriteArrayList f25938d;

    public m(Context context, i iVar) {
        this.f25936b = context;
        this.f25937c = iVar;
        l lVar = new l(this);
        this.f25938d = new CopyOnWriteArrayList();
        if (iVar != null) {
            iVar.c(lVar);
        }
        new HashMap();
        gi.k.G(new y(6, this));
    }
}
