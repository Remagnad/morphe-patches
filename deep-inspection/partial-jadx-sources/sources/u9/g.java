package u9;

import android.view.View;
import android.widget.ImageView;
import com.honeyspace.common.log.LogTag;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import xd.n0;
import xd.r0;

/* JADX INFO: loaded from: classes.dex */
public final class g implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23744e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f23745h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f23746i;

    public /* synthetic */ g(View view, LogTag logTag, int i6) {
        this.f23744e = i6;
        this.f23745h = view;
        this.f23746i = logTag;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        switch (this.f23744e) {
            case 0:
                gi.k.m(view, "view");
                break;
            default:
                gi.k.m(view, "view");
                this.f23745h.removeOnAttachStateChangeListener(this);
                r0 r0Var = (r0) this.f23746i;
                BuildersKt__Builders_commonKt.launch$default(r0Var.getHoneyPotScope(), null, null, new n0(r0Var, null), 3, null);
                break;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        switch (this.f23744e) {
            case 0:
                gi.k.m(view, "view");
                this.f23745h.removeOnAttachStateChangeListener(this);
                h hVar = (h) this.f23746i;
                ImageView imageViewR = hVar.r();
                if (imageViewR != null) {
                    imageViewR.setImageDrawable(null);
                }
                hVar.s();
                break;
            default:
                gi.k.m(view, "view");
                break;
        }
    }
}
