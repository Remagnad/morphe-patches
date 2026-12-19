package androidx.dynamicanimation.animation;

/* JADX INFO: loaded from: classes.dex */
public final class f extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f1916a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(p pVar) {
        super("FloatValueHolder");
        this.f1916a = pVar;
    }

    @Override // androidx.dynamicanimation.animation.o
    public final float getValue(Object obj) {
        return this.f1916a.f1942a;
    }

    @Override // androidx.dynamicanimation.animation.o
    public final void setValue(Object obj, float f10) {
        this.f1916a.f1942a = f10;
    }
}
