package m2;

import androidx.picker.loader.select.AllAppsSelectableItem;
import androidx.picker.loader.select.CategorySelectableItem;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements DisposableHandle {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17397e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DisposableHandle f17398h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f17399i;

    public /* synthetic */ a(DisposableHandle disposableHandle, ArrayList arrayList, int i6) {
        this.f17397e = i6;
        this.f17398h = disposableHandle;
        this.f17399i = arrayList;
    }

    @Override // kotlinx.coroutines.DisposableHandle
    public final void dispose() {
        int i6 = this.f17397e;
        List list = this.f17399i;
        DisposableHandle disposableHandle = this.f17398h;
        switch (i6) {
            case 0:
                AllAppsSelectableItem.m32bindSelectableItemList$lambda4(disposableHandle, list);
                break;
            default:
                CategorySelectableItem.m33bindSelectableItemList$lambda3(disposableHandle, list);
                break;
        }
    }
}
