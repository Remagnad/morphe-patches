package td;

import android.content.Context;
import android.view.View;
import android.widget.RemoteViews;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23044a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f23045b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23046c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final View f23047d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public KeyButtonRipple f23048e;

    public f(Context context, String str, RemoteViews remoteViews, int i6) {
        k.m(context, "context");
        this.f23044a = context;
        this.f23045b = str;
        this.f23046c = i6;
        View viewApply = remoteViews.apply(context, null);
        k.l(viewApply, "remoteViews.apply(context, null)");
        this.f23047d = viewApply;
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new d(this, null), 3, null);
    }
}
