package wk;

import android.hardware.display.DisplayManager;
import android.view.WindowManager;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements DisplayManager.DisplayListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ m f25107a;

    public k(m mVar) {
        this.f25107a = mVar;
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public final void onDisplayAdded(int i6) {
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public final void onDisplayChanged(int i6) {
        ArrayList arrayList;
        m mVar = this.f25107a;
        int rotation = ((WindowManager) mVar.f25108a.getSystemService("window")).getDefaultDisplay().getRotation();
        int i10 = mVar.f25110c;
        if (rotation == i10) {
            return;
        }
        boolean z2 = true;
        if ((rotation != 1 || i10 != 3) && (rotation != 3 || i10 != 1)) {
            z2 = false;
        }
        if (z2 && (arrayList = mVar.f25109b) != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((l) it.next()).onReversedDisplay();
            }
        }
        mVar.f25110c = rotation;
    }

    @Override // android.hardware.display.DisplayManager.DisplayListener
    public final void onDisplayRemoved(int i6) {
    }
}
