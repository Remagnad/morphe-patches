package j3;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Drawable f14761b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f14762c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f14763d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f14764e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f14765f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Context f14766g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Resources f14767h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f14760a = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Rect f14768i = new Rect();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f14769j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f14770k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Rect f14771l = new Rect();

    public i(Context context) {
        this.f14766g = context;
        this.f14767h = context.getResources();
        a();
    }

    public final void a() {
        Resources resources = this.f14767h;
        this.f14760a = (int) TypedValue.applyDimension(1, 16.0f, resources.getDisplayMetrics());
        Context context = this.f14766g;
        boolean zA0 = true ^ k9.a.a0(context);
        Resources.Theme theme = context.getTheme();
        this.f14761b = resources.getDrawable(R.drawable.sesl_top_right_round, theme);
        this.f14762c = resources.getDrawable(R.drawable.sesl_bottom_right_round, theme);
        this.f14763d = resources.getDrawable(R.drawable.sesl_top_left_round, theme);
        this.f14764e = resources.getDrawable(R.drawable.sesl_bottom_left_round, theme);
        if (zA0) {
            resources.getColor(R.color.sesl_round_and_bgcolor_dark, null);
        } else {
            resources.getColor(R.color.sesl_round_and_bgcolor_light, null);
        }
    }
}
