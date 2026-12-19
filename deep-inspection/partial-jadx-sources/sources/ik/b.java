package ik;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.support.v4.media.j;
import android.widget.ImageView;
import java.lang.ref.WeakReference;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f14557b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Resources f14558c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f14556a = new Handler();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14560e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f14561f = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f14559d = new a(TimeUnit.SECONDS, new LinkedBlockingQueue());

    public b(Context context) {
        this.f14557b = context;
        this.f14558c = context.getResources();
    }

    public final void a(ImageView imageView, f fVar) {
        Drawable drawable;
        zh.a aVar = new zh.a(imageView, fVar);
        if (zh.a.b(aVar)) {
            e eVar = e.f14563b;
            String strValueOf = String.valueOf(aVar.h().getUid());
            eVar.getClass();
            synchronized (eVar.f14565a) {
                drawable = (Drawable) eVar.f14565a.get(strValueOf);
            }
            if (drawable != null) {
                ((ImageView) ((WeakReference) aVar.f26391h).get()).setImageDrawable(drawable);
            } else {
                if (this.f14559d.isShutdown()) {
                    return;
                }
                this.f14559d.submit(new j(11, this, aVar));
            }
        }
    }
}
