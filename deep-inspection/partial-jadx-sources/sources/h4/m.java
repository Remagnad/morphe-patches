package h4;

import a4.x;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class m implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f12712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List f12713b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f12714c;

    public m(String str, List list, boolean z2) {
        this.f12712a = str;
        this.f12713b = list;
        this.f12714c = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new c4.e(xVar, bVar, this);
    }

    public final String toString() {
        return "ShapeGroup{name='" + this.f12712a + "' Shapes: " + Arrays.toString(this.f12713b.toArray()) + '}';
    }
}
