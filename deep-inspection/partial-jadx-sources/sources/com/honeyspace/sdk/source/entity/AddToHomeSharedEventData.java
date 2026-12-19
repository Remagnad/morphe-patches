package com.honeyspace.sdk.source.entity;

import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class AddToHomeSharedEventData {
    private final List<BaseItem> items;
    private final String loggingId;
    private final boolean snapToPage;
    private final boolean update;

    /* JADX WARN: Multi-variable type inference failed */
    public AddToHomeSharedEventData(List<? extends BaseItem> list, boolean z2, boolean z3, String str) {
        k.m(list, FieldName.ITEMS);
        this.items = list;
        this.update = z2;
        this.snapToPage = z3;
        this.loggingId = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ AddToHomeSharedEventData copy$default(AddToHomeSharedEventData addToHomeSharedEventData, List list, boolean z2, boolean z3, String str, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            list = addToHomeSharedEventData.items;
        }
        if ((i6 & 2) != 0) {
            z2 = addToHomeSharedEventData.update;
        }
        if ((i6 & 4) != 0) {
            z3 = addToHomeSharedEventData.snapToPage;
        }
        if ((i6 & 8) != 0) {
            str = addToHomeSharedEventData.loggingId;
        }
        return addToHomeSharedEventData.copy(list, z2, z3, str);
    }

    public final List<BaseItem> component1() {
        return this.items;
    }

    public final boolean component2() {
        return this.update;
    }

    public final boolean component3() {
        return this.snapToPage;
    }

    public final String component4() {
        return this.loggingId;
    }

    public final AddToHomeSharedEventData copy(List<? extends BaseItem> list, boolean z2, boolean z3, String str) {
        k.m(list, FieldName.ITEMS);
        return new AddToHomeSharedEventData(list, z2, z3, str);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AddToHomeSharedEventData)) {
            return false;
        }
        AddToHomeSharedEventData addToHomeSharedEventData = (AddToHomeSharedEventData) obj;
        return k.d(this.items, addToHomeSharedEventData.items) && this.update == addToHomeSharedEventData.update && this.snapToPage == addToHomeSharedEventData.snapToPage && k.d(this.loggingId, addToHomeSharedEventData.loggingId);
    }

    public final List<BaseItem> getItems() {
        return this.items;
    }

    public final String getLoggingId() {
        return this.loggingId;
    }

    public final boolean getSnapToPage() {
        return this.snapToPage;
    }

    public final boolean getUpdate() {
        return this.update;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = this.items.hashCode() * 31;
        boolean z2 = this.update;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.snapToPage;
        int i10 = (i6 + (z3 ? 1 : z3)) * 31;
        String str = this.loggingId;
        return i10 + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "AddToHomeSharedEventData(items=" + this.items + ", update=" + this.update + ", snapToPage=" + this.snapToPage + ", loggingId=" + this.loggingId + ")";
    }

    public /* synthetic */ AddToHomeSharedEventData(List list, boolean z2, boolean z3, String str, int i6, f fVar) {
        this(list, (i6 & 2) != 0 ? false : z2, (i6 & 4) != 0 ? true : z3, (i6 & 8) != 0 ? null : str);
    }
}
