package t9;

import androidx.recyclerview.widget.i0;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j extends i0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f22923c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f22924d;

    public j(ArrayList arrayList, int i6) {
        this.f22923c = arrayList;
        this.f22924d = i6;
    }

    @Override // androidx.recyclerview.widget.i0
    public final int c(int i6) {
        if (((Number) this.f22923c.get(i6)).intValue() == 2) {
            return this.f22924d;
        }
        return 1;
    }
}
