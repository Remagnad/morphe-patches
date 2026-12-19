package ra;

import android.view.View;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import eb.v1;
import eb.w1;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class h0 implements androidx.dynamicanimation.animation.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21506a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21507b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f21508c;

    public /* synthetic */ h0(int i6, Object obj, Object obj2) {
        this.f21506a = i6;
        this.f21507b = obj;
        this.f21508c = obj2;
    }

    @Override // androidx.dynamicanimation.animation.i
    public final void a(androidx.dynamicanimation.animation.k kVar, float f10, float f11) {
        int i6 = this.f21506a;
        Object obj = this.f21508c;
        Object obj2 = this.f21507b;
        switch (i6) {
            case 0:
                View view = (View) obj;
                int i10 = DragGuide.f6720j;
                gi.k.m((DragGuide) obj2, "this$0");
                gi.k.m(view, "$dropView");
                ExtensionFloat extensionFloat = ExtensionFloat.INSTANCE;
                float fComp = extensionFloat.comp(extensionFloat.comp(0.3f) * f10);
                view.setScaleX(fComp);
                view.setScaleY(fComp);
                view.setAlpha(extensionFloat.comp(extensionFloat.comp(0.5f) * f10));
                break;
            default:
                v1 v1Var = (v1) obj;
                gi.k.m((w1) obj2, "this$0");
                gi.k.m(v1Var, "$dropAnimInfo");
                int[] iArr = new int[2];
                v1Var.f9592b.getLocationOnScreen(iArr);
                float f12 = iArr[0] + v1Var.f9595e;
                float f13 = v1Var.f9593c;
                float f14 = v1Var.f9597g;
                float f15 = iArr[1] + v1Var.f9596f;
                float f16 = v1Var.f9594d;
                float f17 = (((f12 - f13) - f14) * f10) + f13;
                View view2 = v1Var.f9591a;
                view2.setX(f17);
                view2.setY((((f15 - f16) - f14) * f10) + f16);
                float f18 = 1.0f - ((1.0f - v1Var.f9598h) * f10);
                view2.setScaleX(f18);
                view2.setScaleY(f18);
                break;
        }
    }
}
