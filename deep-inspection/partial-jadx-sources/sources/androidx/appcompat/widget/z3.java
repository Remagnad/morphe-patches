package androidx.appcompat.widget;

import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class z3 extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f1388e = "";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SeslToggleSwitch f1389h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f1390i;

    public z3(View view) {
        this.f1390i = (TextView) view.findViewById(R.id.sesl_switchbar_text);
        this.f1389h = (SeslToggleSwitch) view.findViewById(R.id.sesl_switchbar_switch);
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        super.onInitializeAccessibilityNodeInfo(view, gVar);
        this.f1389h.setContentDescription(this.f1390i.getText());
        if (TextUtils.isEmpty(this.f1388e)) {
            return;
        }
        gVar.m(this.f1388e);
    }
}
