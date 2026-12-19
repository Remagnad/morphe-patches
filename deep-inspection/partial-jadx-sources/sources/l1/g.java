package l1;

import android.text.Editable;
import android.text.method.KeyListener;
import android.text.method.MetaKeyKeyListener;
import android.view.KeyEvent;
import android.view.View;
import androidx.emoji2.text.q;

/* JADX INFO: loaded from: classes.dex */
public final class g implements KeyListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final KeyListener f16656a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w6.e f16657b;

    public g(KeyListener keyListener) {
        w6.e eVar = new w6.e(25);
        this.f16656a = keyListener;
        this.f16657b = eVar;
    }

    @Override // android.text.method.KeyListener
    public final void clearMetaKeyState(View view, Editable editable, int i6) {
        this.f16656a.clearMetaKeyState(view, editable, i6);
    }

    @Override // android.text.method.KeyListener
    public final int getInputType() {
        return this.f16656a.getInputType();
    }

    @Override // android.text.method.KeyListener
    public final boolean onKeyDown(View view, Editable editable, int i6, KeyEvent keyEvent) {
        boolean zA;
        boolean z2;
        this.f16657b.getClass();
        Object obj = androidx.emoji2.text.j.f1968i;
        if (i6 != 67) {
            zA = i6 != 112 ? false : q.a(editable, keyEvent, true);
        } else {
            zA = q.a(editable, keyEvent, false);
        }
        if (zA) {
            MetaKeyKeyListener.adjustMetaAfterKeypress(editable);
            z2 = true;
        } else {
            z2 = false;
        }
        return z2 || this.f16656a.onKeyDown(view, editable, i6, keyEvent);
    }

    @Override // android.text.method.KeyListener
    public final boolean onKeyOther(View view, Editable editable, KeyEvent keyEvent) {
        return this.f16656a.onKeyOther(view, editable, keyEvent);
    }

    @Override // android.text.method.KeyListener
    public final boolean onKeyUp(View view, Editable editable, int i6, KeyEvent keyEvent) {
        return this.f16656a.onKeyUp(view, editable, i6, keyEvent);
    }
}
