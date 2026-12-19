package f3;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;

/* JADX INFO: loaded from: classes.dex */
public final class c extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10168e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f10169h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(int i6, int i10) {
        super(1);
        this.f10168e = i10;
        this.f10169h = i6;
    }

    public final Comparable a(ItemGroupData itemGroupData) {
        int i6 = this.f10168e;
        int i10 = this.f10169h;
        switch (i6) {
            case 3:
                gi.k.m(itemGroupData, "it");
                return Boolean.valueOf(itemGroupData.getRank() != i10);
            default:
                gi.k.m(itemGroupData, "it");
                return Boolean.valueOf(itemGroupData.getRank() != i10 + 1);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f10168e;
        int i10 = this.f10169h;
        switch (i6) {
            case 1:
                return Boolean.valueOf(((ItemData) obj).getId() == i10);
            case 2:
                return Boolean.valueOf(((MultiDisplayPosition) obj).getItemId() == i10);
            case 3:
                return a((ItemGroupData) obj);
            case 4:
                return a((ItemGroupData) obj);
            case 5:
                lf.i0 i0Var = (lf.i0) obj;
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                return Boolean.valueOf(i0Var.getId() == i10);
            default:
                ((Number) obj).intValue();
                throw new IndexOutOfBoundsException("Collection doesn't contain element at index " + i10 + '.');
        }
    }
}
