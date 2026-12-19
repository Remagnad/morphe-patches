package lf;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.folderlock.Lockable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends i0 implements Lockable {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final FolderItem f16911m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16912n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16913o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16914p;

    public d0(FolderItem folderItem, int i6, int i10, int i11) {
        gi.k.m(folderItem, ParserConstants.TAG_ITEM);
        this.f16911m = folderItem;
        this.f16912n = i6;
        this.f16913o = i10;
        this.f16914p = i11;
    }

    public static d0 i(d0 d0Var) {
        FolderItem folderItem = d0Var.f16911m;
        int i6 = d0Var.f16912n;
        int i10 = d0Var.f16913o;
        int i11 = d0Var.f16914p;
        d0Var.getClass();
        gi.k.m(folderItem, ParserConstants.TAG_ITEM);
        return new d0(folderItem, i6, i10, i11);
    }

    @Override // lf.i0
    public final int c() {
        return this.f16912n;
    }

    @Override // lf.i0
    public final int d() {
        return this.f16913o;
    }

    @Override // lf.i0
    public final int e() {
        return this.f16914p;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d0)) {
            return false;
        }
        d0 d0Var = (d0) obj;
        return gi.k.d(this.f16911m, d0Var.f16911m) && this.f16912n == d0Var.f16912n && this.f16913o == d0Var.f16913o && this.f16914p == d0Var.f16914p;
    }

    @Override // lf.i0
    public final void f(int i6) {
        this.f16912n = i6;
    }

    @Override // lf.i0
    public final void g(int i6) {
        this.f16913o = i6;
    }

    @Override // lf.i0, com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f16911m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return this.f16911m.getA11yLabel();
    }

    @Override // lf.i0
    public final void h(int i6) {
        this.f16914p = i6;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f16914p) + i4.e.e(this.f16913o, i4.e.e(this.f16912n, this.f16911m.hashCode() * 31, 31), 31);
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isFolderItem() {
        return true;
    }

    @Override // lf.i0, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isLocked() {
        Boolean value = this.f16911m.isLocked().getValue();
        if (value == null) {
            value = Boolean.FALSE;
        }
        return value.booleanValue();
    }

    public final FolderItem j() {
        return this.f16911m;
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object lock(Continuation continuation) {
        Object objEmit = this.f16911m.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(true), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }

    public final String toString() {
        return "Folder(item=" + this.f16911m + ", pageId=" + this.f16912n + ", x=" + this.f16913o + ", y=" + this.f16914p + ")";
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object unLock(Continuation continuation) {
        Object objEmit = this.f16911m.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(false), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }
}
