package hc;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.util.Property;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;
import com.honeyspace.common.constants.ParserConstants;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class s2 extends androidx.recyclerview.widget.y2 {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static TimeInterpolator f13476y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final PathInterpolator f13477z = new PathInterpolator(0.33f, 0.0f, 0.3f, 1.0f);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f13478k = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f13479l = new ArrayList();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f13480m = new ArrayList();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f13481n = new ArrayList();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f13482o = new ArrayList();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f13483p = new ArrayList();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f13484q = new ArrayList();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f13485r = new ArrayList();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f13486s = new ArrayList();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f13487t = new ArrayList();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f13488u = new ArrayList();

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f13489v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f13490x;

    @Override // androidx.recyclerview.widget.t1
    public final boolean c(androidx.recyclerview.widget.t2 t2Var, List list) {
        gi.k.m(t2Var, "viewHolder");
        gi.k.m(list, "payloads");
        return !list.isEmpty() || p(t2Var);
    }

    @Override // androidx.recyclerview.widget.t1
    public final void f(androidx.recyclerview.widget.t2 t2Var) {
        gi.k.m(t2Var, ParserConstants.TAG_ITEM);
        View view = t2Var.itemView;
        gi.k.l(view, "item.itemView");
        view.animate().cancel();
        ArrayList arrayList = this.f13480m;
        int size = arrayList.size() - 1;
        if (size >= 0) {
            while (true) {
                int i6 = size - 1;
                Object obj = arrayList.get(size);
                gi.k.l(obj, "mPendingMoves[i]");
                if (((q2) obj).f13457a == t2Var) {
                    view.setTranslationY(0.0f);
                    view.setTranslationX(0.0f);
                    d(t2Var);
                    arrayList.remove(size);
                }
                if (i6 < 0) {
                    break;
                } else {
                    size = i6;
                }
            }
        }
        r(t2Var, this.f13481n);
        if (this.f13478k.remove(t2Var)) {
            view.setAlpha(1.0f);
            d(t2Var);
        }
        if (this.f13479l.remove(t2Var)) {
            view.setAlpha(1.0f);
            d(t2Var);
        }
        ArrayList arrayList2 = this.f13484q;
        int size2 = arrayList2.size() - 1;
        if (size2 >= 0) {
            while (true) {
                int i10 = size2 - 1;
                Object obj2 = arrayList2.get(size2);
                gi.k.l(obj2, "mChangesList[i]");
                ArrayList arrayList3 = (ArrayList) obj2;
                r(t2Var, arrayList3);
                if (arrayList3.isEmpty()) {
                    arrayList2.remove(size2);
                }
                if (i10 < 0) {
                    break;
                } else {
                    size2 = i10;
                }
            }
        }
        ArrayList arrayList4 = this.f13483p;
        int size3 = arrayList4.size() - 1;
        if (size3 >= 0) {
            while (true) {
                int i11 = size3 - 1;
                Object obj3 = arrayList4.get(size3);
                gi.k.l(obj3, "mMovesList[i]");
                ArrayList arrayList5 = (ArrayList) obj3;
                int size4 = arrayList5.size() - 1;
                if (size4 >= 0) {
                    while (true) {
                        int i12 = size4 - 1;
                        Object obj4 = arrayList5.get(size4);
                        gi.k.l(obj4, "moves[j]");
                        if (((q2) obj4).f13457a == t2Var) {
                            view.setTranslationY(0.0f);
                            view.setTranslationX(0.0f);
                            d(t2Var);
                            arrayList5.remove(size4);
                            if (!arrayList5.isEmpty()) {
                                break;
                            }
                            arrayList4.remove(size3);
                            break;
                        }
                        if (i12 < 0) {
                            break;
                        } else {
                            size4 = i12;
                        }
                    }
                }
                if (i11 < 0) {
                    break;
                } else {
                    size3 = i11;
                }
            }
        }
        ArrayList arrayList6 = this.f13482o;
        int size5 = arrayList6.size() - 1;
        if (size5 >= 0) {
            while (true) {
                int i13 = size5 - 1;
                Object obj5 = arrayList6.get(size5);
                gi.k.l(obj5, "mAdditionsList[i]");
                ArrayList arrayList7 = (ArrayList) obj5;
                if (arrayList7.remove(t2Var)) {
                    view.setAlpha(1.0f);
                    d(t2Var);
                    if (arrayList7.isEmpty()) {
                        arrayList6.remove(size5);
                    }
                }
                if (i13 < 0) {
                    break;
                } else {
                    size5 = i13;
                }
            }
        }
        this.f13487t.remove(t2Var);
        this.f13485r.remove(t2Var);
        this.f13488u.remove(t2Var);
        this.f13486s.remove(t2Var);
        if (j()) {
            return;
        }
        e();
    }

    @Override // androidx.recyclerview.widget.t1
    public final void g() {
        ArrayList arrayList = this.f13480m;
        for (int size = arrayList.size() - 1; -1 < size; size--) {
            Object obj = arrayList.get(size);
            gi.k.l(obj, "mPendingMoves[i]");
            q2 q2Var = (q2) obj;
            View view = q2Var.f13457a.itemView;
            gi.k.l(view, "item.holder.itemView");
            view.setTranslationY(0.0f);
            view.setTranslationX(0.0f);
            d(q2Var.f13457a);
            arrayList.remove(size);
        }
        ArrayList arrayList2 = this.f13478k;
        for (int size2 = arrayList2.size() - 1; -1 < size2; size2--) {
            Object obj2 = arrayList2.get(size2);
            gi.k.l(obj2, "mPendingRemovals[i]");
            d((androidx.recyclerview.widget.t2) obj2);
            arrayList2.remove(size2);
        }
        ArrayList arrayList3 = this.f13479l;
        for (int size3 = arrayList3.size() - 1; -1 < size3; size3--) {
            Object obj3 = arrayList3.get(size3);
            gi.k.l(obj3, "mPendingAdditions[i]");
            androidx.recyclerview.widget.t2 t2Var = (androidx.recyclerview.widget.t2) obj3;
            t2Var.itemView.setAlpha(1.0f);
            d(t2Var);
            arrayList3.remove(size3);
        }
        ArrayList arrayList4 = this.f13481n;
        for (int size4 = arrayList4.size() - 1; -1 < size4; size4--) {
            Object obj4 = arrayList4.get(size4);
            gi.k.l(obj4, "mPendingChanges[i]");
            p2 p2Var = (p2) obj4;
            androidx.recyclerview.widget.t2 t2Var2 = p2Var.f13429a;
            if (t2Var2 != null) {
                s(p2Var, t2Var2);
            }
            androidx.recyclerview.widget.t2 t2Var3 = p2Var.f13430b;
            if (t2Var3 != null) {
                s(p2Var, t2Var3);
            }
        }
        arrayList4.clear();
        if (j()) {
            ArrayList arrayList5 = this.f13483p;
            for (int size5 = arrayList5.size() - 1; -1 < size5; size5--) {
                Object obj5 = arrayList5.get(size5);
                gi.k.l(obj5, "mMovesList[i]");
                ArrayList arrayList6 = (ArrayList) obj5;
                for (int size6 = arrayList6.size() - 1; -1 < size6; size6--) {
                    Object obj6 = arrayList6.get(size6);
                    gi.k.l(obj6, "moves[j]");
                    q2 q2Var2 = (q2) obj6;
                    View view2 = q2Var2.f13457a.itemView;
                    gi.k.l(view2, "item.itemView");
                    view2.setTranslationY(0.0f);
                    view2.setTranslationX(0.0f);
                    d(q2Var2.f13457a);
                    arrayList6.remove(size6);
                    if (arrayList6.isEmpty()) {
                        arrayList5.remove(arrayList6);
                    }
                }
            }
            ArrayList arrayList7 = this.f13482o;
            for (int size7 = arrayList7.size() - 1; -1 < size7; size7--) {
                Object obj7 = arrayList7.get(size7);
                gi.k.l(obj7, "mAdditionsList[i]");
                ArrayList arrayList8 = (ArrayList) obj7;
                for (int size8 = arrayList8.size() - 1; -1 < size8; size8--) {
                    Object obj8 = arrayList8.get(size8);
                    gi.k.l(obj8, "additions[j]");
                    androidx.recyclerview.widget.t2 t2Var4 = (androidx.recyclerview.widget.t2) obj8;
                    View view3 = t2Var4.itemView;
                    gi.k.l(view3, "item.itemView");
                    view3.setAlpha(1.0f);
                    d(t2Var4);
                    arrayList8.remove(size8);
                    if (arrayList8.isEmpty()) {
                        arrayList7.remove(arrayList8);
                    }
                }
            }
            ArrayList arrayList9 = this.f13484q;
            for (int size9 = arrayList9.size() - 1; -1 < size9; size9--) {
                Object obj9 = arrayList9.get(size9);
                gi.k.l(obj9, "mChangesList[i]");
                ArrayList arrayList10 = (ArrayList) obj9;
                for (int size10 = arrayList10.size() - 1; -1 < size10; size10--) {
                    Object obj10 = arrayList10.get(size10);
                    gi.k.l(obj10, "changes[j]");
                    p2 p2Var2 = (p2) obj10;
                    androidx.recyclerview.widget.t2 t2Var5 = p2Var2.f13429a;
                    if (t2Var5 != null) {
                        s(p2Var2, t2Var5);
                    }
                    androidx.recyclerview.widget.t2 t2Var6 = p2Var2.f13430b;
                    if (t2Var6 != null) {
                        s(p2Var2, t2Var6);
                    }
                    if (arrayList10.isEmpty()) {
                        arrayList9.remove(arrayList10);
                    }
                }
            }
            q(this.f13487t);
            q(this.f13486s);
            q(this.f13485r);
            q(this.f13488u);
            e();
        }
    }

    @Override // androidx.recyclerview.widget.t1
    public final void h() {
    }

    @Override // androidx.recyclerview.widget.t1
    public final long i() {
        return 400L;
    }

    @Override // androidx.recyclerview.widget.t1
    public final boolean j() {
        return (this.f13479l.isEmpty() && this.f13481n.isEmpty() && this.f13480m.isEmpty() && this.f13478k.isEmpty() && this.f13486s.isEmpty() && this.f13487t.isEmpty() && this.f13485r.isEmpty() && this.f13488u.isEmpty() && this.f13483p.isEmpty() && this.f13482o.isEmpty() && this.f13484q.isEmpty()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.t1
    public final void k() {
        ArrayList arrayList = this.f13478k;
        boolean z2 = !arrayList.isEmpty();
        ArrayList arrayList2 = this.f13480m;
        boolean z3 = !arrayList2.isEmpty();
        ArrayList arrayList3 = this.f13481n;
        boolean z9 = !arrayList3.isEmpty();
        ArrayList arrayList4 = this.f13479l;
        boolean z10 = !arrayList4.isEmpty();
        if (z2 || z3 || z10 || z9) {
            for (Object obj : arrayList) {
                gi.k.l(obj, "mPendingRemovals");
                androidx.recyclerview.widget.t2 t2Var = (androidx.recyclerview.widget.t2) obj;
                View view = t2Var.itemView;
                gi.k.l(view, "holder.itemView");
                ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
                this.f13487t.add(t2Var);
                viewPropertyAnimatorAnimate.setDuration(400L).alpha(0.0f).scaleX(0.0f).scaleY(0.0f).setListener(new androidx.recyclerview.widget.l(this, t2Var, viewPropertyAnimatorAnimate, view, 2)).start();
                this.f13490x = true;
                z2 = z2;
            }
            boolean z11 = z2;
            arrayList.clear();
            final int i6 = 0;
            if (z3) {
                final ArrayList arrayList5 = new ArrayList();
                arrayList5.addAll(arrayList2);
                this.f13483p.add(arrayList5);
                arrayList2.clear();
                new Runnable() { // from class: hc.o2
                    @Override // java.lang.Runnable
                    public final void run() {
                        int i10 = i6;
                        long j10 = 400;
                        s2 s2Var = this;
                        ArrayList arrayList6 = arrayList5;
                        switch (i10) {
                            case 0:
                                gi.k.m(arrayList6, "$moves");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj2 : arrayList6) {
                                    gi.k.l(obj2, "moves");
                                    q2 q2Var = (q2) obj2;
                                    androidx.recyclerview.widget.t2 t2Var2 = q2Var.f13457a;
                                    gi.k.m(t2Var2, "holder");
                                    View view2 = t2Var2.itemView;
                                    gi.k.l(view2, "holder.itemView");
                                    int i11 = q2Var.f13460d - q2Var.f13458b;
                                    int i12 = q2Var.f13461e - q2Var.f13459c;
                                    if (i11 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    if (i12 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    ViewPropertyAnimator viewPropertyAnimatorAnimate2 = view2.animate();
                                    viewPropertyAnimatorAnimate2.setInterpolator(s2.f13477z);
                                    s2Var.f13486s.add(t2Var2);
                                    viewPropertyAnimatorAnimate2.setDuration(!s2Var.f13490x ? 100L : 400L).setListener(new androidx.recyclerview.widget.n(s2Var, t2Var2, i11, view2, i12, viewPropertyAnimatorAnimate2, 1)).start();
                                }
                                arrayList6.clear();
                                s2Var.f13483p.remove(arrayList6);
                                break;
                            case 1:
                                gi.k.m(arrayList6, "$changes");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj3 : arrayList6) {
                                    gi.k.l(obj3, "changes");
                                    p2 p2Var = (p2) obj3;
                                    androidx.recyclerview.widget.t2 t2Var3 = p2Var.f13429a;
                                    View view3 = t2Var3 != null ? t2Var3.itemView : null;
                                    androidx.recyclerview.widget.t2 t2Var4 = p2Var.f13430b;
                                    View view4 = t2Var4 != null ? t2Var4.itemView : null;
                                    PathInterpolator pathInterpolator = s2.f13477z;
                                    ArrayList arrayList7 = s2Var.f13488u;
                                    if (view3 != null) {
                                        ViewPropertyAnimator duration = view3.animate().setDuration(j10);
                                        gi.k.l(duration, "view.animate().setDurati…ngeDuration\n            )");
                                        arrayList7.add(p2Var.f13429a);
                                        duration.translationX(p2Var.f13433e - p2Var.f13431c);
                                        duration.translationY(p2Var.f13434f - p2Var.f13432d);
                                        duration.alpha(0.0f).setDuration(j10).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, duration, view3, 0)).start();
                                    }
                                    if (view4 != null) {
                                        ViewPropertyAnimator viewPropertyAnimatorAnimate3 = view4.animate();
                                        arrayList7.add(p2Var.f13430b);
                                        j10 = 400;
                                        viewPropertyAnimatorAnimate3.translationX(0.0f).translationY(0.0f).setDuration(400L).alpha(1.0f).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, viewPropertyAnimatorAnimate3, view4, 1)).start();
                                    } else {
                                        j10 = 400;
                                    }
                                }
                                arrayList6.clear();
                                s2Var.f13484q.remove(arrayList6);
                                break;
                            default:
                                gi.k.m(arrayList6, "$additions");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj4 : arrayList6) {
                                    gi.k.l(obj4, "additions");
                                    androidx.recyclerview.widget.t2 t2Var5 = (androidx.recyclerview.widget.t2) obj4;
                                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.ALPHA, 0.0f, 1.0f);
                                    t2Var5.itemView.setScaleX(0.0f);
                                    t2Var5.itemView.setScaleY(0.0f);
                                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_X, 1.0f);
                                    ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_Y, 1.0f);
                                    AnimatorSet animatorSet = new AnimatorSet();
                                    animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
                                    animatorSet.setInterpolator(new DecelerateInterpolator());
                                    animatorSet.setDuration(500L);
                                    animatorSet.setStartDelay(20L);
                                    animatorSet.addListener(new r3.o(s2Var, t2Var5, 2));
                                    animatorSet.start();
                                }
                                arrayList6.clear();
                                s2Var.f13482o.remove(arrayList6);
                                break;
                        }
                    }
                }.run();
            }
            this.f13490x = false;
            if (z9) {
                final ArrayList arrayList6 = new ArrayList();
                arrayList6.addAll(arrayList3);
                this.f13484q.add(arrayList6);
                arrayList3.clear();
                final int i10 = 1;
                new Runnable() { // from class: hc.o2
                    @Override // java.lang.Runnable
                    public final void run() {
                        int i11 = i10;
                        long j10 = 400;
                        s2 s2Var = this;
                        ArrayList arrayList7 = arrayList6;
                        switch (i11) {
                            case 0:
                                gi.k.m(arrayList7, "$moves");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj2 : arrayList7) {
                                    gi.k.l(obj2, "moves");
                                    q2 q2Var = (q2) obj2;
                                    androidx.recyclerview.widget.t2 t2Var2 = q2Var.f13457a;
                                    gi.k.m(t2Var2, "holder");
                                    View view2 = t2Var2.itemView;
                                    gi.k.l(view2, "holder.itemView");
                                    int i12 = q2Var.f13460d - q2Var.f13458b;
                                    int i13 = q2Var.f13461e - q2Var.f13459c;
                                    if (i12 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    if (i13 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    ViewPropertyAnimator viewPropertyAnimatorAnimate2 = view2.animate();
                                    viewPropertyAnimatorAnimate2.setInterpolator(s2.f13477z);
                                    s2Var.f13486s.add(t2Var2);
                                    viewPropertyAnimatorAnimate2.setDuration(!s2Var.f13490x ? 100L : 400L).setListener(new androidx.recyclerview.widget.n(s2Var, t2Var2, i12, view2, i13, viewPropertyAnimatorAnimate2, 1)).start();
                                }
                                arrayList7.clear();
                                s2Var.f13483p.remove(arrayList7);
                                break;
                            case 1:
                                gi.k.m(arrayList7, "$changes");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj3 : arrayList7) {
                                    gi.k.l(obj3, "changes");
                                    p2 p2Var = (p2) obj3;
                                    androidx.recyclerview.widget.t2 t2Var3 = p2Var.f13429a;
                                    View view3 = t2Var3 != null ? t2Var3.itemView : null;
                                    androidx.recyclerview.widget.t2 t2Var4 = p2Var.f13430b;
                                    View view4 = t2Var4 != null ? t2Var4.itemView : null;
                                    PathInterpolator pathInterpolator = s2.f13477z;
                                    ArrayList arrayList8 = s2Var.f13488u;
                                    if (view3 != null) {
                                        ViewPropertyAnimator duration = view3.animate().setDuration(j10);
                                        gi.k.l(duration, "view.animate().setDurati…ngeDuration\n            )");
                                        arrayList8.add(p2Var.f13429a);
                                        duration.translationX(p2Var.f13433e - p2Var.f13431c);
                                        duration.translationY(p2Var.f13434f - p2Var.f13432d);
                                        duration.alpha(0.0f).setDuration(j10).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, duration, view3, 0)).start();
                                    }
                                    if (view4 != null) {
                                        ViewPropertyAnimator viewPropertyAnimatorAnimate3 = view4.animate();
                                        arrayList8.add(p2Var.f13430b);
                                        j10 = 400;
                                        viewPropertyAnimatorAnimate3.translationX(0.0f).translationY(0.0f).setDuration(400L).alpha(1.0f).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, viewPropertyAnimatorAnimate3, view4, 1)).start();
                                    } else {
                                        j10 = 400;
                                    }
                                }
                                arrayList7.clear();
                                s2Var.f13484q.remove(arrayList7);
                                break;
                            default:
                                gi.k.m(arrayList7, "$additions");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj4 : arrayList7) {
                                    gi.k.l(obj4, "additions");
                                    androidx.recyclerview.widget.t2 t2Var5 = (androidx.recyclerview.widget.t2) obj4;
                                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.ALPHA, 0.0f, 1.0f);
                                    t2Var5.itemView.setScaleX(0.0f);
                                    t2Var5.itemView.setScaleY(0.0f);
                                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_X, 1.0f);
                                    ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_Y, 1.0f);
                                    AnimatorSet animatorSet = new AnimatorSet();
                                    animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
                                    animatorSet.setInterpolator(new DecelerateInterpolator());
                                    animatorSet.setDuration(500L);
                                    animatorSet.setStartDelay(20L);
                                    animatorSet.addListener(new r3.o(s2Var, t2Var5, 2));
                                    animatorSet.start();
                                }
                                arrayList7.clear();
                                s2Var.f13482o.remove(arrayList7);
                                break;
                        }
                    }
                }.run();
            }
            if (z10) {
                final ArrayList arrayList7 = new ArrayList();
                arrayList7.addAll(arrayList4);
                this.f13482o.add(arrayList7);
                arrayList4.clear();
                final int i11 = 2;
                Runnable runnable = new Runnable() { // from class: hc.o2
                    @Override // java.lang.Runnable
                    public final void run() {
                        int i12 = i11;
                        long j10 = 400;
                        s2 s2Var = this;
                        ArrayList arrayList8 = arrayList7;
                        switch (i12) {
                            case 0:
                                gi.k.m(arrayList8, "$moves");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj2 : arrayList8) {
                                    gi.k.l(obj2, "moves");
                                    q2 q2Var = (q2) obj2;
                                    androidx.recyclerview.widget.t2 t2Var2 = q2Var.f13457a;
                                    gi.k.m(t2Var2, "holder");
                                    View view2 = t2Var2.itemView;
                                    gi.k.l(view2, "holder.itemView");
                                    int i13 = q2Var.f13460d - q2Var.f13458b;
                                    int i14 = q2Var.f13461e - q2Var.f13459c;
                                    if (i13 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    if (i14 != 0) {
                                        view2.animate().translationX(0.0f);
                                    }
                                    ViewPropertyAnimator viewPropertyAnimatorAnimate2 = view2.animate();
                                    viewPropertyAnimatorAnimate2.setInterpolator(s2.f13477z);
                                    s2Var.f13486s.add(t2Var2);
                                    viewPropertyAnimatorAnimate2.setDuration(!s2Var.f13490x ? 100L : 400L).setListener(new androidx.recyclerview.widget.n(s2Var, t2Var2, i13, view2, i14, viewPropertyAnimatorAnimate2, 1)).start();
                                }
                                arrayList8.clear();
                                s2Var.f13483p.remove(arrayList8);
                                break;
                            case 1:
                                gi.k.m(arrayList8, "$changes");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj3 : arrayList8) {
                                    gi.k.l(obj3, "changes");
                                    p2 p2Var = (p2) obj3;
                                    androidx.recyclerview.widget.t2 t2Var3 = p2Var.f13429a;
                                    View view3 = t2Var3 != null ? t2Var3.itemView : null;
                                    androidx.recyclerview.widget.t2 t2Var4 = p2Var.f13430b;
                                    View view4 = t2Var4 != null ? t2Var4.itemView : null;
                                    PathInterpolator pathInterpolator = s2.f13477z;
                                    ArrayList arrayList9 = s2Var.f13488u;
                                    if (view3 != null) {
                                        ViewPropertyAnimator duration = view3.animate().setDuration(j10);
                                        gi.k.l(duration, "view.animate().setDurati…ngeDuration\n            )");
                                        arrayList9.add(p2Var.f13429a);
                                        duration.translationX(p2Var.f13433e - p2Var.f13431c);
                                        duration.translationY(p2Var.f13434f - p2Var.f13432d);
                                        duration.alpha(0.0f).setDuration(j10).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, duration, view3, 0)).start();
                                    }
                                    if (view4 != null) {
                                        ViewPropertyAnimator viewPropertyAnimatorAnimate3 = view4.animate();
                                        arrayList9.add(p2Var.f13430b);
                                        j10 = 400;
                                        viewPropertyAnimatorAnimate3.translationX(0.0f).translationY(0.0f).setDuration(400L).alpha(1.0f).setInterpolator(pathInterpolator).setListener(new r2(s2Var, p2Var, viewPropertyAnimatorAnimate3, view4, 1)).start();
                                    } else {
                                        j10 = 400;
                                    }
                                }
                                arrayList8.clear();
                                s2Var.f13484q.remove(arrayList8);
                                break;
                            default:
                                gi.k.m(arrayList8, "$additions");
                                gi.k.m(s2Var, "this$0");
                                for (Object obj4 : arrayList8) {
                                    gi.k.l(obj4, "additions");
                                    androidx.recyclerview.widget.t2 t2Var5 = (androidx.recyclerview.widget.t2) obj4;
                                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.ALPHA, 0.0f, 1.0f);
                                    t2Var5.itemView.setScaleX(0.0f);
                                    t2Var5.itemView.setScaleY(0.0f);
                                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_X, 1.0f);
                                    ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(t2Var5.itemView, (Property<View, Float>) View.SCALE_Y, 1.0f);
                                    AnimatorSet animatorSet = new AnimatorSet();
                                    animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
                                    animatorSet.setInterpolator(new DecelerateInterpolator());
                                    animatorSet.setDuration(500L);
                                    animatorSet.setStartDelay(20L);
                                    animatorSet.addListener(new r3.o(s2Var, t2Var5, 2));
                                    animatorSet.start();
                                }
                                arrayList8.clear();
                                s2Var.f13482o.remove(arrayList8);
                                break;
                        }
                    }
                };
                if (!z11 && !z3 && !z9) {
                    runnable.run();
                    return;
                }
                View view2 = ((androidx.recyclerview.widget.t2) arrayList7.get(0)).itemView;
                gi.k.l(view2, "additions[0].itemView");
                if (view2.getTag() != null && gi.k.d(view2.getTag(), "preferencecategory")) {
                    runnable.run();
                } else {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.k0.n(view2, runnable, 100L);
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.y2
    public final boolean l(androidx.recyclerview.widget.t2 t2Var) {
        gi.k.m(t2Var, "holder");
        t(t2Var);
        t2Var.itemView.setAlpha(0.0f);
        this.f13479l.add(t2Var);
        int i6 = this.f13489v;
        if ((i6 & 8) != 0) {
            return true;
        }
        this.f13489v = i6 | 8;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public final boolean m(androidx.recyclerview.widget.t2 t2Var, androidx.recyclerview.widget.t2 t2Var2, int i6, int i10, int i11, int i12) {
        gi.k.m(t2Var, "oldHolder");
        gi.k.m(t2Var2, "newHolder");
        if (t2Var == t2Var2) {
            return n(t2Var, i6, i10, i11, i12);
        }
        float translationX = t2Var.itemView.getTranslationX();
        float translationY = t2Var.itemView.getTranslationY();
        float alpha = t2Var.itemView.getAlpha();
        t(t2Var);
        t2Var.itemView.setTranslationX(translationX);
        t2Var.itemView.setTranslationY(translationY);
        t2Var.itemView.setAlpha(alpha);
        t(t2Var2);
        t2Var2.itemView.setTranslationX(-((int) ((i11 - i6) - translationX)));
        t2Var2.itemView.setTranslationY(-((int) ((i12 - i10) - translationY)));
        t2Var2.itemView.setAlpha(0.0f);
        this.f13481n.add(new p2(t2Var, t2Var2, i6, i10, i11, i12));
        int i13 = this.f13489v;
        if ((i13 & 4) != 0) {
            return true;
        }
        this.f13489v = i13 | 4;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public final boolean n(androidx.recyclerview.widget.t2 t2Var, int i6, int i10, int i11, int i12) {
        gi.k.m(t2Var, "holder");
        View view = t2Var.itemView;
        gi.k.l(view, "holder.itemView");
        int translationX = i6 + ((int) t2Var.itemView.getTranslationX());
        int translationY = i10 + ((int) t2Var.itemView.getTranslationY());
        t(t2Var);
        int i13 = i11 - translationX;
        int i14 = i12 - translationY;
        if (i13 == 0 && i14 == 0) {
            d(t2Var);
            return false;
        }
        if (i13 != 0) {
            view.setTranslationX(-i13);
        }
        if (i14 != 0) {
            view.setTranslationY(-i14);
        }
        this.f13480m.add(new q2(t2Var, translationX, translationY, i11, i12));
        int i15 = this.f13489v;
        if ((i15 & 2) != 0) {
            return true;
        }
        this.f13489v = i15 | 2;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public final boolean o(androidx.recyclerview.widget.t2 t2Var) {
        gi.k.m(t2Var, "holder");
        t(t2Var);
        this.f13478k.add(t2Var);
        if (t2Var.itemView.getBottom() > this.w) {
            this.w = t2Var.itemView.getBottom();
        }
        int i6 = this.f13489v;
        if ((i6 & 1) == 0) {
            this.f13489v = i6 | 1;
        }
        return true;
    }

    public final void q(ArrayList arrayList) {
        gi.k.m(arrayList, "viewHolders");
        int size = arrayList.size() - 1;
        if (size < 0) {
            return;
        }
        while (true) {
            int i6 = size - 1;
            Object obj = arrayList.get(size);
            gi.k.j(obj);
            ((androidx.recyclerview.widget.t2) obj).itemView.animate().cancel();
            if (i6 < 0) {
                return;
            } else {
                size = i6;
            }
        }
    }

    public final void r(androidx.recyclerview.widget.t2 t2Var, ArrayList arrayList) {
        int size = arrayList.size() - 1;
        if (size < 0) {
            return;
        }
        while (true) {
            int i6 = size - 1;
            p2 p2Var = (p2) arrayList.get(size);
            if (s(p2Var, t2Var) && p2Var.f13429a == null && p2Var.f13430b == null) {
                arrayList.remove(p2Var);
            }
            if (i6 < 0) {
                return;
            } else {
                size = i6;
            }
        }
    }

    public final boolean s(p2 p2Var, androidx.recyclerview.widget.t2 t2Var) {
        if (p2Var.f13430b == t2Var) {
            p2Var.f13430b = null;
        } else {
            if (p2Var.f13429a != t2Var) {
                return false;
            }
            p2Var.f13429a = null;
        }
        gi.k.j(t2Var);
        t2Var.itemView.setAlpha(1.0f);
        t2Var.itemView.setTranslationX(0.0f);
        t2Var.itemView.setTranslationY(0.0f);
        d(t2Var);
        return true;
    }

    public final void t(androidx.recyclerview.widget.t2 t2Var) {
        if (f13476y == null) {
            f13476y = new ValueAnimator().getInterpolator();
        }
        t2Var.itemView.animate().setInterpolator(f13476y);
        f(t2Var);
    }
}
