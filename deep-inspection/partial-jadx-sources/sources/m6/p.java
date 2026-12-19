package m6;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class p extends ValueAnimator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WeakReference f17522e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float[] f17523h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f17524i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ArrayList f17525j;

    public static p b(float... fArr) {
        p pVar = new p();
        pVar.setFloatValues(fArr);
        pVar.f17523h = fArr;
        pVar.f17524i = new ArrayList();
        pVar.f17525j = new ArrayList();
        return pVar;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final p clone() {
        p pVarB = b(this.f17523h);
        ArrayList arrayList = this.f17524i;
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                pVarB.addUpdateListener((ValueAnimator.AnimatorUpdateListener) it.next());
            }
        }
        ArrayList arrayList2 = this.f17525j;
        if (arrayList2 != null) {
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                pVarB.addListener((Animator.AnimatorListener) it2.next());
            }
        }
        return pVarB;
    }

    @Override // android.animation.Animator
    public final void addListener(Animator.AnimatorListener animatorListener) {
        super.addListener(animatorListener);
        this.f17525j.add(animatorListener);
    }

    @Override // android.animation.ValueAnimator
    public final void addUpdateListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        super.addUpdateListener(animatorUpdateListener);
        this.f17524i.add(animatorUpdateListener);
    }

    @Override // android.animation.Animator
    public final void setTarget(Object obj) {
        this.f17522e = new WeakReference((View) obj);
        super.setTarget(obj);
    }
}
