package y3;

/* JADX INFO: loaded from: classes.dex */
public final class r extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ float f25952e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(float f10) {
        super(1);
        this.f25952e = f10;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ((Number) obj).floatValue();
        float f10 = this.f25952e;
        double d3 = f10;
        return Boolean.valueOf(((0.0d > d3 ? 1 : (0.0d == d3 ? 0 : -1)) <= 0 && (d3 > 1.0d ? 1 : (d3 == 1.0d ? 0 : -1)) <= 0) && !nm.j.b1(Float.valueOf(f10), new Float[]{Float.valueOf(0.0f), Float.valueOf(1.0f)}));
    }
}
