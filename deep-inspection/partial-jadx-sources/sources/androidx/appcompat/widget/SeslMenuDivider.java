package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.widget.ImageView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class SeslMenuDivider extends ImageView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f847e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f848h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Paint f849i;

    public SeslMenuDivider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        this.f848h = (int) TypedValue.applyDimension(1, 1.5f, displayMetrics);
        this.f847e = (int) TypedValue.applyDimension(1, 3.0f, displayMetrics);
        Paint paint = new Paint();
        this.f849i = paint;
        paint.setFlags(1);
        Resources resources = context.getResources();
        int i6 = k9.a.a0(context) ? R.color.sesl_popup_menu_divider_color_light : R.color.sesl_popup_menu_divider_color_dark;
        ThreadLocal threadLocal = q0.p.f20480a;
        paint.setColor(q0.j.a(resources, i6, null));
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onDraw(Canvas canvas) {
        int i6;
        int i10;
        super.onDraw(canvas);
        int width = (getWidth() - getPaddingStart()) - getPaddingEnd();
        int height = getHeight();
        int i11 = this.f848h;
        int i12 = this.f847e;
        int i13 = ((width - i11) / (i12 + i11)) + 1;
        int i14 = i13 - 1;
        int paddingStart = getPaddingStart() + ((int) ((i11 / 2.0f) + 0.5f));
        int i15 = (width - i11) - ((i12 + i11) * i14);
        if (i11 % 2 != 0) {
            i15--;
        }
        if (i14 > 0) {
            i10 = i15 / i14;
            i6 = i15 % i14;
        } else {
            i6 = 0;
            i10 = 0;
        }
        int i16 = 0;
        for (int i17 = 0; i17 < i13; i17++) {
            canvas.drawCircle(paddingStart + i16, height / 2.0f, i11 / 2.0f, this.f849i);
            int i18 = i11 + i12 + i10 + i16;
            if (i17 < i6) {
                i18++;
            }
            i16 = i18;
        }
    }
}
