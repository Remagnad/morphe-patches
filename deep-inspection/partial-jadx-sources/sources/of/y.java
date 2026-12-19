package of;

import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.graphics.Paint;
import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f19375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Resources f19376b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final um.a f19377c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final um.c f19378d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ValueAnimator f19379e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ValueAnimator f19380f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Paint f19381g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19382h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f19383i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f19384j;

    public y(View view, Resources resources, um.a aVar, z zVar) {
        gi.k.m(resources, "resources");
        gi.k.m(aVar, "updateCallBack");
        this.f19375a = view;
        this.f19376b = resources;
        this.f19377c = aVar;
        this.f19378d = zVar;
        this.f19379e = new ValueAnimator();
        this.f19380f = new ValueAnimator();
        this.f19381g = new Paint(1);
        this.f19382h = resources.getColor(R.color.widget_preview_bg_color, null);
        this.f19383i = 0.9f;
    }

    public final void a() {
        if (this.f19379e.isRunning()) {
            this.f19379e.cancel();
        }
        if (this.f19380f.isRunning()) {
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(200L);
        valueAnimatorOfFloat.addUpdateListener(new x(this, this.f19383i, 0.9f, this.f19384j, 0.0f));
        valueAnimatorOfFloat.addListener(new m6.s(14, this));
        valueAnimatorOfFloat.start();
        this.f19380f = valueAnimatorOfFloat;
    }

    public final void b() {
        if (this.f19380f.isRunning()) {
            this.f19380f.cancel();
        }
        if (this.f19379e.isRunning()) {
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(200L);
        valueAnimatorOfFloat.addUpdateListener(new x(this, this.f19383i, 1.0f, this.f19384j, 0.8f));
        valueAnimatorOfFloat.start();
        this.f19379e = valueAnimatorOfFloat;
    }
}
