package qd;

import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.sdk.Honey;
import com.honeyspace.ui.common.suggestedapps.LayoutInfo;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20859e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f20860h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20861i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f20862j;

    public /* synthetic */ g(View view, Object obj, Object obj2, int i6) {
        this.f20859e = i6;
        this.f20860h = view;
        this.f20861i = obj;
        this.f20862j = obj2;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        int i6 = this.f20859e;
        Object obj = this.f20862j;
        Object obj2 = this.f20861i;
        View view2 = this.f20860h;
        switch (i6) {
            case 0:
                k.m(view, "view");
                view2.removeOnAttachStateChangeListener(this);
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) obj2;
                layoutParams.width = -1;
                LayoutInfo layoutInfo = (LayoutInfo) obj;
                layoutParams.height = layoutInfo.getContainerHeight();
                layoutParams.leftMargin = layoutInfo.getContainerPaddingStart();
                layoutParams.rightMargin = layoutInfo.getContainerPaddingEnd();
                layoutParams.bottomMargin = layoutInfo.getContainerPaddingBottom();
                layoutParams.gravity = 80;
                break;
            default:
                k.m(view, "view");
                view2.removeOnAttachStateChangeListener(this);
                hc.a aVar = ((ol.d) obj2).f19510k;
                k.j(aVar);
                aVar.a(((Honey) obj).getView());
                break;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        switch (this.f20859e) {
            case 0:
                k.m(view, "view");
                break;
            default:
                k.m(view, "view");
                break;
        }
    }
}
