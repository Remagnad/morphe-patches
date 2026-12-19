package t9;

import android.content.Context;
import android.view.View;
import android.widget.Button;
import d9.q;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m extends d {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f22934i = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final q f22935h;

    /* JADX WARN: Illegal instructions before constructor call */
    public m(q qVar) {
        View root = qVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f22935h = qVar;
    }

    @Override // t9.d
    public final void r(a aVar, CoroutineScope coroutineScope) {
        gi.k.m(aVar, "card");
        q qVar = this.f22935h;
        qVar.getClass();
        e2.a aVar2 = new e2.a(10, aVar);
        Button button = qVar.f8556e;
        button.setOnClickListener(aVar2);
        Context context = this.itemView.getContext();
        gi.k.l(context, "itemView.context");
        button.semSetButtonShapeEnabled(k9.c.d0(context));
    }
}
