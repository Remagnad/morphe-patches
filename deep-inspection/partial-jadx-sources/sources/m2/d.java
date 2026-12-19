package m2;

import androidx.picker.loader.select.CategorySelectableItem;
import androidx.picker.loader.select.SelectableItem;
import java.util.Iterator;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17402e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CategorySelectableItem f17403h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(CategorySelectableItem categorySelectableItem, int i6) {
        super(1);
        this.f17402e = i6;
        this.f17403h = categorySelectableItem;
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        n nVar = n.f17980a;
        switch (this.f17402e) {
            case 0:
                invoke(((Boolean) obj).booleanValue());
                break;
            default:
                invoke(((Boolean) obj).booleanValue());
                break;
        }
        return nVar;
    }

    public final void invoke(boolean z2) {
        int i6 = this.f17402e;
        CategorySelectableItem categorySelectableItem = this.f17403h;
        switch (i6) {
            case 0:
                Iterator it = categorySelectableItem.selectableItemList.iterator();
                while (it.hasNext()) {
                    ((SelectableItem) it.next()).setValueSilence(Boolean.valueOf(z2));
                }
                break;
            default:
                categorySelectableItem.updateAllAppsStatus();
                break;
        }
    }
}
