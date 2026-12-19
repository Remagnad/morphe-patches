package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import s2.c0;
import s2.d0;
import s2.e0;

/* JADX INFO: loaded from: classes.dex */
public class SeslSwitchPreferenceScreen extends SwitchPreferenceCompat {

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final e0 f3058o0;

    public SeslSwitchPreferenceScreen(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, R.attr.switchPreferenceStyle, 0);
        this.f3058o0 = new e0(1, this);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21875f, R.attr.switchPreferenceStyle, 0);
        String string = typedArrayObtainStyledAttributes.getString(13);
        if (string == null || string.equals("")) {
            Log.w("SwitchPreferenceScreen", "SwitchPreferenceScreen should getfragment property. Fragment property does not exsit in SwitchPreferenceScreen");
        }
        this.M = R.layout.sesl_preference_switch_screen;
        this.N = R.layout.sesl_switch_preference_screen_widget_divider;
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void b() {
    }

    @Override // androidx.preference.SwitchPreferenceCompat, androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        c0Var.itemView.setOnKeyListener(this.f3058o0);
        TextView textView = (TextView) c0Var.q(android.R.id.title);
        View viewQ = c0Var.q(android.R.id.switch_widget);
        View viewQ2 = c0Var.q(R.id.switch_widget);
        if (textView == null || viewQ == null || viewQ2 == null) {
            return;
        }
        zn.a.X(k9.a.K(), viewQ);
        viewQ.setContentDescription(textView.getText().toString());
        viewQ2.setContentDescription(textView.getText().toString());
    }

    @Override // androidx.preference.TwoStatePreference, androidx.preference.Preference
    public final void v() {
    }

    public SeslSwitchPreferenceScreen(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
