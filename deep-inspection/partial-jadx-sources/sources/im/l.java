package im;

/* JADX INFO: loaded from: classes2.dex */
public enum l {
    OK(0),
    CANCELLED(1),
    UNKNOWN(2),
    INVALID_ARGUMENT(3),
    DEADLINE_EXCEEDED(4),
    NOT_FOUND(5),
    ALREADY_EXISTS(6),
    PERMISSION_DENIED(7),
    RESOURCE_EXHAUSTED(8),
    FAILED_PRECONDITION(9),
    ABORTED(10),
    OUT_OF_RANGE(11),
    UNIMPLEMENTED(12),
    INTERNAL(13),
    UNAVAILABLE(14),
    DATA_LOSS(15),
    UNAUTHENTICATED(16);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f14623e;

    l(int i6) {
        this.f14623e = i6;
    }

    public final m a() {
        return (m) m.f14624c.get(this.f14623e);
    }
}
