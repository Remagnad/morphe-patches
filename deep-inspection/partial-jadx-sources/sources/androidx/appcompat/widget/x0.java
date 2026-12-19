package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends j4.c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppCompatTextView f1353i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(AppCompatTextView appCompatTextView) {
        super(4, appCompatTextView);
        this.f1353i = appCompatTextView;
    }

    @Override // j4.c, androidx.appcompat.widget.w0
    public final void d(int i6) {
        super/*android.widget.TextView*/.setLastBaselineToBottomHeight(i6);
    }

    @Override // j4.c, androidx.appcompat.widget.w0
    public final void e(int i6) {
        super/*android.widget.TextView*/.setFirstBaselineToTopHeight(i6);
    }
}
