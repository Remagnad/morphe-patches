package ka;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class u1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f16373e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f16374h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f16375i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f16376j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(y1 y1Var, int i6, int i10, int i11) {
        super(0);
        this.f16373e = y1Var;
        this.f16374h = i6;
        this.f16375i = i10;
        this.f16376j = i11;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int iD;
        y1 y1Var = this.f16373e;
        ApplistViewModel applistViewModelH = y1Var.h();
        boolean z2 = applistViewModelH.B0;
        StringBuilder sb2 = new StringBuilder("changeGrid ");
        int i6 = this.f16374h;
        sb2.append(i6);
        sb2.append(" x ");
        int i10 = this.f16375i;
        sb2.append(i10);
        sb2.append(" ");
        sb2.append(z2);
        LogTagBuildersKt.info(applistViewModelH, sb2.toString());
        if (applistViewModelH.B0) {
            applistViewModelH.f6660j0 = i6;
            applistViewModelH.f6663k0 = i10;
            ha.q qVar = applistViewModelH.A;
            if (qVar != null) {
                qVar.f12993l.set(i6, i10);
                qVar.d();
                qVar.f12999r.applyHomeUpSetting(applistViewModelH.f6659j.getHomeUp().getIconView().getValue(), false);
            }
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = applistViewModelH.f6703y0;
            boolean z3 = true;
            if (!arrayList2.isEmpty()) {
                Iterator it = arrayList2.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                iD = ((ha.e) it.next()).d();
                while (it.hasNext()) {
                    int iD2 = ((ha.e) it.next()).d();
                    if (iD < iD2) {
                        iD = iD2;
                    }
                }
            } else {
                iD = 0;
            }
            an.b it2 = new an.c(0, iD).iterator();
            int iIntValue = 0;
            int iIntValue2 = 0;
            while (it2.f538i) {
                int iA = it2.a();
                ArrayList<ha.e> arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (((ha.e) obj).d() == iA ? z3 : false) {
                        arrayList3.add(obj);
                    }
                }
                int i11 = applistViewModelH.f6660j0 * applistViewModelH.f6663k0;
                for (ha.e eVar : arrayList3) {
                    ha.e eVarA = eVar.a();
                    eVarA.h((eVar.e() + iIntValue2) % i11);
                    eVarA.g(((eVar.e() + iIntValue2) / i11) + iIntValue);
                    arrayList.add(eVarA);
                }
                if (!(!arrayList.isEmpty())) {
                    z3 = true;
                } else if (arrayList3.size() + iIntValue2 > i6 * i10) {
                    Iterator it3 = arrayList.iterator();
                    if (!it3.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    Integer numValueOf = Integer.valueOf(((ha.e) it3.next()).d());
                    while (it3.hasNext()) {
                        Integer numValueOf2 = Integer.valueOf(((ha.e) it3.next()).d());
                        if (numValueOf.compareTo(numValueOf2) < 0) {
                            numValueOf = numValueOf2;
                        }
                    }
                    iIntValue = numValueOf.intValue();
                    ArrayList arrayList4 = new ArrayList();
                    for (Object obj2 : arrayList) {
                        if (((ha.e) obj2).d() == iIntValue) {
                            arrayList4.add(obj2);
                        }
                    }
                    Iterator it4 = arrayList4.iterator();
                    if (!it4.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    Integer numValueOf3 = Integer.valueOf(((ha.e) it4.next()).e());
                    while (it4.hasNext()) {
                        Integer numValueOf4 = Integer.valueOf(((ha.e) it4.next()).e());
                        if (numValueOf3.compareTo(numValueOf4) < 0) {
                            numValueOf3 = numValueOf4;
                        }
                    }
                    iIntValue2 = numValueOf3.intValue() + 1;
                    z3 = true;
                } else {
                    Iterator it5 = arrayList.iterator();
                    if (!it5.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    Integer numValueOf5 = Integer.valueOf(((ha.e) it5.next()).d());
                    while (it5.hasNext()) {
                        Integer numValueOf6 = Integer.valueOf(((ha.e) it5.next()).d());
                        if (numValueOf5.compareTo(numValueOf6) < 0) {
                            numValueOf5 = numValueOf6;
                        }
                    }
                    iIntValue = numValueOf5.intValue() + 1;
                    z3 = true;
                    iIntValue2 = 0;
                }
            }
            ObservableArrayList observableArrayList = applistViewModelH.C;
            observableArrayList.clear();
            LogTagBuildersKt.info(applistViewModelH, "changeGrid, clear items");
            observableArrayList.addAll(arrayList);
            if (applistViewModelH.B()) {
                applistViewModelH.D0(true);
            }
            applistViewModelH.C0 = false;
            ma.j jVar = applistViewModelH.D0;
            if (jVar != null) {
                jVar.mo181invoke();
            }
            applistViewModelH.D0 = null;
            LogTagBuildersKt.info(applistViewModelH, "changeGrid done");
        }
        ga.c cVar = y1Var.f16424v;
        if (cVar != null) {
            cVar.f12092h.snapToPage(this.f16376j, 0);
            return mm.n.f17980a;
        }
        gi.k.Z("applistContainerBinding");
        throw null;
    }
}
