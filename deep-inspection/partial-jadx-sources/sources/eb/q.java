package eb;

import android.graphics.drawable.Drawable;
import android.widget.EditText;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9523e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(o0 o0Var) {
        super(0);
        this.f9523e = o0Var;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x00bd  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        boolean z2;
        EditText titleView;
        bb.g gVar;
        FolderIconView folderIconView;
        Drawable icon;
        o0 o0Var = this.f9523e;
        boolean zI = o0Var.p().i();
        LogTagBuildersKt.info(o0Var, "onDestroy opened: " + zI + " " + o0Var.n().d0());
        if (o0Var.n().L0()) {
            o0Var.q().c();
        } else if (zI) {
            FolderSharedViewModel folderSharedViewModelQ = o0Var.q();
            if (folderSharedViewModelQ.f6834q != folderSharedViewModelQ.f6828k.getCurrentDisplay()) {
                o0Var.q().c();
            } else {
                hb.i0 i0VarN = o0Var.n();
                if (i0VarN.r0()) {
                    z2 = false;
                } else {
                    cb.h hVar = i0VarN.H;
                    if ((hVar == null || hVar.f4424r) ? false : true) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2 && o0Var.n().f13063d0) {
                    u1 u1Var = o0Var.p().f9613h;
                    if (u1Var != null) {
                        FolderSharedViewModel folderSharedViewModelQ2 = o0Var.q();
                        folderSharedViewModelQ2.f6835r = u1Var.f9577i;
                        folderSharedViewModelQ2.f6836s = (!InputMethodManagerHelper.INSTANCE.isKeyboardOpen(o0Var.getContext()) || (titleView = u1Var.getTitleView()) == null) ? -1 : titleView.getSelectionStart();
                        OpenFolderFRView openFolderFRView = u1Var.getOpenFolderFRView();
                        folderSharedViewModelQ2.f6832o = openFolderFRView != null ? openFolderFRView.getCurrentPage() : 0;
                        folderSharedViewModelQ2.f6837t = gi.k.d(u1Var.g(), Boolean.TRUE);
                    }
                } else {
                    o0Var.q().c();
                }
            }
        }
        o0Var.p().g();
        super/*com.honeyspace.ui.common.entity.HoneyPot*/.onDestroy();
        if (zI) {
            o0Var.g();
        }
        if (o0Var.q().f6842z == o0Var.getContext().getResources().getConfiguration().hashCode()) {
            o0Var.q().g(o0Var.getHoneyData().getId());
        } else {
            if ((o0Var.n().P == 0 || o0Var.n().P == 1) && (gVar = o0Var.f9503n) != null && (folderIconView = gVar.f3688e) != null && (icon = folderIconView.getIcon()) != null) {
            }
            if (Rune.Companion.getSUPPORT_FOLDER_LOCK() && o0Var.n().f13074k0) {
                o0Var.q().f6840x.put(Integer.valueOf(o0Var.n().f13069i), Boolean.TRUE);
            }
        }
        return mm.n.f17980a;
    }
}
