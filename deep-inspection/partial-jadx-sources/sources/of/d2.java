package of;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.ScaleAnimation;
import androidx.databinding.Observable;
import androidx.databinding.ObservableInt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final class d2 extends Observable.OnPropertyChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n2 f19010a;

    public d2(n2 n2Var) {
        this.f19010a = n2Var;
    }

    @Override // androidx.databinding.Observable.OnPropertyChangedCallback
    public final void onPropertyChanged(Observable observable, int i6) {
        int i10;
        WorkspaceCellLayout workspaceCellLayout;
        ObservableInt observableInt = observable instanceof ObservableInt ? (ObservableInt) observable : null;
        if (observableInt == null || (i10 = observableInt.get()) == 0) {
            return;
        }
        int i11 = 0;
        boolean z2 = i10 == 1;
        n2 n2Var = this.f19010a;
        int iIntValue = ((Number) n2Var.f19188h.f7551t.getValue()).intValue();
        n2Var.getClass();
        int iMax = Integer.max(0, iIntValue - 1);
        an.c cVar = new an.c(iMax, iIntValue + (n2Var.f19204y.isCoverSyncedDisplay() ? 2 : 1));
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.addListener(new c2(z2, n2Var, cVar));
        int i12 = cVar.f534h;
        if (iMax <= i12) {
            while (true) {
                kf.k kVarQ = n2Var.q(n2Var.f19187e.Y(iMax));
                if (kVarQ != null && (workspaceCellLayout = kVarQ.f16511h) != null) {
                    float f10 = z2 ? 1.0f : 0.0f;
                    Property property = ViewGroup.ALPHA;
                    float[] fArr = new float[2];
                    fArr[i11] = f10;
                    fArr[1] = 1 - f10;
                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(workspaceCellLayout, (Property<WorkspaceCellLayout, Float>) property, fArr);
                    objectAnimatorOfFloat.setDuration(300L);
                    float f11 = z2 ? 1.0f : 0.0f;
                    float f12 = z2 ? 0.9f : 1.0f;
                    int childCount = workspaceCellLayout.getChildCount();
                    for (int i13 = i11; i13 < childCount; i13++) {
                        View childAt = workspaceCellLayout.getChildAt(i13);
                        if (childAt != null) {
                            AnimatorSet animatorSet2 = new AnimatorSet();
                            new ScaleAnimation(f11, f12, f11, f12, childAt.getWidth() / 2.0f, childAt.getHeight() / 2.0f);
                            animatorSet.play(animatorSet2).with(objectAnimatorOfFloat);
                        }
                    }
                }
                if (iMax == i12) {
                    break;
                }
                iMax++;
                i11 = 0;
            }
        }
        LogTagBuildersKt.info(n2Var, "Start grid animation, is fadeout :  " + z2);
        animatorSet.start();
    }
}
