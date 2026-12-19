package n1;

import androidx.fragment.app.Fragment;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class f extends g {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Fragment fragment, int i6) {
        super(1, fragment, "Attempting to get target request code from fragment " + fragment);
        if (i6 != 1) {
            k.m(fragment, "fragment");
            return;
        }
        k.m(fragment, "fragment");
        super(1, fragment, "Attempting to get target fragment from fragment " + fragment);
    }
}
