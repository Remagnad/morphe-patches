package n1;

import androidx.fragment.app.Fragment;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class j extends RuntimeException {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Fragment f18011e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Fragment fragment, String str) {
        super(str);
        k.m(fragment, "fragment");
        this.f18011e = fragment;
    }
}
