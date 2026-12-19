package zk;

import android.content.Context;
import android.content.res.Resources;
import android.view.GestureDetector;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static int f26425k = 34;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static int f26426l = 60;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static int f26427m = 26;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static int f26428n = 40;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f26429a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Context f26432d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GestureDetector f26433e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f f26434f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f26436h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f26437i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f26438j;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26430b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public w0.h f26431c = new d(this);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c f26435g = new c(this, (Object) null);

    public g(Context context, f fVar) {
        this.f26429a = 550;
        a aVar = new a(this);
        this.f26437i = false;
        this.f26434f = fVar;
        this.f26432d = context;
        Resources resources = context.getResources();
        this.f26429a = hk.j.c(context);
        resources.getDimensionPixelSize(R.dimen.gesture_expand_thresdhold);
        f26425k = resources.getDimensionPixelSize(R.dimen.gesture_revolving_threshold);
        f26427m = resources.getDimensionPixelSize(R.dimen.gesture_revolving_threshold_to_out_of_screen);
        f26426l = resources.getDimensionPixelSize(R.dimen.gesture_revolving_threshold_pen);
        f26428n = resources.getDimensionPixelSize(R.dimen.gesture_revolving_threshold_to_out_of_screen_pen);
        this.f26433e = new GestureDetector(context, aVar);
    }

    public static boolean f(g gVar, boolean z2, float f10) {
        gVar.getClass();
        return (f10 < 0.0f) ^ z2;
    }

    public static boolean g(g gVar, float f10) {
        gVar.getClass();
        return f10 == 0.0f;
    }
}
