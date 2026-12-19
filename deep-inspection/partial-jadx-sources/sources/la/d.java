package la;

import android.graphics.Canvas;
import android.view.View;
import com.honeyspace.ui.common.iconview.IconView;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16793e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f16794h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(View view, int i6) {
        super(2);
        this.f16793e = i6;
        this.f16794h = view;
    }

    public final void a(Canvas canvas, int i6) {
        int i10 = this.f16793e;
        View view = this.f16794h;
        switch (i10) {
            case 0:
                gi.k.m(canvas, "canvas");
                if ((view instanceof IconView ? (IconView) view : null) != null) {
                    ((IconView) view).drawCountBadge(canvas, i6);
                }
                break;
            case 1:
                gi.k.m(canvas, "canvas");
                if ((view instanceof IconView ? (IconView) view : null) != null) {
                    ((IconView) view).drawCountBadge(canvas, i6);
                }
                break;
            case 2:
                gi.k.m(canvas, "canvas");
                if ((view instanceof IconView ? (IconView) view : null) != null) {
                    ((IconView) view).drawCountBadge(canvas, i6);
                }
                break;
            default:
                gi.k.m(canvas, "canvas");
                if ((view instanceof IconView ? (IconView) view : null) != null) {
                    ((IconView) view).drawCountBadge(canvas, i6);
                }
                break;
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        n nVar = n.f17980a;
        switch (this.f16793e) {
            case 0:
                a((Canvas) obj, ((Number) obj2).intValue());
                break;
            case 1:
                a((Canvas) obj, ((Number) obj2).intValue());
                break;
            case 2:
                a((Canvas) obj, ((Number) obj2).intValue());
                break;
            default:
                a((Canvas) obj, ((Number) obj2).intValue());
                break;
        }
        return nVar;
    }
}
