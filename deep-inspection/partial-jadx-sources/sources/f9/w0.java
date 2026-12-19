package f9;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends c1 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ int f10760p;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w0(String str) {
        this(str, (String) null);
        this.f10760p = 3;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(String str, String str2) {
        super(str);
        this.f10760p = 3;
        this.f10467d = str2 != null ? str2 : str;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(String str, int i6) {
        super(str);
        this.f10760p = i6;
        if (i6 == 1) {
            super(str);
        } else if (i6 != 2) {
        } else {
            super(str);
            this.f10467d = str;
        }
    }
}
