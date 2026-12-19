package y3;

import android.app.Activity;
import android.content.Context;
import androidx.window.extensions.embedding.ActivityEmbeddingComponent;
import f.u0;
import java.util.List;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes.dex */
public final class i implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ActivityEmbeddingComponent f25928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f25929b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u0 f25930c;

    public i(ActivityEmbeddingComponent activityEmbeddingComponent, e eVar, u0 u0Var, Context context) {
        this.f25928a = activityEmbeddingComponent;
        this.f25929b = eVar;
        this.f25930c = u0Var;
    }

    public final boolean b(Activity activity) {
        gi.k.m(activity, "activity");
        return this.f25928a.isActivityEmbedded(activity);
    }

    public final void c(l lVar) {
        int iA = x3.b.a();
        ActivityEmbeddingComponent activityEmbeddingComponent = this.f25928a;
        int i6 = 2;
        if (iA >= 2) {
            activityEmbeddingComponent.setSplitInfoCallback(new androidx.picker.widget.g(i6, lVar, this));
            return;
        }
        this.f25930c.s(activityEmbeddingComponent, a0.a(List.class), new h(lVar, this));
    }
}
