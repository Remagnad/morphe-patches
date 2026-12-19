package qk;

import android.widget.EditText;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import ie.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21010e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f21011h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(n nVar, int i6) {
        super(1);
        this.f21010e = i6;
        this.f21011h = nVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f21010e;
        n nVar2 = this.f21011h;
        switch (i6) {
            case 0:
                Integer num = (Integer) obj;
                ok.c cVar = nVar2.f21018i;
                if (cVar == null) {
                    gi.k.Z("binding");
                    throw null;
                }
                RecyclerView recyclerView = cVar.f19486i;
                recyclerView.post(new c0(7, recyclerView, num));
                return nVar;
            default:
                Boolean bool = (Boolean) obj;
                gi.k.l(bool, "searchMode");
                if (bool.booleanValue()) {
                    c cVar2 = nVar2.f21019j;
                    if (cVar2 == null) {
                        gi.k.Z("fromRecentHeader");
                        throw null;
                    }
                    FromRecentSearchView fromRecentSearchView = cVar2.f20986n;
                    if (fromRecentSearchView != null) {
                        fromRecentSearchView.setIconified(false);
                        fromRecentSearchView.setFocusable(1);
                        if (fromRecentSearchView.getResources().getConfiguration().hardKeyboardHidden == 1) {
                            fromRecentSearchView.requestFocusFromTouch();
                        }
                    }
                    EditText editText = cVar2.f20987o;
                    if (editText != null) {
                        editText.setText("");
                    }
                    ok.c cVar3 = nVar2.f21018i;
                    if (cVar3 == null) {
                        gi.k.Z("binding");
                        throw null;
                    }
                    k1 adapter = cVar3.f19486i.getAdapter();
                    gi.k.k(adapter, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter");
                    b bVar = (b) adapter;
                    bVar.f20976y = true;
                    bVar.notifyDataSetChanged();
                } else {
                    ok.c cVar4 = nVar2.f21018i;
                    if (cVar4 == null) {
                        gi.k.Z("binding");
                        throw null;
                    }
                    k1 adapter2 = cVar4.f19486i.getAdapter();
                    gi.k.k(adapter2, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter");
                    b bVar2 = (b) adapter2;
                    bVar2.f20976y = false;
                    bVar2.notifyDataSetChanged();
                    c cVar5 = nVar2.f21019j;
                    if (cVar5 == null) {
                        gi.k.Z("fromRecentHeader");
                        throw null;
                    }
                    FromRecentSearchView fromRecentSearchView2 = cVar5.f20986n;
                    if (fromRecentSearchView2 != null) {
                        InputMethodManagerHelper.INSTANCE.hideKeyboard(nVar2.getContext(), fromRecentSearchView2);
                    }
                }
                ok.c cVar6 = nVar2.f21018i;
                if (cVar6 != null) {
                    cVar6.f19486i.scrollToPosition(0);
                    return nVar;
                }
                gi.k.Z("binding");
                throw null;
        }
    }
}
