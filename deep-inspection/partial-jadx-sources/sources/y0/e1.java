package y0;

import android.view.ViewParent;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e1 extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final e1 f25851e = new e1();

    public e1() {
        super(1, ViewParent.class, "getParent", "getParent()Landroid/view/ViewParent;");
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ViewParent viewParent = (ViewParent) obj;
        gi.k.m(viewParent, "p0");
        return viewParent.getParent();
    }
}
