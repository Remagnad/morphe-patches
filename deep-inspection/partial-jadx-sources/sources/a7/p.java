package a7;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class p extends ArrayAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ColorStateList f235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f236h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q f237i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(q qVar, Context context, int i6, String[] strArr) {
        super(context, i6, strArr);
        this.f237i = qVar;
        a();
    }

    public final void a() {
        ColorStateList colorStateList;
        q qVar = this.f237i;
        ColorStateList colorStateList2 = qVar.f244p;
        ColorStateList colorStateList3 = null;
        if (colorStateList2 != null) {
            int[] iArr = {R.attr.state_pressed};
            colorStateList = new ColorStateList(new int[][]{iArr, new int[0]}, new int[]{colorStateList2.getColorForState(iArr, 0), 0});
        } else {
            colorStateList = null;
        }
        this.f236h = colorStateList;
        if (qVar.f243o != 0) {
            if (qVar.f244p != null) {
                int[] iArr2 = {R.attr.state_hovered, -16842919};
                int[] iArr3 = {R.attr.state_selected, -16842919};
                colorStateList3 = new ColorStateList(new int[][]{iArr3, iArr2, new int[0]}, new int[]{r0.a.h(qVar.f244p.getColorForState(iArr3, 0), qVar.f243o), r0.a.h(qVar.f244p.getColorForState(iArr2, 0), qVar.f243o), qVar.f243o});
            }
        }
        this.f235e = colorStateList3;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        View view2 = super.getView(i6, view, viewGroup);
        if (view2 instanceof TextView) {
            TextView textView = (TextView) view2;
            q qVar = this.f237i;
            Drawable rippleDrawable = null;
            if (qVar.getText().toString().contentEquals(textView.getText())) {
                if (qVar.f243o != 0) {
                    ColorDrawable colorDrawable = new ColorDrawable(qVar.f243o);
                    if (this.f236h != null) {
                        s0.b.h(colorDrawable, this.f235e);
                        rippleDrawable = new RippleDrawable(this.f236h, colorDrawable, null);
                    } else {
                        rippleDrawable = colorDrawable;
                    }
                }
            }
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(textView, rippleDrawable);
        }
        return view2;
    }
}
