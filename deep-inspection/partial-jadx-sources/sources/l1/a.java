package l1;

import android.text.method.KeyListener;
import android.text.method.NumberKeyListener;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.EditText;
import androidx.appcompat.widget.f4;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public final class a extends w6.e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final EditText f16641i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f16642j;

    public a(EditText editText) {
        super(23);
        this.f16641i = editText;
        j jVar = new j(editText);
        this.f16642j = jVar;
        editText.addTextChangedListener(jVar);
        if (c.f16648b == null) {
            synchronized (c.f16647a) {
                if (c.f16648b == null) {
                    c.f16648b = new c();
                }
            }
        }
        editText.setEditableFactory(c.f16648b);
    }

    @Override // w6.e
    public final KeyListener d(KeyListener keyListener) {
        if (keyListener instanceof g) {
            return keyListener;
        }
        if (keyListener == null) {
            return null;
        }
        return keyListener instanceof NumberKeyListener ? keyListener : new g(keyListener);
    }

    @Override // w6.e
    public final InputConnection i(InputConnection inputConnection, EditorInfo editorInfo) {
        return inputConnection instanceof d ? inputConnection : new d(this.f16641i, inputConnection, editorInfo);
    }

    @Override // w6.e
    public final void n(boolean z2) {
        j jVar = this.f16642j;
        if (jVar.f16665j != z2) {
            if (jVar.f16664i != null) {
                androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
                f4 f4Var = jVar.f16664i;
                jVarA.getClass();
                k9.a.l(f4Var, "initCallback cannot be null");
                ReentrantReadWriteLock reentrantReadWriteLock = jVarA.f1970a;
                reentrantReadWriteLock.writeLock().lock();
                try {
                    jVarA.f1971b.remove(f4Var);
                    reentrantReadWriteLock.writeLock().unlock();
                } catch (Throwable th2) {
                    reentrantReadWriteLock.writeLock().unlock();
                    throw th2;
                }
            }
            jVar.f16665j = z2;
            if (z2) {
                j.a(jVar.f16662e, androidx.emoji2.text.j.a().b());
            }
        }
    }
}
