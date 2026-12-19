package m7;

import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.TextView;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class a implements i7.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TemplateLayout f17537a;

    public a(TemplateLayout templateLayout, AttributeSet attributeSet) {
        TextView textViewA;
        TextView textViewA2;
        this.f17537a = templateLayout;
        TypedArray typedArrayObtainStyledAttributes = templateLayout.getContext().obtainStyledAttributes(attributeSet, k7.b.f16170b, R.attr.sudLayoutTheme, 0);
        CharSequence text = typedArrayObtainStyledAttributes.getText(0);
        if (text != null && (textViewA2 = a()) != null) {
            textViewA2.setText(text);
            TextView textViewA3 = a();
            if (textViewA3 != null) {
                textViewA3.setVisibility(0);
            }
        }
        ColorStateList colorStateList = typedArrayObtainStyledAttributes.getColorStateList(1);
        if (colorStateList != null && (textViewA = a()) != null) {
            textViewA.setTextColor(colorStateList);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final TextView a() {
        return (TextView) this.f17537a.findViewById(R.id.sud_layout_subtitle);
    }
}
