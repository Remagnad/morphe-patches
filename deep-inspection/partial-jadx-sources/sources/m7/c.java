package m7;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.TextView;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class c implements i7.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TemplateLayout f17540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f17541b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f17542c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f17543d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f17544e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f17545f;

    public c(TemplateLayout templateLayout, AttributeSet attributeSet) {
        TextView textViewB;
        TextView textViewB2;
        this.f17540a = templateLayout;
        TypedArray typedArrayObtainStyledAttributes = templateLayout.getContext().obtainStyledAttributes(attributeSet, k7.b.f16169a, R.attr.sudLayoutTheme, 0);
        CharSequence text = typedArrayObtainStyledAttributes.getText(4);
        ColorStateList colorStateList = typedArrayObtainStyledAttributes.getColorStateList(5);
        typedArrayObtainStyledAttributes.recycle();
        c();
        if (text != null && (textViewB2 = b()) != null) {
            if (this.f17541b) {
                a(textViewB2);
            }
            textViewB2.setText(text);
        }
        if (colorStateList == null || (textViewB = b()) == null) {
            return;
        }
        textViewB.setTextColor(colorStateList);
    }

    public final void a(TextView textView) {
        if (textView == null) {
            return;
        }
        textView.setTextSize(0, this.f17542c);
        textView.setLineHeight(Math.round(this.f17544e + this.f17542c));
        textView.setMaxLines(6);
        textView.getViewTreeObserver().addOnPreDrawListener(new b(this, textView));
    }

    public final TextView b() {
        return (TextView) this.f17540a.findViewById(R.id.suc_layout_title);
    }

    public final void c() {
        TemplateLayout templateLayout = this.f17540a;
        Context context = templateLayout.getContext();
        if (!k9.a.t0(templateLayout)) {
            this.f17541b = false;
            return;
        }
        h7.c cVarA = h7.c.a(context);
        h7.a aVar = h7.a.CONFIG_HEADER_AUTO_SIZE_ENABLED;
        if (cVarA.m(aVar)) {
            this.f17541b = h7.c.a(context).b(context, aVar, this.f17541b);
        }
        if (this.f17541b) {
            h7.c cVarA2 = h7.c.a(context);
            h7.a aVar2 = h7.a.CONFIG_HEADER_AUTO_SIZE_MAX_TEXT_SIZE;
            if (cVarA2.m(aVar2)) {
                this.f17542c = h7.c.a(context).e(context, aVar2, 0.0f);
            }
            h7.c cVarA3 = h7.c.a(context);
            h7.a aVar3 = h7.a.CONFIG_HEADER_AUTO_SIZE_MIN_TEXT_SIZE;
            if (cVarA3.m(aVar3)) {
                this.f17543d = h7.c.a(context).e(context, aVar3, 0.0f);
            }
            h7.c cVarA4 = h7.c.a(context);
            h7.a aVar4 = h7.a.CONFIG_HEADER_AUTO_SIZE_LINE_SPACING_EXTRA;
            if (cVarA4.m(aVar4)) {
                this.f17544e = h7.c.a(context).e(context, aVar4, 0.0f);
            }
            h7.c cVarA5 = h7.c.a(context);
            h7.a aVar5 = h7.a.CONFIG_HEADER_AUTO_SIZE_MAX_LINE_OF_MAX_SIZE;
            if (cVarA5.m(aVar5)) {
                this.f17545f = h7.c.a(context).h(context, aVar5);
            }
            if (this.f17545f >= 1) {
                float f10 = this.f17543d;
                if (f10 > 0.0f && this.f17542c >= f10) {
                    return;
                }
            }
            Log.w("HeaderMixin", "Invalid configs, disable auto text size.");
            this.f17541b = false;
        }
    }
}
