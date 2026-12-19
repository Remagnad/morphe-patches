package k;

import android.view.ActionProvider;
import android.view.MenuItem;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ActionProvider f15971a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ t f15972b;

    public o(t tVar, ActionProvider actionProvider) {
        this.f15972b = tVar;
        this.f15971a = actionProvider;
    }

    public abstract /* bridge */ /* synthetic */ boolean a();

    public abstract View b(MenuItem menuItem);

    public abstract /* bridge */ /* synthetic */ boolean c();

    public abstract void d(j4.c cVar);
}
