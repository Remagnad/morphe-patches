package z6;

import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.google.android.material.tabs.TabLayout;
import u4.b1;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b1 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f26214i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(int i6) {
        super(12);
        this.f26214i = i6;
    }

    @Override // u4.b1
    public final void c(TabLayout tabLayout, View view, View view2, float f10, Drawable drawable) {
        float fSin;
        float fCos;
        switch (this.f26214i) {
            case 0:
                RectF rectFA = b1.a(tabLayout, view);
                RectF rectFA2 = b1.a(tabLayout, view2);
                if (rectFA.left < rectFA2.left) {
                    double d3 = (((double) f10) * 3.141592653589793d) / 2.0d;
                    fSin = (float) (1.0d - Math.cos(d3));
                    fCos = (float) Math.sin(d3);
                } else {
                    double d5 = (((double) f10) * 3.141592653589793d) / 2.0d;
                    fSin = (float) Math.sin(d5);
                    fCos = (float) (1.0d - Math.cos(d5));
                }
                drawable.setBounds(e6.a.b(fSin, (int) rectFA.left, (int) rectFA2.left), drawable.getBounds().top, e6.a.b(fCos, (int) rectFA.right, (int) rectFA2.right), drawable.getBounds().bottom);
                break;
            default:
                if (f10 >= 0.5f) {
                    view = view2;
                }
                RectF rectFA3 = b1.a(tabLayout, view);
                float fA = f10 < 0.5f ? e6.a.a(1.0f, 0.0f, 0.0f, 0.5f, f10) : e6.a.a(0.0f, 1.0f, 0.5f, 1.0f, f10);
                drawable.setBounds((int) rectFA3.left, drawable.getBounds().top, (int) rectFA3.right, drawable.getBounds().bottom);
                drawable.setAlpha((int) (fA * 255.0f));
                break;
        }
    }
}
