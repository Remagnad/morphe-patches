package androidx.appcompat.widget;

import android.app.PendingIntent;
import android.util.Log;
import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public final class d implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1010e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f1011h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f1012i;

    public /* synthetic */ d(el.d dVar, int i6) {
        this(dVar);
    }

    public final void a() {
        this.f1011h = null;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f1010e;
        Object obj = this.f1012i;
        switch (i6) {
            case 0:
                ((j.c) this.f1011h).a();
                break;
            case 1:
                s4 s4Var = (s4) obj;
                Window.Callback callback = s4Var.f1301k;
                if (callback != null && s4Var.f1302l) {
                    callback.onMenuItemSelected(0, (k.a) this.f1011h);
                    break;
                }
                break;
            default:
                if (((PendingIntent) this.f1011h) == null) {
                    Log.i("Edge.PanelDescriptionView", "onClick : PendingIntent is null");
                } else {
                    StringBuilder sb2 = new StringBuilder("onClick : ");
                    el.d dVar = (el.d) obj;
                    sb2.append(dVar.f9896q.getLabel());
                    sb2.append(" launchOnclick ");
                    sb2.append((PendingIntent) this.f1011h);
                    Log.i("Edge.PanelDescriptionView", sb2.toString());
                    hi.a.u0((PendingIntent) this.f1011h, dVar.getContext());
                }
                break;
        }
    }

    public d(s4 s4Var) {
        this.f1012i = s4Var;
        this.f1011h = new k.a(s4Var.f1291a.getContext(), s4Var.f1298h);
    }

    public d(ActionBarContextView actionBarContextView, j.c cVar) {
        this.f1012i = actionBarContextView;
        this.f1011h = cVar;
    }

    public d(el.d dVar) {
        this.f1012i = dVar;
    }
}
