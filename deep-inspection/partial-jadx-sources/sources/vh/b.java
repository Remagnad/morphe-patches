package vh;

import android.content.Context;
import android.net.Uri;
import android.support.v4.media.n;
import android.util.ArrayMap;
import androidx.lifecycle.LiveData;
import java.lang.ref.WeakReference;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends LiveData implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f24557e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24558a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f24559b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n0.f f24560c = new n0.f(10, this);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Executor f24561d;

    public b(Context context, Uri uri, Executor executor) {
        this.f24558a = context;
        this.f24559b = uri;
        this.f24561d = executor == null ? Executors.newSingleThreadExecutor() : executor;
    }

    @Override // androidx.lifecycle.LiveData
    public final void onActive() {
        super.onActive();
        if (this.f24559b != null) {
            Context context = this.f24558a;
            if (n.f585j == null) {
                n.f585j = new n(context);
            }
            n nVar = n.f585j;
            Uri uri = this.f24559b;
            Executor executor = this.f24561d;
            n0.f fVar = this.f24560c;
            nVar.getClass();
            e eVar = new e(nVar, uri, executor, fVar);
            x0.d dVar = new x0.d(uri, fVar);
            synchronized (((ArrayMap) nVar.f588i)) {
                try {
                    e eVar2 = (e) ((ArrayMap) nVar.f588i).put(dVar, eVar);
                    if (eVar2 != null) {
                        ((Context) ((WeakReference) eVar2.f24570e.f587h).get()).getContentResolver().unregisterContentObserver(eVar2.f24569d);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            StringBuilder sb2 = new StringBuilder("startListening: uri=");
            Uri uri2 = eVar.f24566a;
            sb2.append(uri2);
            tm.a.R("CommandListerImpl", sb2.toString());
            ((Context) ((WeakReference) nVar.f587h).get()).getContentResolver().registerContentObserver(uri2, true, eVar.f24569d);
            this.f24561d.execute(new a(this, 1));
        }
    }

    @Override // androidx.lifecycle.LiveData
    public final void onInactive() {
        super.onInactive();
        if (this.f24559b != null) {
            Context context = this.f24558a;
            if (n.f585j == null) {
                n.f585j = new n(context);
            }
            n nVar = n.f585j;
            Uri uri = this.f24559b;
            n0.f fVar = this.f24560c;
            synchronized (((ArrayMap) nVar.f588i)) {
                e eVar = (e) ((ArrayMap) nVar.f588i).remove(new x0.d(uri, fVar));
                if (eVar != null) {
                    ((Context) ((WeakReference) eVar.f24570e.f587h).get()).getContentResolver().unregisterContentObserver(eVar.f24569d);
                }
            }
        }
        tm.a.R("CommandLiveDataImpl", "onInactive: " + this + this.f24559b);
    }
}
