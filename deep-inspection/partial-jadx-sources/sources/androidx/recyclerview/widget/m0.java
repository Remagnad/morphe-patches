package androidx.recyclerview.widget;

import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends GestureDetector.SimpleOnGestureListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f3294e = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n0 f3295h;

    public m0(n0 n0Var) {
        this.f3295h = n0Var;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onDown(MotionEvent motionEvent) {
        return true;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final void onLongPress(MotionEvent motionEvent) {
        n0 n0Var;
        View viewO;
        t2 childViewHolder;
        int i6;
        if (!this.f3294e || (viewO = (n0Var = this.f3295h).o(motionEvent)) == null || (childViewHolder = n0Var.f3321r.getChildViewHolder(viewO)) == null) {
            return;
        }
        RecyclerView recyclerView = n0Var.f3321r;
        l0 l0Var = n0Var.f3316m;
        int iB = l0Var.b(recyclerView, childViewHolder);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        int iD = y0.l0.d(recyclerView);
        int i10 = iB & 3158064;
        if (i10 != 0) {
            int i11 = iB & (~i10);
            if (iD == 0) {
                i6 = i10 >> 2;
            } else {
                int i12 = i10 >> 1;
                i11 |= (-3158065) & i12;
                i6 = (i12 & 3158064) >> 2;
            }
            iB = i11 | i6;
        }
        if (!((16711680 & iB) != 0)) {
            childViewHolder.itemView.announceForAccessibility(n0Var.f3321r.getContext().getString(R.string.dragndroplist_item_cannot_be_dragged, Integer.valueOf(childViewHolder.getLayoutPosition() + 1)));
            return;
        }
        int pointerId = motionEvent.getPointerId(0);
        int i13 = n0Var.f3315l;
        if (pointerId == i13) {
            int iFindPointerIndex = motionEvent.findPointerIndex(i13);
            float x2 = motionEvent.getX(iFindPointerIndex);
            float y2 = motionEvent.getY(iFindPointerIndex);
            n0Var.f3307d = x2;
            n0Var.f3308e = y2;
            n0Var.f3312i = 0.0f;
            n0Var.f3311h = 0.0f;
            l0Var.getClass();
            n0Var.t(childViewHolder, 2);
        }
    }
}
