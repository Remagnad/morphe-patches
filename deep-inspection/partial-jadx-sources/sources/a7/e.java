package a7;

import com.google.android.material.internal.CheckableImageButton;

/* JADX INFO: loaded from: classes.dex */
public final class e extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f169e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(l lVar, int i6) {
        super(lVar);
        this.f169e = i6;
    }

    @Override // a7.m
    public final void r() {
        switch (this.f169e) {
            case 0:
                l lVar = this.f206b;
                lVar.f198s = null;
                CheckableImageButton checkableImageButton = lVar.f192m;
                checkableImageButton.setOnLongClickListener(null);
                xn.s.d0(checkableImageButton, null);
                break;
        }
    }
}
