package fc;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.folderlock.Lockable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends i implements Lockable {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FolderItem f10981j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10982k;

    public f(FolderItem folderItem, int i6) {
        gi.k.m(folderItem, ParserConstants.TAG_ITEM);
        this.f10981j = folderItem;
        this.f10982k = i6;
    }

    @Override // fc.i
    public final IconItem b() {
        return this.f10981j;
    }

    @Override // fc.i
    public final int c() {
        return this.f10982k;
    }

    @Override // fc.i
    public final void d(int i6) {
        this.f10982k = i6;
    }

    public final FolderItem e() {
        return this.f10981j;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return gi.k.d(this.f10981j, fVar.f10981j) && this.f10982k == fVar.f10982k;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f10981j;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f10982k) + (this.f10981j.hashCode() * 31);
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isFolderItem() {
        return true;
    }

    @Override // fc.i, com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isLocked() {
        Boolean value = this.f10981j.isLocked().getValue();
        if (value == null) {
            value = Boolean.FALSE;
        }
        return value.booleanValue();
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object lock(Continuation continuation) {
        Object objEmit = this.f10981j.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(true), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }

    public final String toString() {
        return "Folder(item=" + this.f10981j + ", rank=" + this.f10982k + ")";
    }

    @Override // com.honeyspace.ui.common.folderlock.Lockable
    public final Object unLock(Continuation continuation) {
        Object objEmit = this.f10981j.getFolderEvent().getLockOrUnLock().emit(Boxing.boxBoolean(false), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }
}
