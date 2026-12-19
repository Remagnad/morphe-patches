package k;

import android.content.DialogInterface;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public final class m implements DialogInterface.OnKeyListener, DialogInterface.OnClickListener, DialogInterface.OnDismissListener, y {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f15943e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public f.p f15944h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public h f15945i;

    public m(l lVar) {
        this.f15943e = lVar;
    }

    @Override // k.y
    public final void b(l lVar, boolean z2) {
        f.p pVar;
        if ((z2 || lVar == this.f15943e) && (pVar = this.f15944h) != null) {
            pVar.dismiss();
        }
    }

    @Override // k.y
    public final boolean g(l lVar) {
        return false;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        h hVar = this.f15945i;
        if (hVar.f15910l == null) {
            hVar.f15910l = new g(hVar);
        }
        this.f15943e.q(hVar.f15910l.getItem(i6), null, 0);
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        this.f15945i.b(this.f15943e, true);
    }

    @Override // android.content.DialogInterface.OnKeyListener
    public final boolean onKey(DialogInterface dialogInterface, int i6, KeyEvent keyEvent) {
        Window window;
        View decorView;
        KeyEvent.DispatcherState keyDispatcherState;
        View decorView2;
        KeyEvent.DispatcherState keyDispatcherState2;
        l lVar = this.f15943e;
        if (i6 == 82 || i6 == 4) {
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                Window window2 = this.f15944h.getWindow();
                if (window2 != null && (decorView2 = window2.getDecorView()) != null && (keyDispatcherState2 = decorView2.getKeyDispatcherState()) != null) {
                    keyDispatcherState2.startTracking(keyEvent, this);
                    return true;
                }
            } else if (keyEvent.getAction() == 1 && !keyEvent.isCanceled() && (window = this.f15944h.getWindow()) != null && (decorView = window.getDecorView()) != null && (keyDispatcherState = decorView.getKeyDispatcherState()) != null && keyDispatcherState.isTracking(keyEvent)) {
                lVar.c(true);
                dialogInterface.dismiss();
                return true;
            }
        }
        return lVar.performShortcut(i6, keyEvent, 0);
    }
}
