package sj;

import android.content.ActivityNotFoundException;
import android.view.View;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b f22564e;

    public a(b bVar) {
        this.f22564e = bVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        b bVar = this.f22564e;
        try {
            int iIntValue = ((Integer) view.getTag()).intValue();
            bVar.f22565e.startActivity(((tk.d) bVar.f22566h.get(iIntValue)).f23280f);
            gi.k.P(bVar.f22565e, SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_AVAILABLE, iIntValue);
        } catch (ActivityNotFoundException e3) {
            e3.printStackTrace();
        }
    }
}
