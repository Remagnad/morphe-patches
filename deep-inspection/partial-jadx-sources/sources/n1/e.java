package n1;

import androidx.fragment.app.Fragment;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class e extends g {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Fragment fragment, int i6) {
        super(0, fragment, "Attempting to get retain instance for fragment " + fragment);
        if (i6 != 1) {
            k.m(fragment, "fragment");
            return;
        }
        k.m(fragment, "fragment");
        super(0, fragment, "Attempting to set retain instance for fragment " + fragment);
    }
}
