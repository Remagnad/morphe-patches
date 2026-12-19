package androidx.picker.widget;

import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class j implements b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerSelectLayout f2618e;

    public j(SeslAppPickerSelectLayout seslAppPickerSelectLayout) {
        this.f2618e = seslAppPickerSelectLayout;
    }

    @Override // androidx.picker.widget.b
    public final void a(n2.c cVar, boolean z2) {
        n2.d dVarA;
        int i6 = 1;
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f2618e;
        if (z2) {
            m mVar = seslAppPickerSelectLayout.f2333l;
            if (!(mVar.f2667h.containsKey(cVar) || mVar.f2666e.containsKey(cVar))) {
                n2.b bVarE = seslAppPickerSelectLayout.f2328e.e(cVar);
                ArrayList arrayListH = SeslAppPickerSelectLayout.h(seslAppPickerSelectLayout.f2328e.getAppDataList());
                if (bVarE instanceof n2.d) {
                    o2.a aVarG = SeslAppPickerSelectLayout.g(arrayListH, cVar);
                    if (aVarG == null || !aVarG.g()) {
                        n2.d dVarE = SeslAppPickerSelectLayout.e((n2.d) bVarE);
                        seslAppPickerSelectLayout.a(dVarE);
                        seslAppPickerSelectLayout.b(Arrays.asList(dVarE));
                    } else {
                        seslAppPickerSelectLayout.c(aVarG);
                    }
                } else if (bVarE instanceof o2.a) {
                    seslAppPickerSelectLayout.c((o2.a) bVarE);
                }
            }
        } else {
            m mVar2 = seslAppPickerSelectLayout.f2333l;
            n2.d dVarA2 = mVar2.a(cVar);
            ArrayList arrayListH2 = SeslAppPickerSelectLayout.h(seslAppPickerSelectLayout.f2328e.getAppDataList());
            if (dVarA2 == null) {
                o2.a aVarG2 = SeslAppPickerSelectLayout.g(arrayListH2, cVar);
                if (aVarG2 != null && (dVarA = mVar2.a(aVarG2.f18536a)) != null) {
                    seslAppPickerSelectLayout.j(dVarA);
                    ArrayList arrayList = new ArrayList();
                    for (n2.d dVar : aVarG2.f18539d) {
                        if (dVar.g()) {
                            n2.d dVarE2 = SeslAppPickerSelectLayout.e(dVar);
                            seslAppPickerSelectLayout.a(dVarE2);
                            arrayList.add(dVarE2);
                        }
                    }
                    seslAppPickerSelectLayout.b(arrayList);
                }
            } else {
                seslAppPickerSelectLayout.j(dVarA2);
            }
        }
        seslAppPickerSelectLayout.post(new i(this, i6));
        b bVar = seslAppPickerSelectLayout.f2332k;
        if (bVar != null) {
            bVar.a(cVar, z2);
        }
    }

    @Override // androidx.picker.widget.b
    public final void b(boolean z2) {
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f2618e;
        seslAppPickerSelectLayout.d();
        if (z2) {
            seslAppPickerSelectLayout.n(seslAppPickerSelectLayout.f2328e.getAppDataList());
        }
        if (seslAppPickerSelectLayout.f2331j) {
            seslAppPickerSelectLayout.f2330i.k(seslAppPickerSelectLayout.f2333l.b());
            seslAppPickerSelectLayout.post(new i(this, 0));
        }
        b bVar = seslAppPickerSelectLayout.f2332k;
        if (bVar != null) {
            bVar.b(z2);
        }
    }
}
