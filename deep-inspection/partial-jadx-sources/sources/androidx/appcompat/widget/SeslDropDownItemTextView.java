package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.http.HttpStatusCodes;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class SeslDropDownItemTextView extends l3 {
    public SeslDropDownItemTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // androidx.appcompat.widget.l3, android.widget.Checkable
    public void setChecked(boolean z2) {
        Context context;
        super.setChecked(z2);
        if (Build.VERSION.SDK_INT >= 34) {
            setTypeface(Typeface.create(Typeface.create("sec", 0), z2 ? ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP : HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false));
        } else {
            setTypeface(Typeface.create("sec-roboto-light", z2 ? 1 : 0));
        }
        if (z2 && (context = getContext()) != null && getCurrentTextColor() == -65281) {
            Log.w("SeslDropDownItemTextView", "text color reload!");
            ColorStateList colorStateListA = q0.p.a(context.getResources(), k9.a.a0(context) ? R.color.sesl_spinner_dropdown_text_color_light : R.color.sesl_spinner_dropdown_text_color_dark, context.getTheme());
            if (colorStateListA != null) {
                setTextColor(colorStateListA);
            } else {
                Log.w("SeslDropDownItemTextView", "Didn't set SeslDropDownItemTextView text color!!");
            }
        }
    }
}
