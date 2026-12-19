package s8;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class c extends com.android.wm.shell.pip.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ d f22026e;

    public c(d dVar) {
        this.f22026e = dVar;
    }

    @Override // com.android.wm.shell.pip.g
    public final void onExpandPip() {
        Iterator it = this.f22026e.f22031k.iterator();
        while (it.hasNext()) {
            ((com.android.wm.shell.pip.g) it.next()).onExpandPip();
        }
    }

    @Override // com.android.wm.shell.pip.g
    public final void onPipAnimationStarted() {
        Iterator it = this.f22026e.f22031k.iterator();
        while (it.hasNext()) {
            ((com.android.wm.shell.pip.g) it.next()).onPipAnimationStarted();
        }
    }

    @Override // com.android.wm.shell.pip.g
    public final void onPipResourceDimensionsChanged(int i6, int i10) {
        Iterator it = this.f22026e.f22031k.iterator();
        while (it.hasNext()) {
            ((com.android.wm.shell.pip.g) it.next()).onPipResourceDimensionsChanged(i6, i10);
        }
    }
}
