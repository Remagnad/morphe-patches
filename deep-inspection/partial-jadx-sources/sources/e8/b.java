package e8;

import f.i0;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class b extends i0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f9247d;

    public /* synthetic */ b(int i6) {
        this.f9247d = i6;
    }

    @Override // f.i0
    public final String g() {
        switch (this.f9247d) {
            case 0:
                StringBuilder sb2 = new StringBuilder();
                Package r10 = a.class.getPackage();
                return com.honeyspace.ui.common.parser.a.m(sb2, r10 != null ? r10.getName() : null, ".MapBPMF");
            default:
                StringBuilder sb3 = new StringBuilder();
                Package r11 = g8.a.class.getPackage();
                k.j(r11);
                sb3.append(r11.getName());
                sb3.append(".MapStroke");
                return sb3.toString();
        }
    }
}
