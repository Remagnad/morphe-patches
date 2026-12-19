package p1;

import android.support.v4.media.e;
import androidx.collection.l;
import androidx.lifecycle.ViewModel;

/* JADX INFO: loaded from: classes.dex */
public final class c extends ViewModel {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b f19575h = new b();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f19576e = new l();

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        l lVar = this.f19576e;
        int i6 = lVar.f1438i;
        if (i6 > 0) {
            e.w(lVar.f1437h[0]);
            throw null;
        }
        Object[] objArr = lVar.f1437h;
        for (int i10 = 0; i10 < i6; i10++) {
            objArr[i10] = null;
        }
        lVar.f1438i = 0;
    }
}
