package eb;

import android.graphics.drawable.Drawable;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.folderlock.LockOperator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9651e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9652h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FolderItem f9653i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(hb.i0 i0Var, o0 o0Var, FolderItem folderItem) {
        super(0);
        this.f9651e = i0Var;
        this.f9652h = o0Var;
        this.f9653i = folderItem;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        hb.i0 i0Var = this.f9651e;
        boolean z2 = i0Var.f13072j0;
        FolderItem folderItem = this.f9653i;
        o0 o0Var = this.f9652h;
        if (!z2 || i0Var.f13074k0) {
            if (i0Var.f13074k0) {
                o0Var.q().d(o0Var.getContext(), i0Var.f13069i, i0Var.P0());
            }
            BuildersKt__Builders_commonKt.launch$default(o0Var.getHoneyPotScope(), null, null, new y(i0Var, folderItem, null), 3, null);
        } else {
            i0Var.f13070i0 = true;
            o0Var.q().f6838u = i0Var.f13069i;
            j8.m0 m0VarM = o0Var.m();
            Drawable value = folderItem.getIcon().getValue();
            j8.m0.g(m0VarM, 126, LockOperator.REQUEST_UNLOCK, value != null ? k9.a.v0(value, 0, 0, 7) : null);
        }
        return mm.n.f17980a;
    }
}
