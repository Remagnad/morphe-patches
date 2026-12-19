package qk;

import android.view.KeyEvent;
import android.view.View;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n f21009a;

    public j(n nVar) {
        this.f21009a = nVar;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0087  */
    /* JADX WARN: Code duplicated, block: B:39:0x008b  */
    /* JADX WARN: Code duplicated, block: B:44:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ab A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:49:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:50:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:54:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:64:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:66:0x00ee A[RETURN] */
    /* JADX WARN: Switch 'out' block B:51:0x00c7 for B:37:0x0087 already processed. Defaulting to fallback option. */
    public final boolean a(t2 t2Var, int i6, KeyEvent keyEvent) {
        ok.c cVar;
        ok.c cVar2;
        t2 t2VarFindViewHolderForAdapterPosition;
        View view;
        int i10;
        List list;
        gi.k.m(keyEvent, "event");
        if (keyEvent.getAction() != 0) {
            return false;
        }
        n nVar = this.f21009a;
        ok.c cVar3 = nVar.f21018i;
        if (cVar3 == null) {
            gi.k.Z("binding");
            throw null;
        }
        int childAdapterPosition = cVar3.f19486i.getChildAdapterPosition(t2Var.itemView);
        ok.c cVar4 = nVar.f21018i;
        if (cVar4 == null) {
            gi.k.Z("binding");
            throw null;
        }
        k1 adapter = cVar4.f19486i.getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter");
        b bVar = (b) adapter;
        int size = -1;
        switch (i6) {
            case 19:
                i10 = childAdapterPosition - bVar.f20977z;
                break;
            case 20:
                i10 = bVar.f20977z + childAdapterPosition;
                break;
            case 21:
                i10 = childAdapterPosition - 1;
                break;
            case 22:
                i10 = childAdapterPosition + 1;
                break;
            default:
                if (size > 0) {
                    return false;
                }
                cVar = nVar.f21018i;
                if (cVar != null) {
                    gi.k.Z("binding");
                    throw null;
                }
                cVar.f19486i.scrollToPosition(size);
                cVar2 = nVar.f21018i;
                if (cVar2 != null) {
                    gi.k.Z("binding");
                    throw null;
                }
                t2VarFindViewHolderForAdapterPosition = cVar2.f19486i.findViewHolderForAdapterPosition(size);
                if (t2VarFindViewHolderForAdapterPosition != null && (view = t2VarFindViewHolderForAdapterPosition.itemView) != null) {
                    view.requestFocus();
                }
                return true;
        }
        if (i10 >= 0 && i10 < bVar.getItemCount()) {
            int itemViewType = bVar.getItemViewType(childAdapterPosition);
            int itemViewType2 = bVar.getItemViewType(i10);
            int iF = bVar.f(itemViewType2);
            int i11 = i10 - iF;
            if (itemViewType2 == 1 || itemViewType2 == 2) {
                list = bVar.f20968p;
            } else if (itemViewType2 != 4) {
                list = itemViewType2 != 7 ? bVar.f20972t : bVar.f20974v;
            } else {
                list = bVar.f20970r;
            }
            if (itemViewType != itemViewType2) {
                switch (i6) {
                    case 19:
                    case 21:
                        if (itemViewType != 4) {
                            size = bVar.f20968p.size();
                        } else if (itemViewType == 6) {
                            size = bVar.f20970r.size() + bVar.e(bVar.f20968p) + 1;
                        }
                        break;
                    case 20:
                    case 22:
                        if (itemViewType == 1 || itemViewType == 2) {
                            size = bVar.e(bVar.f20968p) + 2;
                        } else if (itemViewType == 4) {
                            size = bVar.e(bVar.f20970r) + bVar.e(bVar.f20968p) + 3;
                        }
                        break;
                }
            } else if (i11 < list.size()) {
                size = i10;
            } else if (i6 != 20) {
                switch (i6) {
                    case 19:
                    case 21:
                        if (itemViewType != 4) {
                            size = bVar.f20968p.size();
                        } else if (itemViewType == 6) {
                            size = bVar.f20970r.size() + bVar.e(bVar.f20968p) + 1;
                        }
                        break;
                    case 20:
                    case 22:
                        if (itemViewType == 1) {
                            size = bVar.e(bVar.f20968p) + 2;
                        } else {
                            size = bVar.e(bVar.f20968p) + 2;
                        }
                        break;
                }
            } else {
                size = (-1) + list.size() + iF;
            }
        }
        if (size > 0) {
            return false;
        }
        cVar = nVar.f21018i;
        if (cVar != null) {
            gi.k.Z("binding");
            throw null;
        }
        cVar.f19486i.scrollToPosition(size);
        cVar2 = nVar.f21018i;
        if (cVar2 != null) {
            gi.k.Z("binding");
            throw null;
        }
        t2VarFindViewHolderForAdapterPosition = cVar2.f19486i.findViewHolderForAdapterPosition(size);
        if (t2VarFindViewHolderForAdapterPosition != null) {
            view.requestFocus();
        }
        return true;
    }
}
