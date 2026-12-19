package e0;

import android.util.SparseIntArray;
import c9.w0;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import gi.k;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import jf.q;
import o9.p;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9163e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9164h;

    public /* synthetic */ g(int i6, Object obj) {
        this.f9163e = i6;
        this.f9164h = obj;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f9163e;
        Object obj3 = this.f9164h;
        switch (i6) {
            case 0:
                return ((i) obj).f9170h - ((i) obj2).f9170h;
            case 1:
                return ((int[]) obj)[0] - ((int[]) obj2)[0];
            case 2:
            default:
                WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) obj3;
                return k.q(Integer.valueOf(workspaceViewModel.Z(((Number) obj).intValue())), Integer.valueOf(workspaceViewModel.Z(((Number) obj2).intValue())));
            case 3:
                MaterialButton materialButton = (MaterialButton) obj;
                MaterialButton materialButton2 = (MaterialButton) obj2;
                int iCompareTo = Boolean.valueOf(materialButton.isChecked()).compareTo(Boolean.valueOf(materialButton2.isChecked()));
                if (iCompareTo != 0) {
                    return iCompareTo;
                }
                int iCompareTo2 = Boolean.valueOf(materialButton.isPressed()).compareTo(Boolean.valueOf(materialButton2.isPressed()));
                if (iCompareTo2 != 0) {
                    return iCompareTo2;
                }
                MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) obj3;
                return Integer.valueOf(materialButtonToggleGroup.indexOfChild(materialButton)).compareTo(Integer.valueOf(materialButtonToggleGroup.indexOfChild(materialButton2)));
            case 4:
                Map map = (Map) obj3;
                return k.q((Integer) map.get((ComponentKey) obj2), (Integer) map.get((ComponentKey) obj));
            case 5:
                c9.c cVar = (c9.c) obj;
                c9.c cVar2 = (c9.c) obj2;
                k.m(cVar, "o1");
                k.m(cVar2, "o2");
                int i10 = cVar.f4183n;
                int i11 = cVar2.f4183n;
                if (i10 == i11) {
                    return cVar.f4204a.length() == cVar2.f4204a.length() ? cVar.f4204a.compareTo(cVar2.f4204a) : cVar.f4204a.length() - cVar2.f4204a.length();
                }
                return i10 - i11;
            case 6:
                p pVar = (p) obj3;
                return k.q(Integer.valueOf(pVar.f18715d.a(((w0) obj).f4268a)), Integer.valueOf(pVar.f18715d.a(((w0) obj2).f4268a)));
            case 7:
                List list = (List) obj3;
                int iIndexOf = list.indexOf((String) obj);
                if (iIndexOf < 0) {
                    iIndexOf = Integer.MAX_VALUE;
                }
                Integer numValueOf = Integer.valueOf(iIndexOf);
                int iIndexOf2 = list.indexOf((String) obj2);
                return k.q(numValueOf, Integer.valueOf(iIndexOf2 >= 0 ? iIndexOf2 : Integer.MAX_VALUE));
            case 8:
                ContentsViewModel contentsViewModel = (ContentsViewModel) obj3;
                return k.q(Integer.valueOf(contentsViewModel.f6324i.a(((t9.a) obj).f22877a)), Integer.valueOf(contentsViewModel.f6324i.a(((t9.a) obj2).f22877a)));
            case 9:
                pf.a aVar = (pf.a) obj3;
                return k.q(Integer.valueOf(((q) aVar.f19990e).t(((Number) obj).intValue(), false)), Integer.valueOf(((q) aVar.f19990e).t(((Number) obj2).intValue(), false)));
            case 10:
                SparseIntArray sparseIntArray = (SparseIntArray) obj3;
                return k.q(Integer.valueOf(sparseIntArray.keyAt(sparseIntArray.indexOfValue(((Number) obj2).intValue()))), Integer.valueOf(sparseIntArray.keyAt(sparseIntArray.indexOfValue(((Number) obj).intValue()))));
        }
    }
}
