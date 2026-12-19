package j3;

import android.graphics.Paint;
import android.view.View;
import android.view.ViewParent;
import java.util.WeakHashMap;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f14721e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f14722h;

    public b(h hVar, View view) {
        this.f14722h = hVar;
        this.f14721e = view;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view = this.f14721e;
        ViewParent parent = view.getParent();
        h hVar = this.f14722h;
        if (parent == hVar) {
            view.setLayerType(0, null);
            hVar.getClass();
            Paint paint = ((d) view.getLayoutParams()).f14728d;
            WeakHashMap weakHashMap = y0.f25901a;
            l0.i(view, paint);
        }
        hVar.f14759z.remove(this);
    }
}
