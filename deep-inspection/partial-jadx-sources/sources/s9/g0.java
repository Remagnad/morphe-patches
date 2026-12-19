package s9;

import android.view.View;
import androidx.appcompat.widget.f2;
import kotlinx.coroutines.CoroutineScopeKt;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22170e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f22171h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f22172i;

    public /* synthetic */ g0(View view, Object obj, int i6) {
        this.f22170e = i6;
        this.f22171h = view;
        this.f22172i = obj;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        switch (this.f22170e) {
            case 0:
                gi.k.m(view, "view");
                break;
            default:
                gi.k.m(view, "view");
                break;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        int i6 = this.f22170e;
        Object obj = this.f22172i;
        View view2 = this.f22171h;
        switch (i6) {
            case 0:
                gi.k.m(view, "view");
                view2.removeOnAttachStateChangeListener(this);
                ((f2) obj).a();
                break;
            default:
                gi.k.m(view, "view");
                view2.removeOnAttachStateChangeListener(this);
                CoroutineScopeKt.cancel$default(((p0) obj).f22252k, null, 1, null);
                break;
        }
    }
}
