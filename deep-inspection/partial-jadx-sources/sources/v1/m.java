package v1;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.t2;
import java.util.Iterator;
import java.util.LinkedList;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f24213e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public DisposableHandle f24214h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(View view) {
        super(view);
        gi.k.m(view, "view");
        View view2 = this.itemView;
        gi.k.l(view2, "itemView");
        this.f24213e = view2;
    }

    public void q(t1.c cVar) {
        gi.k.m(cVar, "adapter");
    }

    public void r(p2.h hVar) {
        gi.k.m(hVar, "data");
        if (hVar instanceof p2.c) {
            this.f24214h = ((p2.c) hVar).f19586f.bind(new androidx.compose.ui.platform.e(5, this));
        }
    }

    public void s() {
        if (this.itemView.hasOnClickListeners()) {
            this.itemView.setOnClickListener(null);
        }
        DisposableHandle disposableHandle = this.f24214h;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }

    public void t(boolean z2) {
        View view;
        View view2 = this.itemView;
        gi.k.l(view2, "itemView");
        LinkedList linkedList = new LinkedList();
        linkedList.add(view2);
        while ((!linkedList.isEmpty()) && (view = (View) linkedList.poll()) != null) {
            view.setEnabled(z2);
            if (view instanceof ViewGroup) {
                Iterator it = k9.a.B((ViewGroup) view).iterator();
                while (it.hasNext()) {
                    linkedList.add((View) it.next());
                }
            }
        }
    }
}
