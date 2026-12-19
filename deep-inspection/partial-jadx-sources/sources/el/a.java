package el;

import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import hk.f;
import hk.j;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f9865l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ b f9866m;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(b bVar) {
        this(bVar, 0);
        this.f9865l = 0;
    }

    public final void k0() {
        int i6 = this.f9865l;
        b bVar = this.f9866m;
        switch (i6) {
            case 0:
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) bVar.f9868e.getLayoutParams();
                layoutParams.addRule(9);
                bVar.f9868e.setLayoutParams(layoutParams);
                RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) bVar.f9869h.getLayoutParams();
                bVar.f9869h.setPadding(j.g(bVar.getContext()) + j.c(f.b().a()), 0, 0, 0);
                bVar.f9869h.setLayoutParams(layoutParams2);
                bVar.f9872k.setLayout(0);
                RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) bVar.f9873l.getLayoutParams();
                layoutParams3.addRule(9);
                layoutParams3.leftMargin = j.g(bVar.getContext());
                bVar.f9873l.setLayoutParams(layoutParams3);
                bVar.f9873l.setGravity(3);
                FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) bVar.f9876o.getLayoutParams();
                layoutParams4.leftMargin = (j.f(bVar.getContext()) / 2) + j.g(bVar.getContext());
                bVar.f9876o.setLayoutParams(layoutParams4);
                break;
            default:
                RelativeLayout.LayoutParams layoutParams5 = (RelativeLayout.LayoutParams) bVar.f9868e.getLayoutParams();
                layoutParams5.addRule(11);
                bVar.f9868e.setLayoutParams(layoutParams5);
                RelativeLayout.LayoutParams layoutParams6 = (RelativeLayout.LayoutParams) bVar.f9869h.getLayoutParams();
                bVar.f9869h.setPadding(0, 0, j.g(bVar.getContext()) + j.c(f.b().a()), 0);
                bVar.f9869h.setLayoutParams(layoutParams6);
                bVar.f9872k.setLayout(1);
                RelativeLayout.LayoutParams layoutParams7 = (RelativeLayout.LayoutParams) bVar.f9873l.getLayoutParams();
                layoutParams7.addRule(11);
                layoutParams7.rightMargin = j.g(bVar.getContext());
                bVar.f9873l.setLayoutParams(layoutParams7);
                bVar.f9873l.setGravity(5);
                FrameLayout.LayoutParams layoutParams8 = (FrameLayout.LayoutParams) bVar.f9876o.getLayoutParams();
                layoutParams8.rightMargin = (j.f(bVar.getContext()) / 2) + j.g(bVar.getContext());
                bVar.f9876o.setLayoutParams(layoutParams8);
                break;
        }
    }

    public /* synthetic */ a(b bVar, int i6) {
        this.f9865l = i6;
        this.f9866m = bVar;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(b bVar, Object obj) {
        this(bVar, 1);
        this.f9865l = 1;
    }
}
