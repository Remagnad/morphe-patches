package r6;

import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.chip.ChipGroup;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f21237a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashSet f21238b = new HashSet();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j4.c f21239c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21240d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21241e;

    public final boolean a(i iVar) {
        int id2 = iVar.getId();
        HashSet hashSet = this.f21238b;
        if (hashSet.contains(Integer.valueOf(id2))) {
            return false;
        }
        i iVar2 = (i) this.f21237a.get(Integer.valueOf(c()));
        if (iVar2 != null) {
            e(iVar2, false);
        }
        boolean zAdd = hashSet.add(Integer.valueOf(id2));
        if (!iVar.isChecked()) {
            iVar.setChecked(true);
        }
        return zAdd;
    }

    public final ArrayList b(ViewGroup viewGroup) {
        HashSet hashSet = new HashSet(this.f21238b);
        ArrayList arrayList = new ArrayList();
        for (int i6 = 0; i6 < viewGroup.getChildCount(); i6++) {
            View childAt = viewGroup.getChildAt(i6);
            if ((childAt instanceof i) && hashSet.contains(Integer.valueOf(childAt.getId()))) {
                arrayList.add(Integer.valueOf(childAt.getId()));
            }
        }
        return arrayList;
    }

    public final int c() {
        if (this.f21240d) {
            HashSet hashSet = this.f21238b;
            if (!hashSet.isEmpty()) {
                return ((Integer) hashSet.iterator().next()).intValue();
            }
        }
        return -1;
    }

    public final void d() {
        j4.c cVar = this.f21239c;
        if (cVar != null) {
            new HashSet(this.f21238b);
            ChipGroup chipGroup = (ChipGroup) cVar.f14778h;
            m6.h hVar = chipGroup.f5099m;
            if (hVar != null) {
                chipGroup.f5100n.b(chipGroup);
                android.support.v4.media.n nVar = (android.support.v4.media.n) hVar;
                if (((ChipGroup) nVar.f588i).f5100n.f21240d) {
                    android.support.v4.media.e.w(nVar.f587h);
                    ((ChipGroup) nVar.f588i).getCheckedChipId();
                    throw null;
                }
            }
        }
    }

    public final boolean e(i iVar, boolean z2) {
        int id2 = iVar.getId();
        HashSet hashSet = this.f21238b;
        if (!hashSet.contains(Integer.valueOf(id2))) {
            return false;
        }
        if (z2 && hashSet.size() == 1 && hashSet.contains(Integer.valueOf(id2))) {
            iVar.setChecked(true);
            return false;
        }
        boolean zRemove = hashSet.remove(Integer.valueOf(id2));
        if (iVar.isChecked()) {
            iVar.setChecked(false);
        }
        return zRemove;
    }
}
