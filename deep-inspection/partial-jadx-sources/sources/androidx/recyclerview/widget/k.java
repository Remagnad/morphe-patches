package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.PathInterpolator;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ArrayList f3265h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ r f3266i;

    public /* synthetic */ k(r rVar, ArrayList arrayList, int i6) {
        this.f3264e = i6;
        this.f3266i = rVar;
        this.f3265h = arrayList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        long j10 = 400;
        int i6 = this.f3264e;
        r rVar = this.f3266i;
        ArrayList<q> arrayList = this.f3265h;
        switch (i6) {
            case 0:
                for (q qVar : arrayList) {
                    t2 t2Var = qVar.f3377a;
                    rVar.getClass();
                    View view = t2Var.itemView;
                    int i10 = qVar.f3380d - qVar.f3378b;
                    int i11 = qVar.f3381e - qVar.f3379c;
                    if (i10 != 0) {
                        view.animate().translationX(0.0f);
                    }
                    if (i11 != 0) {
                        view.animate().translationY(0.0f);
                    }
                    ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
                    viewPropertyAnimatorAnimate.setInterpolator(r.f3406y);
                    rVar.f3415s.add(t2Var);
                    View view2 = rVar.f3457i;
                    if (view2 instanceof RecyclerView) {
                        RecyclerView recyclerView = (RecyclerView) view2;
                        if (recyclerView.mBlackTop != -1 && t2Var.getLayoutPosition() == recyclerView.mChildHelper.e() - 1) {
                            viewPropertyAnimatorAnimate.setUpdateListener(new m(0, rVar, recyclerView));
                        }
                    }
                    viewPropertyAnimatorAnimate.setDuration(400L).setListener(new n(rVar, t2Var, i10, view, i11, viewPropertyAnimatorAnimate, 0)).start();
                }
                arrayList.clear();
                rVar.f3412p.remove(arrayList);
                break;
            case 1:
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    p pVar = (p) it.next();
                    rVar.getClass();
                    t2 t2Var2 = pVar.f3350a;
                    View view3 = t2Var2 == null ? null : t2Var2.itemView;
                    t2 t2Var3 = pVar.f3351b;
                    View view4 = t2Var3 != null ? t2Var3.itemView : null;
                    PathInterpolator pathInterpolator = r.f3406y;
                    ArrayList arrayList2 = rVar.f3417u;
                    if (view3 != null) {
                        ViewPropertyAnimator duration = view3.animate().setDuration(j10);
                        arrayList2.add(pVar.f3350a);
                        duration.translationX(pVar.f3354e - pVar.f3352c);
                        duration.translationY(pVar.f3355f - pVar.f3353d);
                        duration.alpha(0.0f).setDuration(j10).setInterpolator(pathInterpolator).setListener(new o(rVar, pVar, duration, view3, 0)).start();
                    }
                    if (view4 != null) {
                        ViewPropertyAnimator viewPropertyAnimatorAnimate2 = view4.animate();
                        arrayList2.add(pVar.f3351b);
                        viewPropertyAnimatorAnimate2.translationX(0.0f).translationY(0.0f).setDuration(400L).alpha(1.0f).setInterpolator(pathInterpolator).setListener(new o(rVar, pVar, viewPropertyAnimatorAnimate2, view4, 1)).start();
                    }
                    j10 = 400;
                }
                arrayList.clear();
                rVar.f3413q.remove(arrayList);
                break;
            default:
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    t2 t2Var4 = (t2) it2.next();
                    rVar.getClass();
                    View view5 = t2Var4.itemView;
                    ViewPropertyAnimator viewPropertyAnimatorAnimate3 = view5.animate();
                    long j11 = (view5.getTag() == null || !view5.getTag().equals("preferencecategory")) ? 200L : 0L;
                    rVar.f3414r.add(t2Var4);
                    viewPropertyAnimatorAnimate3.alpha(1.0f).setDuration(j11).setListener(new l(rVar, t2Var4, view5, viewPropertyAnimatorAnimate3)).start();
                }
                arrayList.clear();
                rVar.f3411o.remove(arrayList);
                break;
        }
    }
}
