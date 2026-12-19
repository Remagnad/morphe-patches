package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17716e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Comparator f17717h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17718i;

    public /* synthetic */ y(Comparator comparator, ApplistViewModel applistViewModel, int i6) {
        this.f17716e = i6;
        this.f17717h = comparator;
        this.f17718i = applistViewModel;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f17716e;
        ApplistViewModel applistViewModel = this.f17718i;
        Comparator comparator = this.f17717h;
        switch (i6) {
            case 0:
                int iCompare = comparator.compare(obj, obj2);
                return iCompare != 0 ? iCompare : gi.k.q(Integer.valueOf(ApplistViewModel.e(applistViewModel, (ha.e) obj)), Integer.valueOf(ApplistViewModel.e(applistViewModel, (ha.e) obj2)));
            case 1:
                int iCompare2 = comparator.compare(obj, obj2);
                return iCompare2 != 0 ? iCompare2 : gi.k.q(ApplistViewModel.b(applistViewModel, (ha.e) obj), ApplistViewModel.b(applistViewModel, (ha.e) obj2));
            case 2:
                int iCompare3 = comparator.compare(obj, obj2);
                return iCompare3 != 0 ? iCompare3 : gi.k.q(ApplistViewModel.b(applistViewModel, (ha.e) obj), ApplistViewModel.b(applistViewModel, (ha.e) obj2));
            default:
                int iCompare4 = comparator.compare(obj, obj2);
                return iCompare4 != 0 ? iCompare4 : gi.k.q(Integer.valueOf(ApplistViewModel.e(applistViewModel, (ha.e) obj)), Integer.valueOf(ApplistViewModel.e(applistViewModel, (ha.e) obj2)));
        }
    }
}
