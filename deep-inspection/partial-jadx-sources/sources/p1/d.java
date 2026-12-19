package p1;

import android.support.v4.media.e;
import androidx.collection.l;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public final class d extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LifecycleOwner f19577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f19578b;

    public d(LifecycleOwner lifecycleOwner, ViewModelStore viewModelStore) {
        this.f19577a = lifecycleOwner;
        this.f19578b = (c) new ViewModelProvider(viewModelStore, c.f19575h).get(c.class);
    }

    public final void b(String str, PrintWriter printWriter) {
        l lVar = this.f19578b.f19576e;
        if (lVar.f1438i > 0) {
            printWriter.print(str);
            printWriter.println("Loaders:");
            if (lVar.f1438i <= 0) {
                return;
            }
            e.w(lVar.f1437h[0]);
            printWriter.print(str);
            printWriter.print("  #");
            printWriter.print(lVar.f1436e[0]);
            printWriter.print(": ");
            throw null;
        }
    }

    public final String toString() {
        int iLastIndexOf;
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("LoaderManager{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" in ");
        LifecycleOwner lifecycleOwner = this.f19577a;
        if (lifecycleOwner == null) {
            sb2.append("null");
        } else {
            String simpleName = lifecycleOwner.getClass().getSimpleName();
            if (simpleName.length() <= 0 && (iLastIndexOf = (simpleName = lifecycleOwner.getClass().getName()).lastIndexOf(46)) > 0) {
                simpleName = simpleName.substring(iLastIndexOf + 1);
            }
            sb2.append(simpleName);
            sb2.append('{');
            sb2.append(Integer.toHexString(System.identityHashCode(lifecycleOwner)));
        }
        sb2.append("}}");
        return sb2.toString();
    }
}
