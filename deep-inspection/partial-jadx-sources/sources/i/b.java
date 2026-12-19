package i;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.v4.media.e;
import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f13987a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Drawable f13988b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Drawable f13989c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Drawable f13990d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Drawable f13991e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f13992f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f13993g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f13994h = new Rect();

    public b(Context context, boolean z2) {
        Resources resources = context.getResources();
        this.f13987a = resources.getDimensionPixelSize(R.dimen.sesl_rounded_corner_radius);
        boolean z3 = !k9.a.a0(context);
        Resources.Theme theme = context.getTheme();
        if (z2) {
            this.f13988b = resources.getDrawable(R.drawable.sesl_top_left_round, theme).mutate();
            this.f13989c = resources.getDrawable(R.drawable.sesl_top_right_round, theme).mutate();
            this.f13990d = resources.getDrawable(R.drawable.sesl_bottom_left_round, theme).mutate();
            this.f13991e = resources.getDrawable(R.drawable.sesl_bottom_right_round, theme).mutate();
        } else {
            this.f13988b = resources.getDrawable(R.drawable.sesl_top_left_round, theme);
            this.f13989c = resources.getDrawable(R.drawable.sesl_top_right_round, theme);
            this.f13990d = resources.getDrawable(R.drawable.sesl_bottom_left_round, theme);
            this.f13991e = resources.getDrawable(R.drawable.sesl_bottom_right_round, theme);
        }
        if (z3) {
            this.f13992f = resources.getColor(R.color.sesl_round_and_bgcolor_dark);
        } else {
            this.f13992f = resources.getColor(R.color.sesl_round_and_bgcolor_light);
        }
        PorterDuffColorFilter porterDuffColorFilter = new PorterDuffColorFilter(this.f13992f, PorterDuff.Mode.SRC_IN);
        this.f13988b.setColorFilter(porterDuffColorFilter);
        this.f13989c.setColorFilter(porterDuffColorFilter);
        this.f13990d.setColorFilter(porterDuffColorFilter);
        this.f13991e.setColorFilter(porterDuffColorFilter);
    }

    public void a(View view, Canvas canvas) {
        int left;
        int top;
        if (view.getTranslationY() != 0.0f) {
            left = Math.round(view.getX());
            top = Math.round(view.getY());
            canvas.translate((view.getX() - left) + 0.5f, (view.getY() - top) + 0.5f);
        } else {
            left = view.getLeft();
            top = view.getTop();
        }
        this.f13994h.set(left, top, view.getWidth() + left, view.getHeight() + top);
        b(canvas);
    }

    public final void b(Canvas canvas) {
        Rect rect = this.f13994h;
        int i6 = rect.left;
        int i10 = rect.right;
        int i11 = rect.top;
        int i12 = rect.bottom;
        int i13 = this.f13993g & 1;
        int i14 = this.f13987a;
        if (i13 != 0) {
            Drawable drawable = this.f13988b;
            drawable.setBounds(i6, i11, i6 + i14, i11 + i14);
            drawable.draw(canvas);
        }
        if ((this.f13993g & 2) != 0) {
            Drawable drawable2 = this.f13989c;
            drawable2.setBounds(i10 - i14, i11, i10, i11 + i14);
            drawable2.draw(canvas);
        }
        if ((this.f13993g & 4) != 0) {
            Drawable drawable3 = this.f13990d;
            drawable3.setBounds(i6, i12 - i14, i6 + i14, i12);
            drawable3.draw(canvas);
        }
        if ((this.f13993g & 8) != 0) {
            Drawable drawable4 = this.f13991e;
            drawable4.setBounds(i10 - i14, i12 - i14, i10, i12);
            drawable4.draw(canvas);
        }
    }

    public final void c(int i6, int i10) {
        if (i6 == 0) {
            throw new IllegalArgumentException("There is no rounded corner on = " + this);
        }
        if ((i6 & (-16)) != 0) {
            throw new IllegalArgumentException(e.l("Use wrong rounded corners to the param, corners = ", i6));
        }
        PorterDuffColorFilter porterDuffColorFilter = new PorterDuffColorFilter(i10, PorterDuff.Mode.SRC_IN);
        if ((i6 & 1) != 0) {
            this.f13992f = i10;
            this.f13988b.setColorFilter(porterDuffColorFilter);
        }
        if ((i6 & 2) != 0) {
            this.f13989c.setColorFilter(porterDuffColorFilter);
        }
        if ((i6 & 4) != 0) {
            this.f13990d.setColorFilter(porterDuffColorFilter);
        }
        if ((i6 & 8) != 0) {
            this.f13991e.setColorFilter(porterDuffColorFilter);
        }
    }

    public final void d(int i6) {
        if ((i6 & (-16)) != 0) {
            throw new IllegalArgumentException(e.l("Use wrong rounded corners to the param, corners = ", i6));
        }
        this.f13993g = i6;
    }
}
