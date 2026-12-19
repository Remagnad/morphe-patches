package jk;

import android.content.Context;
import com.samsung.android.widget.SemLockPatternUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SemLockPatternUtils f15706a;

    public a(Context context) {
        this.f15706a = new SemLockPatternUtils(context);
    }

    public final boolean a(int i6) {
        return this.f15706a.isFmmLockEnabled(i6);
    }
}
