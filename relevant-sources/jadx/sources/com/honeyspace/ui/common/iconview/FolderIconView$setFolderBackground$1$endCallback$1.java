package com.honeyspace.ui.common.iconview;

import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderIconView$setFolderBackground$1$endCallback$1 extends k implements um.a {
    final /* synthetic */ FolderIconSupplier $supplier;
    final /* synthetic */ FolderIconView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FolderIconView$setFolderBackground$1$endCallback$1(FolderIconSupplier folderIconSupplier, FolderIconView folderIconView) {
        super(0);
        this.$supplier = folderIconSupplier;
        this.this$0 = folderIconView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m159invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m159invoke() {
        this.$supplier.setDrawOnlyIcon(false);
        this.$supplier.setIcon(null);
        this.this$0.setIcon(this.$supplier.get());
    }
}
