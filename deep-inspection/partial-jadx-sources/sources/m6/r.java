package m6;

import com.google.android.material.chip.SeslExpandableContainer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17528e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslExpandableContainer f17529h;

    public /* synthetic */ r(SeslExpandableContainer seslExpandableContainer, int i6) {
        this.f17528e = i6;
        this.f17529h = seslExpandableContainer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f17528e;
        SeslExpandableContainer seslExpandableContainer = this.f17529h;
        switch (i6) {
            case 0:
                seslExpandableContainer.f5111i.setExpanded(seslExpandableContainer.f5113k);
                break;
            default:
                seslExpandableContainer.f5111i.setExpanded(seslExpandableContainer.f5113k);
                break;
        }
    }
}
