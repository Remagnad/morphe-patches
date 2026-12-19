package n1;

import androidx.fragment.app.Fragment;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class h extends g {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Fragment fragment, Fragment fragment2, int i6) {
        super(1, fragment, "Attempting to set target fragment " + fragment2 + " with request code " + i6 + " for fragment " + fragment);
        k.m(fragment, "fragment");
        k.m(fragment2, "targetFragment");
    }
}
