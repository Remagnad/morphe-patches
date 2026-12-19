package androidx.picker.widget;

import android.content.Context;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.SALogging;
import com.sec.android.app.launcher.R;
import eb.r2;
import java.util.WeakHashMap;
import of.n2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2597e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2598h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2599i;

    public /* synthetic */ f(int i6, Object obj, Object obj2) {
        this.f2597e = i6;
        this.f2598h = obj;
        this.f2599i = obj2;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        int i6;
        int i10 = this.f2597e;
        Object obj = this.f2599i;
        Object obj2 = this.f2598h;
        switch (i10) {
            case 0:
                SeslAppPickerSelectLayout seslAppPickerSelectLayout = (SeslAppPickerSelectLayout) obj2;
                Context context = (Context) obj;
                int i11 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.getClass();
                if (motionEvent.getAction() == 0) {
                    ((InputMethodManager) context.getSystemService("input_method")).hideSoftInputFromWindow(seslAppPickerSelectLayout.getWindowToken(), 0);
                }
                break;
            case 1:
                r2 r2Var = (r2) obj2;
                cb.n nVar = (cb.n) obj;
                gi.k.m(r2Var, "this$0");
                gi.k.m(nVar, "$iconItem");
                if (motionEvent.getAction() == 0 && motionEvent.getButtonState() == 2) {
                    fb.g gVar = r2Var.f9551m;
                    gi.k.l(view, "v");
                    gVar.a(view, nVar);
                }
                break;
            case 2:
                gf.a0 a0Var = (gf.a0) obj2;
                Context context2 = (Context) obj;
                gi.k.m(a0Var, "this$0");
                gi.k.m(context2, "$context");
                if (motionEvent.getAction() == 1) {
                    SALogging.insertEventLog$default(a0Var.f12123e, context2, SALogging.Constants.Screen.WIDGET_LIST, SALogging.Constants.Event.WIDGET_SEARCH, 0L, null, null, 56, null);
                }
                break;
            case 3:
                n2 n2Var = (n2) obj2;
                lf.i0 i0Var = (lf.i0) obj;
                gi.k.m(n2Var, "this$0");
                gi.k.m(i0Var, "$app");
                if (motionEvent.getAction() == 0 && motionEvent.getButtonState() == 2) {
                    gi.k.l(view, "v");
                    n2.t(n2Var, view, i0Var.getItem(), i0Var, null, false, 24);
                }
                break;
            default:
                tj.e eVar = (tj.e) obj;
                androidx.recyclerview.widget.n0 n0Var = ((tj.d) obj2).f23247k;
                androidx.recyclerview.widget.l0 l0Var = n0Var.f3316m;
                RecyclerView recyclerView = n0Var.f3321r;
                int iB = l0Var.b(recyclerView, eVar);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                int iD = y0.l0.d(recyclerView);
                int i12 = iB & 3158064;
                if (i12 != 0) {
                    int i13 = iB & (~i12);
                    if (iD == 0) {
                        i6 = i12 >> 2;
                    } else {
                        int i14 = i12 >> 1;
                        i13 |= (-3158065) & i14;
                        i6 = (i14 & 3158064) >> 2;
                    }
                    iB = i13 | i6;
                }
                if (!((iB & 16711680) != 0)) {
                    Log.e("ItemTouchHelper", "Start drag has been called but dragging is not enabled");
                    eVar.itemView.announceForAccessibility(n0Var.f3321r.getContext().getString(R.string.dragndroplist_item_cannot_be_dragged, Integer.valueOf(eVar.getLayoutPosition() + 1)));
                } else if (eVar.itemView.getParent() == n0Var.f3321r) {
                    VelocityTracker velocityTracker = n0Var.f3323t;
                    if (velocityTracker != null) {
                        velocityTracker.recycle();
                    }
                    n0Var.f3323t = VelocityTracker.obtain();
                    n0Var.f3312i = 0.0f;
                    n0Var.f3311h = 0.0f;
                    n0Var.t(eVar, 2);
                } else {
                    Log.e("ItemTouchHelper", "Start drag has been called with a view holder which is not a child of the RecyclerView which is controlled by this ItemTouchHelper.");
                }
                break;
        }
        return false;
    }
}
