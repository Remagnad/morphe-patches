package m6;

import android.view.View;
import com.google.android.material.chip.SeslExpandableContainer;
import com.honeyspace.ui.common.pagereorder.PageReorder;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements View.OnScrollChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f17526a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f17527b;

    public /* synthetic */ q(int i6, Object obj) {
        this.f17526a = i6;
        this.f17527b = obj;
    }

    @Override // android.view.View.OnScrollChangeListener
    public final void onScrollChange(View view, int i6, int i10, int i11, int i12) {
        int i13 = this.f17526a;
        Object obj = this.f17527b;
        switch (i13) {
            case 0:
                int i14 = SeslExpandableContainer.f5108r;
                ((SeslExpandableContainer) obj).b();
                break;
            default:
                PageReorder._set_target_$lambda$2$lambda$1((PageReorder) obj, view, i6, i10, i11, i12);
                break;
        }
    }
}
