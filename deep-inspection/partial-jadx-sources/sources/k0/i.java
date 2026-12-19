package k0;

import android.content.pm.ShortcutInfo;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.e0;
import androidx.recyclerview.widget.s;
import cb.n;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import ha.l;
import java.util.Comparator;
import java.util.WeakHashMap;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16018e;

    public /* synthetic */ i(int i6) {
        this.f16018e = i6;
    }

    public final int a(View view, View view2) {
        switch (this.f16018e) {
            case 0:
                WeakHashMap weakHashMap = y0.f25901a;
                float fM = q0.m(view);
                float fM2 = q0.m(view2);
                if (fM > fM2) {
                    return -1;
                }
                return fM < fM2 ? 1 : 0;
            default:
                u3.d dVar = (u3.d) view.getLayoutParams();
                u3.d dVar2 = (u3.d) view2.getLayoutParams();
                boolean z2 = dVar.f23498a;
                if (z2 != dVar2.f23498a) {
                    return z2 ? 1 : -1;
                }
                return dVar.f23502e - dVar2.f23502e;
        }
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f16018e) {
            case 0:
                return a((View) obj, (View) obj2);
            case 1:
                return ((s) obj).f3431a - ((s) obj2).f3431a;
            case 2:
                e0 e0Var = (e0) obj;
                e0 e0Var2 = (e0) obj2;
                RecyclerView recyclerView = e0Var.f3191d;
                if ((recyclerView == null) == (e0Var2.f3191d == null)) {
                    boolean z2 = e0Var.f3188a;
                    if (z2 == e0Var2.f3188a) {
                        int i6 = e0Var2.f3189b - e0Var.f3189b;
                        if (i6 == 0 && (i6 = e0Var.f3190c - e0Var2.f3190c) == 0) {
                            return 0;
                        }
                        return i6;
                    }
                    if (z2) {
                        return -1;
                    }
                } else if (recyclerView != null) {
                    return -1;
                }
                return 1;
            case 3:
                return ((u3.c) obj).f23494b - ((u3.c) obj2).f23494b;
            case 4:
                return a((View) obj, (View) obj2);
            case 5:
                return ((Comparable) obj).compareTo((Comparable) obj2);
            case 6:
                return k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 7:
                return k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 8:
                return k.q(Integer.valueOf(((ItemGroupData) obj).getRank()), Integer.valueOf(((ItemGroupData) obj2).getRank()));
            case 9:
                ShortcutInfo shortcutInfo = (ShortcutInfo) obj;
                ShortcutInfo shortcutInfo2 = (ShortcutInfo) obj2;
                k.m(shortcutInfo, "p0");
                k.m(shortcutInfo2, "p1");
                if (shortcutInfo.isDeclaredInManifest() && !shortcutInfo2.isDeclaredInManifest()) {
                    return -1;
                }
                if (shortcutInfo.isDeclaredInManifest() || !shortcutInfo2.isDeclaredInManifest()) {
                    return k.q(Integer.valueOf(shortcutInfo.getRank()), Integer.valueOf(shortcutInfo2.getRank()));
                }
                return 1;
            case 10:
                Object obj3 = ((mm.f) obj2).f17967h;
                k.k(obj3, "null cannot be cast to non-null type kotlin.Long");
                Object obj4 = ((mm.f) obj).f17967h;
                k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                return k.q((Long) obj3, (Long) obj4);
            case 11:
                return k.q(Long.valueOf(((ComponentKey) obj2).getFirstInstallTime()), Long.valueOf(((ComponentKey) obj).getFirstInstallTime()));
            case 12:
                return k.q(Long.valueOf(((c9.b) obj2).f4179p), Long.valueOf(((c9.b) obj).f4179p));
            case 13:
                return k.q(Long.valueOf(((c9.b) obj2).f4180q), Long.valueOf(((c9.b) obj).f4180q));
            case 14:
                return k.q(Integer.valueOf(((ItemGroupData) obj).getRank()), Integer.valueOf(((ItemGroupData) obj2).getRank()));
            case 15:
                return k.q(Integer.valueOf(((ItemGroupData) obj2).getRank()), Integer.valueOf(((ItemGroupData) obj).getRank()));
            case 16:
                return k.q(Integer.valueOf(((ItemGroupData) obj).getRank()), Integer.valueOf(((ItemGroupData) obj2).getRank()));
            case 17:
                return k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 18:
                return k.q(Integer.valueOf(((ha.e) obj).e()), Integer.valueOf(((ha.e) obj2).e()));
            case 19:
                return k.q(Integer.valueOf(((ha.e) obj).e()), Integer.valueOf(((ha.e) obj2).e()));
            case 20:
                return k.q(Integer.valueOf(((l) obj).f12952c), Integer.valueOf(((l) obj2).f12952c));
            case 21:
                return k.q(Integer.valueOf(((ha.e) obj).e()), Integer.valueOf(((ha.e) obj2).e()));
            case 22:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            case 23:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            case 24:
                return k.q(Integer.valueOf(((hb.c) obj).f13025b), Integer.valueOf(((hb.c) obj2).f13025b));
            case 25:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            case 26:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            case 27:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            case 28:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
            default:
                return k.q(Integer.valueOf(((n) obj).e()), Integer.valueOf(((n) obj2).e()));
        }
    }
}
