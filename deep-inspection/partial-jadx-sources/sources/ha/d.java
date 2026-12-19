package ha;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.folderlock.Lockable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends e implements Lockable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FolderItem f12936e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12937h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12938i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f12939j;

    public d(FolderItem folderItem, int i6, int i10) {
        gi.k.m(folderItem, ParserConstants.TAG_ITEM);
        this.f12936e = folderItem;
        this.f12937h = i6;
        this.f12938i = i10;
        this.f12939j = false;
    }

    @Override // ha.e
    public final boolean b() {
        return this.f12939j;
    }

    @Override // ha.e
    public final IconItem c() {
        return this.f12936e;
    }

    @Override // ha.e
    public final int d() {
        return this.f12937h;
    }

    @Override // ha.e
    public final int e() {
        return this.f12938i;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return gi.k.d(this.f12936e, dVar.f12936e) && this.f12937h == dVar.f12937h && this.f12938i == dVar.f12938i && this.f12939j == dVar.f12939j;
    }

    @Override // ha.e
    public final void f() {
        this.f12939j = false;
    }

    @Override // ha.e
    public final void g(int i6) {
        this.f12937h = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f12936e;
    }

    @Override // ha.e
    public final void h(int i6) {
        this.f12938i = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f12938i, i4.e.e(this.f12937h, this.f12936e.hashCode() * 31, 31), 31);
        boolean z2 = this.f12939j;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    @Override // ha.e, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isFolderItem() {
        return true;
    }

    @Override // ha.e, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isLocked() {
        Boolean value = this.f12936e.isLocked().getValue();
        if (value == null) {
            value = Boolean.FALSE;
        }
        return value.booleanValue();
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object lock(Continuation continuation) {
        Object objEmit = this.f12936e.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(true), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }

    public final String toString() {
        return "Folder(item=" + this.f12936e + ", pageRank=" + this.f12937h + ", rank=" + this.f12938i + ", dragged=" + this.f12939j + ")";
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object unLock(Continuation continuation) {
        Object objEmit = this.f12936e.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(false), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }
}
