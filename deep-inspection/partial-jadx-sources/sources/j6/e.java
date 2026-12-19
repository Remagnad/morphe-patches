package j6;

import android.view.View;
import com.google.android.material.bottomsheet.BottomSheetDialogFragment;

/* JADX INFO: loaded from: classes.dex */
public final class e extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f14868a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f14869b;

    public /* synthetic */ e(int i6, Object obj) {
        this.f14868a = i6;
        this.f14869b = obj;
    }

    @Override // j6.b
    public final void b(View view) {
    }

    @Override // j6.b
    public final void c(int i6, View view) {
        int i10 = this.f14868a;
        Object obj = this.f14869b;
        switch (i10) {
            case 0:
                if (i6 == 5) {
                    ((g) obj).cancel();
                }
                break;
            default:
                if (i6 == 5) {
                    int i11 = BottomSheetDialogFragment.f5056e;
                    ((BottomSheetDialogFragment) obj).l();
                }
                break;
        }
    }
}
