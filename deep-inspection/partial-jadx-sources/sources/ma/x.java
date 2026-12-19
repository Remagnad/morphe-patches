package ma;

import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17713e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17714h;

    public /* synthetic */ x(ApplistViewModel applistViewModel, int i6) {
        this.f17713e = i6;
        this.f17714h = applistViewModel;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f17713e;
        ApplistViewModel applistViewModel = this.f17714h;
        switch (i6) {
            case 0:
                applistViewModel.getClass();
                return gi.k.q(Integer.valueOf(!(((ha.e) obj).c() instanceof FolderItem) ? 1 : 0), Integer.valueOf(!(((ha.e) obj2).c() instanceof FolderItem) ? 1 : 0));
            default:
                applistViewModel.getClass();
                return gi.k.q(Integer.valueOf(!(((ha.e) obj).c() instanceof FolderItem) ? 1 : 0), Integer.valueOf(!(((ha.e) obj2).c() instanceof FolderItem) ? 1 : 0));
        }
    }
}
