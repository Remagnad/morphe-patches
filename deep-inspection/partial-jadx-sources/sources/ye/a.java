package ye;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.graphics.drawable.Drawable;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f26097a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26098b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ComponentName f26099c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ActivityManager.TaskDescription f26100d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f26101e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Drawable f26102f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f26103g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f26104h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f26105i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f26106j;

    public a(int i6, int i10, ComponentName componentName, ActivityManager.TaskDescription taskDescription, boolean z2, Drawable drawable, int i11, String str, boolean z3, int i12) {
        i10 = (i12 & 2) != 0 ? 0 : i10;
        componentName = (i12 & 4) != 0 ? null : componentName;
        taskDescription = (i12 & 8) != 0 ? null : taskDescription;
        z2 = (i12 & 16) != 0 ? true : z2;
        drawable = (i12 & 32) != 0 ? null : drawable;
        i11 = (i12 & 64) != 0 ? -1 : i11;
        str = (i12 & 256) != 0 ? "" : str;
        z3 = (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : z3;
        k.m(str, "title");
        this.f26097a = i6;
        this.f26098b = i10;
        this.f26099c = componentName;
        this.f26100d = taskDescription;
        this.f26101e = z2;
        this.f26102f = drawable;
        this.f26103g = i11;
        this.f26104h = null;
        this.f26105i = str;
        this.f26106j = z3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f26097a == aVar.f26097a && this.f26098b == aVar.f26098b && k.d(this.f26099c, aVar.f26099c) && k.d(this.f26100d, aVar.f26100d) && this.f26101e == aVar.f26101e && k.d(this.f26102f, aVar.f26102f) && this.f26103g == aVar.f26103g && k.d(this.f26104h, aVar.f26104h) && k.d(this.f26105i, aVar.f26105i) && this.f26106j == aVar.f26106j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v16, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r2v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r3v1, types: [int] */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v9 */
    public final int hashCode() {
        int iE = i4.e.e(this.f26098b, Integer.hashCode(this.f26097a) * 31, 31);
        ComponentName componentName = this.f26099c;
        int iHashCode = (iE + (componentName == null ? 0 : componentName.hashCode())) * 31;
        ActivityManager.TaskDescription taskDescription = this.f26100d;
        int iHashCode2 = (iHashCode + (taskDescription == null ? 0 : taskDescription.hashCode())) * 31;
        boolean z2 = this.f26101e;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode2 + r10) * 31;
        Drawable drawable = this.f26102f;
        int iE2 = i4.e.e(this.f26103g, (i6 + (drawable == null ? 0 : drawable.hashCode())) * 31, 31);
        Drawable drawable2 = this.f26104h;
        int iF = i4.e.f(this.f26105i, (iE2 + (drawable2 != null ? drawable2.hashCode() : 0)) * 31, 31);
        boolean z3 = this.f26106j;
        return iF + (z3 ? 1 : z3);
    }

    public final String toString() {
        int i6 = this.f26103g;
        StringBuilder sb2 = new StringBuilder("TaskSwitcherItem(taskId=");
        sb2.append(this.f26097a);
        sb2.append(", userId=");
        sb2.append(this.f26098b);
        sb2.append(", componentName=");
        sb2.append(this.f26099c);
        sb2.append(", description=");
        sb2.append(this.f26100d);
        sb2.append(", resizable=");
        sb2.append(this.f26101e);
        sb2.append(", icon=");
        sb2.append(this.f26102f);
        sb2.append(", displayId=");
        sb2.append(i6);
        sb2.append(", thumbnail=");
        sb2.append(this.f26104h);
        sb2.append(", title=");
        sb2.append(this.f26105i);
        sb2.append(", exclude=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f26106j, ")");
    }
}
