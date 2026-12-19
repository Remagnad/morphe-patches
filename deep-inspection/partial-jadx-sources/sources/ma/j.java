package ma;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17625e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(int i6, Object obj) {
        super(0, obj, ApplistViewModel.class, "cancelChangingGrid", "cancelChangingGrid()V");
        this.f17625e = i6;
        if (i6 == 1) {
            super(0, obj, ApplistViewModel.class, "refreshIconAndLabel", "refreshIconAndLabel()V");
        } else if (i6 != 2) {
        } else {
            super(0, obj, ApplistViewModel.class, "saveChangedGrid", "saveChangedGrid()V");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f17625e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        switch (this.f17625e) {
            case 0:
                ((ApplistViewModel) this.receiver).s();
                break;
            case 1:
                ApplistViewModel applistViewModel = (ApplistViewModel) this.receiver;
                applistViewModel.getClass();
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new a1(applistViewModel, null), 3, null);
                break;
            default:
                ((ApplistViewModel) this.receiver).w0();
                break;
        }
    }
}
