package re;

import android.content.Context;
import android.view.View;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.util.RangeMapperUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends a {
    public d(Context context) {
        super(context);
    }

    public static float b(float f10, float f11) {
        if (f11 == 0.0f) {
            return 0.5f;
        }
        return Math.abs(f10 - f11) / f11;
    }

    @Override // re.a
    public final float a(View view, float f10) {
        boolean z2 = view.getResources().getConfiguration().getLayoutDirection() == 1;
        Object parent = view.getParent();
        View view2 = parent instanceof View ? (View) parent : null;
        float width = (view2 != null ? view2.getWidth() : 0) / 2.0f;
        float right = ((view.getRight() + view.getLeft()) / 2.0f) + f10;
        if (z2) {
            right = (2 * width) - right;
        }
        float fB = 1.0f - b(me.b.a(3, 0.0f, width, z2), width);
        float fB2 = b(me.b.a(-2, 0.0f, width, z2), width) + 1.0f;
        float fB3 = b(right, width);
        return ((view.getTranslationZ() + view.getElevation()) * 0.3f) + ((right > width ? RangeMapperUtils.INSTANCE.mapRange(fB3 + 1.0f, 1.0f, fB2, 1.0f, 1.7f, InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR()) : RangeMapperUtils.INSTANCE.mapRange(1.0f - fB3, fB, 1.0f, 0.0f, 1.0f, InterpolatorUtil.Companion.getLINEAR_INTERPOLATOR())) * 0.7f);
    }
}
