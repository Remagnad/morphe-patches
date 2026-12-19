package bl;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ int f3904p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(Context context, int i6) {
        super(context);
        this.f3904p = i6;
    }

    @Override // bl.a
    public final void a(int i6, int i10) {
        int i11 = this.f3904p;
        int i12 = this.f3891n;
        switch (i11) {
            case 0:
                super.a(i6, i10);
                if (i6 > i12 && !this.f3890m) {
                    this.f3880c.setRotation(180.0f);
                    this.f3890m = true;
                    break;
                } else if (this.f3890m && i6 < i12) {
                    this.f3880c.setRotation(0.0f);
                    this.f3890m = false;
                    break;
                }
                break;
            default:
                super.a(i6, i10);
                if (i6 < i12 && !this.f3890m) {
                    this.f3880c.setRotation(180.0f);
                    this.f3890m = true;
                    break;
                } else if (this.f3890m && i6 > i12) {
                    this.f3880c.setRotation(0.0f);
                    this.f3890m = false;
                    break;
                }
                break;
        }
    }
}
