package eb;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconStyle;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9380e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9381h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(o0 o0Var, int i6) {
        super(0);
        this.f9380e = i6;
        this.f9381h = o0Var;
    }

    public final void invoke() {
        FolderItem folderItem;
        bb.g gVar;
        boolean z2 = false;
        int i6 = this.f9380e;
        o0 o0Var = this.f9381h;
        switch (i6) {
            case 0:
                o0.x(o0Var, 0, null, false, 15);
                break;
            case 1:
                o0Var.s();
                break;
            case 2:
                bb.g gVar2 = o0Var.f9503n;
                if (gVar2 != null && (folderItem = gVar2.f3689h) != null) {
                    Integer value = folderItem.getColor().getValue();
                    if (value != null) {
                        o0Var.n().s1(value.intValue(), folderItem.getUseCustomColor(), true, o0Var.u());
                    }
                    if (o0Var.p().i() && (gVar = o0Var.f9503n) != null) {
                        IconStyle iconStyleO = o0Var.o(gVar);
                        IconStyle iconStyle = o0Var.n().I;
                        if (iconStyle != null && iconStyleO.getTextColor() == iconStyle.getTextColor()) {
                            z2 = true;
                        }
                        boolean z3 = !z2;
                        if (z3) {
                            o0Var.n().b1(iconStyleO.getTextColor());
                        }
                        u1 u1Var = o0Var.p().f9613h;
                        if (u1Var != null) {
                            u1Var.d(z3);
                        }
                        break;
                    }
                }
                break;
            default:
                o0Var.q().g(o0Var.getHoneyData().getId());
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0028  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() {
        boolean z2;
        int i6 = this.f9380e;
        o0 o0Var = this.f9381h;
        switch (i6) {
            case 5:
                hb.j0 j0Var = (hb.j0) o0Var.q().f6839v.get(Integer.valueOf(o0Var.getHoneyData().getId()));
                if (j0Var != null) {
                    z2 = j0Var.f13105d;
                }
                return Boolean.valueOf(z2);
            default:
                return Boolean.valueOf(o0.t(o0Var.getContext()));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        FolderItem folderItem;
        MutableLiveData<Integer> color;
        mm.n nVar = mm.n.f17980a;
        switch (this.f9380e) {
            case 0:
                invoke();
                return nVar;
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                bb.g gVar = this.f9381h.f9503n;
                Integer value = (gVar == null || (folderItem = gVar.f3689h) == null || (color = folderItem.getColor()) == null) ? null : color.getValue();
                return Integer.valueOf(value == null ? -1 : value.intValue());
            case 4:
                invoke();
                return nVar;
            case 5:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }
}
