package la;

import android.view.View;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16802e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f16803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View.DragShadowBuilder f16804i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(View view, View.DragShadowBuilder dragShadowBuilder, int i6) {
        super(0);
        this.f16802e = i6;
        this.f16803h = view;
        this.f16804i = dragShadowBuilder;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        n nVar = n.f17980a;
        switch (this.f16802e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        int i6 = this.f16802e;
        View view = this.f16803h;
        View.DragShadowBuilder dragShadowBuilder = this.f16804i;
        switch (i6) {
            case 0:
                view.updateDragShadow(dragShadowBuilder);
                view.setVisibility(4);
                break;
            case 1:
                view.updateDragShadow(dragShadowBuilder);
                view.setVisibility(4);
                break;
            default:
                view.updateDragShadow(dragShadowBuilder);
                view.setVisibility(4);
                break;
        }
    }
}
