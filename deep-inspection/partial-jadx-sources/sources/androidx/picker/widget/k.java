package androidx.picker.widget;

import android.transition.Transition;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Transition.TransitionListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public f.e f2659a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerSelectLayout f2660b;

    public k(SeslAppPickerSelectLayout seslAppPickerSelectLayout) {
        this.f2660b = seslAppPickerSelectLayout;
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionCancel(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionEnd(Transition transition) {
        f.e eVar = this.f2659a;
        if (eVar != null) {
            eVar.run();
        }
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionPause(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionResume(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionStart(Transition transition) {
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f2660b;
        androidx.recyclerview.widget.t1 itemAnimator = seslAppPickerSelectLayout.f2330i.getItemAnimator();
        if (itemAnimator != null) {
            x1.b.a(seslAppPickerSelectLayout, "setItemAnimator = null");
            SeslAppPickerGridView seslAppPickerGridView = seslAppPickerSelectLayout.f2330i;
            seslAppPickerGridView.clearAnimation();
            seslAppPickerGridView.setItemAnimator(null);
            this.f2659a = new f.e(8, this, itemAnimator);
        }
    }
}
