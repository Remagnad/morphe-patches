package oj;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ArrayAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k f19451e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(String[] strArr, k kVar, Context context) {
        super(context, R.layout.setting_spinner_item, strArr);
        this.f19451e = kVar;
    }

    @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public final View getDropDownView(int i6, View view, ViewGroup viewGroup) {
        gi.k.m(viewGroup, "parent");
        View dropDownView = super.getDropDownView(i6, view, viewGroup);
        gi.k.k(dropDownView, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView = (TextView) dropDownView;
        if (i6 == ((Number) this.f19451e.f19453h.f7798r.getValue()).intValue()) {
            textView.setTypeface(Typeface.create(textView.getTypeface(), 1));
        } else {
            textView.setTypeface(Typeface.create(textView.getTypeface(), 0));
        }
        return textView;
    }
}
