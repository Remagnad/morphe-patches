package v7;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements x7.c, Comparable {
    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final int compareTo(a aVar) {
        Class<?> cls = getClass();
        Class<?> cls2 = aVar.getClass();
        return cls != cls2 ? cls.getName().compareTo(cls2.getName()) : c(aVar);
    }

    public abstract int c(a aVar);
}
