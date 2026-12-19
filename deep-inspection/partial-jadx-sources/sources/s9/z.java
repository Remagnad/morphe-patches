package s9;

import android.animation.ValueAnimator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;

/* JADX INFO: loaded from: classes.dex */
public final class z extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22343e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22344h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f22345i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f22346j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(int i6, c9.i0 i0Var, i0 i0Var2) {
        super(0);
        this.f22344h = i6;
        this.f22345i = i0Var2;
        this.f22346j = i0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22343e) {
            case 0:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(HotseatCellLayout hotseatCellLayout, int i6, ic.o oVar) {
        super(0);
        this.f22345i = hotseatCellLayout;
        this.f22344h = i6;
        this.f22346j = oVar;
    }

    public final void invoke() {
        int i6 = this.f22343e;
        Object obj = this.f22346j;
        LogTag logTag = this.f22345i;
        int i10 = this.f22344h;
        switch (i6) {
            case 0:
                i9.c.f14208e.f(SALogging.Constants.Screen.APPS_QUICK_OPTIONS, String.valueOf(i10));
                ((i0) logTag).f22182i.f(((c9.i0) obj).d());
                return;
            default:
                HotseatCellLayout hotseatCellLayout = (HotseatCellLayout) logTag;
                LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder doOnEnd");
                FolderIconView folderIconViewN = hotseatCellLayout.n(i10);
                if (folderIconViewN != null) {
                    ic.o oVar = (ic.o) obj;
                    if (ValueAnimator.areAnimatorsEnabled()) {
                        HotseatViewModel hotseatViewModel = oVar.f14263h.f6964n;
                        if (hotseatViewModel != null) {
                            fc.i iVarG = hotseatViewModel.G(i10);
                            if (iVarG != null) {
                                hotseatViewModel.f6982d0 = new mm.f(iVarG, 0L);
                                return;
                            }
                            return;
                        }
                        gi.k.Z("viewModel");
                        throw null;
                    }
                    folderIconViewN.postDelayed(new ka.s(folderIconViewN, 2), 100L);
                    return;
                }
                return;
        }
    }
}
