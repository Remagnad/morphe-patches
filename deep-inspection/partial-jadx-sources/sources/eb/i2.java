package eb;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.graphics.Rect;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.databinding.ObservableList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class i2 extends ObservableList.OnListChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ m2 f9403a;

    public i2(m2 m2Var) {
        this.f9403a = m2Var;
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onChanged(ObservableList observableList) {
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeChanged(ObservableList observableList, int i6, int i10) {
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeInserted(ObservableList observableList, int i6, int i10) {
        Object next;
        cb.n nVar;
        if (observableList != null) {
            List listW0 = nm.m.W0(observableList);
            m2 m2Var = this.f9403a;
            m2Var.getClass();
            ArrayList<d2> arrayList = new ArrayList();
            ArrayList<d2> arrayList2 = new ArrayList();
            Iterator it = listW0.iterator();
            while (true) {
                boolean z2 = true;
                if (!it.hasNext()) {
                    break;
                }
                hb.c cVar = (hb.c) it.next();
                Iterator it2 = m2Var.f9468q.iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    } else {
                        next = it2.next();
                        nVar = (cb.n) next;
                    }
                } while (!(nVar.d().getId() == cVar.f13024a && nVar.e() != cVar.f13025b));
                cb.n nVar2 = (cb.n) next;
                if (nVar2 != null) {
                    int iE = nVar2.e();
                    int i11 = m2Var.f9473v;
                    int i12 = iE / i11;
                    LogTagBuildersKt.info(m2Var, "update position " + nVar2 + " from: " + cVar.f13025b);
                    IconView iconViewN = m2Var.n(nVar2);
                    if (iconViewN != null) {
                        nVar2.i(cVar.f13025b);
                        FastRecyclerViewModel fastRecyclerViewModel = m2Var.f9459h;
                        if (fastRecyclerViewModel != null) {
                            int iE2 = nVar2.e() / i11;
                            if (i12 == fastRecyclerViewModel.getCurrentPage().getValue().intValue() && cVar.f13027d) {
                                Rect rect = new Rect();
                                iconViewN.getDrawingRect(rect);
                                ViewParent parent = iconViewN.getParent();
                                gi.k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
                                ((ViewGroup) parent).offsetDescendantRectToMyCoords(iconViewN, rect);
                                ArrayList arrayList3 = m2Var.f9467p;
                                if (i12 != iE2) {
                                    int iE3 = nVar2.e() % i11;
                                    byte b3 = i12 < iE2 ? (byte) -1 : (byte) 1;
                                    int rank = ((bb.i) arrayList3.get(i12)).f3692e.getRank(iconViewN);
                                    if ((b3 != -1 || rank != i11 - 1 || iE3 != 0) && (b3 != 1 || rank != 0 || iE3 != i11 - 1)) {
                                        z2 = false;
                                    }
                                    if (z2) {
                                        arrayList2.add(new d2(iconViewN, nVar2, i12, iE2, rect));
                                    } else {
                                        m2Var.q(iconViewN, i12, iE2, iE3);
                                    }
                                } else {
                                    ((bb.i) arrayList3.get(i12)).f3692e.removeView(iconViewN);
                                    arrayList.add(new d2(iconViewN, nVar2, i12, iE2, rect));
                                }
                            } else {
                                m2Var.q(iconViewN, i12, iE2, nVar2.e());
                            }
                        }
                    }
                }
            }
            if (!arrayList2.isEmpty()) {
                boolean z3 = android.support.v4.media.e.i(m2Var.f9463l) == 1;
                AnimatorSet animatorSet = m2Var.f9472u;
                if (animatorSet != null) {
                    animatorSet.end();
                }
                AnimatorSet animatorSet2 = new AnimatorSet();
                animatorSet2.setDuration(230L);
                m2Var.f9472u = animatorSet2;
                for (d2 d2Var : arrayList2) {
                    View view = d2Var.f9329a;
                    ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, ((d2Var.f9331c < d2Var.f9332d ? (byte) -1 : (byte) 1) > 0) ^ z3 ? -view.getWidth() : view.getWidth()));
                    view.setVisibility(0);
                    objectAnimatorOfPropertyValuesHolder.addListener(new y0.h1(view, m2Var, d2Var));
                    AnimatorSet animatorSet3 = m2Var.f9472u;
                    if (animatorSet3 != null) {
                        animatorSet3.play(objectAnimatorOfPropertyValuesHolder);
                    }
                }
                AnimatorSet animatorSet4 = m2Var.f9472u;
                if (animatorSet4 != null) {
                    animatorSet4.start();
                }
            }
            for (d2 d2Var2 : arrayList) {
                int i13 = d2Var2.f9332d;
                int iE4 = d2Var2.f9330b.e();
                View view2 = d2Var2.f9329a;
                Rect rect2 = d2Var2.f9333e;
                m2Var.f(i13, iE4, view2, rect2.centerX(), rect2.centerY(), true);
            }
        }
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeMoved(ObservableList observableList, int i6, int i10, int i11) {
    }

    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeRemoved(ObservableList observableList, int i6, int i10) {
    }
}
