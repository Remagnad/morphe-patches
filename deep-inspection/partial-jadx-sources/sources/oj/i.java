package oj;

import android.os.Handler;
import androidx.appcompat.widget.v2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import ie.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements v2, oe.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19449e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f19450h;

    public /* synthetic */ i(LogTag logTag, int i6) {
        this.f19449e = i6;
        this.f19450h = logTag;
    }

    @Override // oe.c
    public boolean h() {
        switch (this.f19449e) {
            case 0:
                return true;
            default:
                se.j jVar = (se.j) this.f19450h;
                ie.f recentsView = jVar.f22502x.getRecentsView();
                return recentsView != null && recentsView.n(jVar.f22502x);
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002d  */
    /* JADX WARN: Code duplicated, block: B:21:0x003b  */
    /* JADX WARN: Code duplicated, block: B:24:0x0049  */
    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextChange(String str) {
        long j10;
        boolean z2;
        int i6 = this.f19449e;
        LogTag logTag = this.f19450h;
        switch (i6) {
            case 0:
                gi.k.m(str, "searchText");
                k kVar = (k) logTag;
                CharSequence charSequence = (CharSequence) kVar.f19453h.f7800t.getValue();
                if (charSequence == null) {
                    z2 = false;
                } else if (charSequence.length() == 0) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (!z2) {
                    j10 = System.currentTimeMillis() - kVar.f19464s <= 100 ? 100L : 50L;
                    kVar.f19464s = System.currentTimeMillis();
                    Handler handler = kVar.f19456k;
                    handler.removeCallbacksAndMessages(null);
                    handler.postDelayed(new c0(3, kVar, str), j10);
                } else if (!(str.length() == 0)) {
                    if (System.currentTimeMillis() - kVar.f19464s <= 100) {
                    }
                    kVar.f19464s = System.currentTimeMillis();
                    Handler handler2 = kVar.f19456k;
                    handler2.removeCallbacksAndMessages(null);
                    handler2.postDelayed(new c0(3, kVar, str), j10);
                }
                break;
            default:
                gi.k.m(str, "searchText");
                qk.c cVar = (qk.c) logTag;
                j10 = System.currentTimeMillis() - cVar.f20990r <= 200 ? 200L : 50L;
                cVar.f20990r = System.currentTimeMillis();
                Handler handler3 = cVar.f20989q;
                handler3.removeCallbacksAndMessages(null);
                handler3.postDelayed(new c0(6, cVar, str), j10);
                break;
        }
        return false;
    }

    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextSubmit(String str) {
        switch (this.f19449e) {
            case 0:
                gi.k.m(str, "newQuery");
                return false;
            default:
                gi.k.m(str, "newQuery");
                qk.c cVar = (qk.c) this.f19450h;
                FromRecentSearchView fromRecentSearchView = cVar.f20986n;
                if (fromRecentSearchView == null) {
                    return true;
                }
                InputMethodManagerHelper.INSTANCE.hideKeyboard(cVar.f20979e, fromRecentSearchView);
                return true;
        }
    }
}
