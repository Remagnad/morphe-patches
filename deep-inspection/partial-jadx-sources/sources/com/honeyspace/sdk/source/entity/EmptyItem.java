package com.honeyspace.sdk.source.entity;

import com.honeyspace.ui.common.parser.a;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class EmptyItem implements BaseItem {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6265id;
    private final int spanX;
    private final int spanY;

    public EmptyItem(int i6, int i10, int i11) {
        this.f6265id = i6;
        this.spanX = i10;
        this.spanY = i11;
    }

    public static /* synthetic */ EmptyItem copy$default(EmptyItem emptyItem, int i6, int i10, int i11, int i12, Object obj) {
        if ((i12 & 1) != 0) {
            i6 = emptyItem.getId();
        }
        if ((i12 & 2) != 0) {
            i10 = emptyItem.spanX;
        }
        if ((i12 & 4) != 0) {
            i11 = emptyItem.spanY;
        }
        return emptyItem.copy(i6, i10, i11);
    }

    public final int component1() {
        return getId();
    }

    public final int component2() {
        return this.spanX;
    }

    public final int component3() {
        return this.spanY;
    }

    public final EmptyItem copy(int i6, int i10, int i11) {
        return new EmptyItem(i6, i10, i11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof EmptyItem)) {
            return false;
        }
        EmptyItem emptyItem = (EmptyItem) obj;
        return getId() == emptyItem.getId() && this.spanX == emptyItem.spanX && this.spanY == emptyItem.spanY;
    }

    @Override // com.honeyspace.sdk.source.entity.BaseItem
    public int getId() {
        return this.f6265id;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public int hashCode() {
        return Integer.hashCode(this.spanY) + e.e(this.spanX, Integer.hashCode(getId()) * 31, 31);
    }

    public String toString() {
        int id2 = getId();
        int i6 = this.spanX;
        return a.l(android.support.v4.media.e.s("EmptyItem(id=", id2, ", spanX=", i6, ", spanY="), this.spanY, ")");
    }

    public /* synthetic */ EmptyItem(int i6, int i10, int i11, int i12, f fVar) {
        this((i12 & 1) != 0 ? -1 : i6, i10, i11);
    }
}
