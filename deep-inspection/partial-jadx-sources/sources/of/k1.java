package of;

import android.view.View;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19134e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19135h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(int i6, WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        super(2);
        this.f19134e = i6;
        this.f19135h = workspaceFastRecyclerView;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0020  */
    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        boolean z2;
        int iIntValue = ((Number) obj).intValue();
        View view = (View) obj2;
        gi.k.m(view, "view");
        if (iIntValue <= this.f19134e) {
            int i6 = WorkspaceFastRecyclerView.f7525r;
            this.f19135h.getClass();
            if (WorkspaceFastRecyclerView.l(view)) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        return Boolean.valueOf(z2);
    }
}
