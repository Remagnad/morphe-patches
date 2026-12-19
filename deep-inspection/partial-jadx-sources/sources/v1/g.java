package v1;

import androidx.picker.features.composable.title.ComposableTitleViewHolder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements DisposableHandle {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24198e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f24199h;

    public /* synthetic */ g(ArrayList arrayList, int i6) {
        this.f24198e = i6;
        this.f24199h = arrayList;
    }

    @Override // kotlinx.coroutines.DisposableHandle
    public final void dispose() {
        int i6 = this.f24198e;
        List list = this.f24199h;
        switch (i6) {
            case 0:
                gi.k.m(list, "$disposableHandleList");
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    ((DisposableHandle) it.next()).dispose();
                }
                break;
            case 1:
                gi.k.m(list, "$disposableHandleList");
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    ((DisposableHandle) it2.next()).dispose();
                }
                break;
            case 2:
                gi.k.m(list, "$disposableHandleList");
                Iterator it3 = list.iterator();
                while (it3.hasNext()) {
                    ((DisposableHandle) it3.next()).dispose();
                }
                break;
            default:
                ComposableTitleViewHolder.m17bindData$lambda6(list);
                break;
        }
    }
}
